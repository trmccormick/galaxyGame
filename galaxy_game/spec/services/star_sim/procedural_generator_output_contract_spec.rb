require 'rails_helper'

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
end
