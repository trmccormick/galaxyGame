require 'rails_helper'
require 'tmpdir'

RSpec.describe StarSim::ProceduralGenerator, 'output contract', type: :service do
  # Paths of hashes that hold two keys equal after to_s (for example :atmosphere and
  # "atmosphere"). JSON.generate writes both keys, and parsers keep only the last one.
  def key_collisions(obj, path = '$')
    case obj
    when Hash
      own = obj.keys.map(&:to_s).tally.select { |_, n| n > 1 }.keys.map { |k| "#{path}.#{k}" }
      own + obj.flat_map { |k, v| key_collisions(v, "#{path}.#{k}") }
    when Array
      obj.each_with_index.flat_map { |v, i| key_collisions(v, "#{path}[#{i}]") }
    else
      []
    end
  end

  let(:templates) { [] }
  let(:mock_atmosphere_generator) { instance_double('AtmosphereGeneratorService') }
  let(:mock_hydrosphere_generator) { instance_double('HydrosphereGeneratorService') }
  let(:mock_material_lookup) { instance_double('Lookup::MaterialLookupService') }
  let(:mock_planet_name_service) { instance_double('Naming::PlanetNameService') }
  let(:generator) do
    described_class.new(nil, mock_atmosphere_generator, mock_hydrosphere_generator,
                        mock_material_lookup, mock_planet_name_service)
  end

  before do
    allow_any_instance_of(described_class).to receive(:load_terraformable_templates).and_return(templates)
    allow(mock_atmosphere_generator).to receive(:generate_composition_for_body).and_return(
      'composition' => { 'N2' => { 'percentage' => 78.0 } }, 'pressure' => 1.0, 'total_atmospheric_mass' => 5.0e18
    )
    allow(mock_hydrosphere_generator).to receive(:generate).and_return('total_water_mass' => 1.4e21, 'surface_coverage' => 0.71)
    allow(FileUtils).to receive(:mkdir_p) # the constructor creates the output folder
    allow_any_instance_of(NameGeneratorService).to receive(:generate_system_name).and_return('Test System')
    allow_any_instance_of(NameGeneratorService).to receive(:generate_star_name).and_return('Test Star')
    allow(mock_planet_name_service).to receive(:generate_planet_name).and_return('Test Planet')
  end

  describe 'key_collisions helper' do
    it 'finds a symbol/string key collision' do
      expect(key_collisions({ 'a' => { 'x' => 1, x: 2 } })).to eq(['$.a.x'])
    end

    it 'finds nothing in a clean hash' do
      expect(key_collisions({ 'a' => [{ 'x' => 1 }] })).to eq([])
    end
  end

  describe 'procedural path (no templates)' do
    it 'has no key collisions anywhere' do
      system = generator.generate_system_seed(num_stars: 1, num_planets: 3)
      expect(key_collisions(system)).to eq([])
    end
  end

  describe 'template path' do
    let(:templates) do
      [{ 'type' => 'terrestrial', 'name' => 'Test Template', 'mass' => 5.97e24, 'radius' => 6.371e6, 'albedo' => 0.3,
         'atmosphere' => { 'composition' => { 'N2' => { 'percentage' => 94.0 } }, 'pressure' => 1.0,
                           'total_atmospheric_mass' => 4.9e18 } }]
    end

    before do
      allow(generator).to receive(:rand) { |*args| args.empty? ? 0.0 : Kernel.rand(*args) }
    end

    it 'produces at least one template planet' do
      planets = generator.send(:generate_terrestrial_planets, 3, 'TEST-SYS')
      expect(planets.select { |p| p['from_template'] }).not_to be_empty
    end

    it 'has no key collisions on template planets' do
      planets = generator.send(:generate_terrestrial_planets, 3, 'TEST-SYS')
      template_planets = planets.select { |p| p['from_template'] }
      expect(template_planets.flat_map { |p| key_collisions(p) }).to eq([])
    end
  end

  describe 'hybrid completion (generic): identifiers' do
    let(:templates) do
      [{ 'type' => 'terrestrial', 'name' => 'Test Template', 'mass' => 5.97e24, 'radius' => 6.371e6, 'albedo' => 0.3,
         'atmosphere' => { 'composition' => { 'N2' => { 'percentage' => 94.0 } }, 'pressure' => 1.0,
                           'total_atmospheric_mass' => 4.9e18 } }]
    end

    let(:seed) do
      {
        'galaxy' => { 'name' => 'Milky Way', 'identifier' => 'MILKYWAY-01' },
        'id' => 'Alpha Centauri', 'name' => 'Alpha Centauri', 'identifier' => 'AC-01',
        'stars' => [
          { 'name' => 'Alpha Centauri A', 'identifier' => 'ALPHA-CENT-A', 'r_ecosphere' => 1.232, 'mass' => 2.188e30 },
          { 'name' => 'Alpha Centauri B', 'identifier' => 'ALPHA-CENT-B', 'r_ecosphere' => 0.707, 'mass' => 1.7901e30 },
          { 'name' => 'Proxima Centauri', 'identifier' => 'PROXIMA-CENT', 'r_ecosphere' => 0.041, 'mass' => 2.44e29 }
        ],
        'celestial_bodies' => [
          { 'name' => 'Proxima Centauri b', 'parent_star' => 'PROXIMA-CENT', 'type' => 'Terrestrial',
            'distance_au' => 0.0485, 'mass_earth_relative' => 1.07, 'atmosphere' => { 'N2' => 0.9, 'CO2' => 0.1 },
            'notable_traits' => ['Tidally Locked', 'Habitable Zone', 'Ancient Jumpgate Relic'] },
          { 'name' => 'Proxima Centauri c', 'parent_star' => 'PROXIMA-CENT', 'type' => 'Super-Earth',
            'distance_au' => 1.489, 'mass_earth_relative' => 7.0 }
        ]
      }
    end

    # Alpha Centauri A and B have no planets in the seed, so the per-star fill adds one generated
    # planet to each (two in total). The generic method reads the seed from a file path.
    let(:system) do
      Dir.mktmpdir do |dir|
        path = File.join(dir, 'seed.json')
        File.write(path, JSON.generate(seed))
        generator.generate_hybrid_system_from_seed_generic(path)
      end
    end

    # Identifier scope: stars, every body in every category, and nested moons.
    def all_identifiers(system)
      ids = system['stars'].map { |s| s['identifier'] }
      system['celestial_bodies'].each_value do |bodies|
        bodies.each do |b|
          ids << b['identifier']
          (b['moons'] || []).each { |m| ids << m['identifier'] }
        end
      end
      ids
    end

    it 'adds at least two generated planets' do
      planets = system['celestial_bodies']['terrestrial_planets']
      expect(planets.reject { |b| b['from_seed'] }.size).to be >= 2
    end

    it 'gives every terrestrial planet a non-empty identifier' do
      planets = system['celestial_bodies']['terrestrial_planets']
      missing = planets.select { |b| b['identifier'].to_s.empty? }.map { |b| b['name'] }
      expect(missing).to eq([])
    end

    it 'has unique identifiers across stars, bodies and moons' do
      ids = all_identifiers(system).reject { |i| i.to_s.empty? }
      expect(ids.tally.select { |_, n| n > 1 }.keys).to eq([])
    end
  end

  describe 'hybrid completion (generic): seed preservation' do
    let(:templates) do
      [{ 'type' => 'terrestrial', 'name' => 'Test Template', 'mass' => 5.97e24, 'radius' => 6.371e6, 'albedo' => 0.3,
         'atmosphere' => { 'composition' => { 'N2' => { 'percentage' => 94.0 } }, 'pressure' => 1.0,
                           'total_atmospheric_mass' => 4.9e18 } }]
    end

    let(:seed) do
      {
        'galaxy' => { 'name' => 'Milky Way', 'identifier' => 'MILKYWAY-01' },
        'id' => 'Alpha Centauri', 'name' => 'Alpha Centauri', 'identifier' => 'AC-01',
        'stars' => [
          { 'name' => 'Alpha Centauri A', 'identifier' => 'ALPHA-CENT-A', 'r_ecosphere' => 1.232, 'mass' => 2.188e30 },
          { 'name' => 'Alpha Centauri B', 'identifier' => 'ALPHA-CENT-B', 'r_ecosphere' => 0.707, 'mass' => 1.7901e30 },
          { 'name' => 'Proxima Centauri', 'identifier' => 'PROXIMA-CENT', 'r_ecosphere' => 0.041, 'mass' => 2.44e29 }
        ],
        'celestial_bodies' => [
          { 'name' => 'Proxima Centauri b', 'parent_star' => 'PROXIMA-CENT', 'type' => 'Terrestrial',
            'distance_au' => 0.0485, 'mass_earth_relative' => 1.07, 'atmosphere' => { 'N2' => 0.9, 'CO2' => 0.1 },
            'notable_traits' => ['Tidally Locked', 'Habitable Zone', 'Ancient Jumpgate Relic'] },
          { 'name' => 'Proxima Centauri c', 'parent_star' => 'PROXIMA-CENT', 'type' => 'Super-Earth',
            'distance_au' => 1.489, 'mass_earth_relative' => 7.0 }
        ]
      }
    end

    let(:system) do
      Dir.mktmpdir do |dir|
        path = File.join(dir, 'seed.json')
        File.write(path, JSON.generate(seed))
        generator.generate_hybrid_system_from_seed_generic(path)
      end
    end

    it 'preserves every original field and nested value on each seed body' do
      seed_bodies = seed['celestial_bodies']
      planets = system['celestial_bodies']['terrestrial_planets']

      seed_bodies.each do |seed_body|
        output_body = planets.find { |b| b['name'] == seed_body['name'] && b['parent_star'] == seed_body['parent_star'] }
        expect(output_body).not_to be_nil, "Expected to find output body matching seed body #{seed_body['name']}"

        # Ignore identifier only when the seed had no identifier key; existing identifiers must still match
        if seed_body.key?('identifier')
          remaining = output_body.except('from_seed')
          expect(remaining).to eq(seed_body), "Seed body #{seed_body['name']} field mismatch"
        else
          remaining = output_body.except('from_seed', 'identifier')
          expect(remaining).to eq(seed_body), "Seed body #{seed_body['name']} field mismatch"
        end
      end
    end

    it 'marks seed bodies with from_seed: true and never marks generated bodies as seeds' do
      planets = system['celestial_bodies']['terrestrial_planets']
      seed_names = seed['celestial_bodies'].map { |b| b['name'] }

      seed_names.each do |name|
        body = planets.find { |b| b['name'] == name }
        expect(body['from_seed']).to eq(true), "Seed body #{name} should have from_seed: true"
      end

      generated_planets = planets.reject { |b| seed_names.include?(b['name']) }
      generated_planets.each do |body|
        expect(body['from_seed']).not_to eq(true), "Generated body #{body['name']} should not have from_seed: true"
      end
    end

    it 'produces no duplicate JSON object keys in the hybrid result' do
      expect(key_collisions(system)).to eq([])
    end
  end
end
