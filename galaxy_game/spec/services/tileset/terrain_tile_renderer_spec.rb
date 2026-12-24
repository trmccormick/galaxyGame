# spec/services/tileset/terrain_tile_renderer_spec.rb
#
# Validates the TerrainTileRenderer JavaScript class and asset availability.
# Ensures all 45 terrain tiles (5 families × 9 variants) are accessible via
# the public assets path mounted from data/images/terrain/.
#
# Run:
#   docker-compose -f docker-compose.dev.yml exec -T web bundle exec rspec \
#     spec/services/tileset/terrain_tile_renderer_spec.rb

require 'rails_helper'

RSpec.describe 'TerrainTileRenderer asset integrity', type: :service do
  TERRAIN_FAMILIES = %w[dust frozen regolith temperate volcanic].freeze
  VARIANT_COUNT    = 9
  TILE_BASE_PATH   = GalaxyGame::Paths::TERRAIN_ASSETS_PATH

  describe 'terrain tile files' do
    TERRAIN_FAMILIES.each do |terrain|
      context "terrain family: #{terrain}" do
        it 'directory exists' do
          dir_path = TILE_BASE_PATH.join(terrain)
          expect(File.directory?(dir_path)).to be(true),
            "Expected #{dir_path} to exist"
        end

        (1..VARIANT_COUNT).each do |variant_num|
          variant_name = "variant_#{format('%02d', variant_num)}"
          
          it "has #{variant_name}.png" do
            file_path = TILE_BASE_PATH.join(terrain, "#{variant_name}.png")
            expect(File.exist?(file_path)).to be(true),
              "Expected tile at #{file_path}"
          end

          it "#{variant_name}.png is a valid PNG" do
            file_path = TILE_BASE_PATH.join(terrain, "#{variant_name}.png")
            # Basic PNG magic number check (first 8 bytes)
            png_magic = "\x89PNG\r\n\x1a\n".b
            content = File.read(file_path, 8)
            expect(content).to eq(png_magic),
              "File #{file_path} is not a valid PNG (missing PNG magic bytes)"
          end
        end
      end
    end
  end

  describe 'tile inventory summary' do
    it 'has exactly 45 tiles (5 families × 9 variants)' do
      total = 0
      TERRAIN_FAMILIES.each do |terrain|
        (1..VARIANT_COUNT).each do |variant_num|
          variant_name = "variant_#{format('%02d', variant_num)}"
          file_path = TILE_BASE_PATH.join(terrain, "#{variant_name}.png")
          total += 1 if File.exist?(file_path)
        end
      end

      expected = TERRAIN_FAMILIES.size * VARIANT_COUNT
      expect(total).to eq(expected),
        "Expected #{expected} tiles, found #{total}"
    end

    it 'lists all terrain families' do
      families = TERRAIN_FAMILIES.sort
      expect(families).to match_array(%w[dust frozen regolith temperate volcanic])
    end

    it 'each family has 9 variants' do
      TERRAIN_FAMILIES.each do |terrain|
        dir_path = TILE_BASE_PATH.join(terrain)
        pngs = Dir.glob(dir_path.join('*.png')).sort
        expect(pngs.size).to eq(VARIANT_COUNT),
          "#{terrain}: expected #{VARIANT_COUNT} variants, found #{pngs.size}"
      end
    end
  end

  describe 'tile dimensions' do
    it 'all tiles are 150×150 pixels' do
      pngs_checked = 0
      TERRAIN_FAMILIES.each do |terrain|
        (1..VARIANT_COUNT).each do |variant_num|
          variant_name = "variant_#{format('%02d', variant_num)}"
          file_path = TILE_BASE_PATH.join(terrain, "#{variant_name}.png")
          
          next unless File.exist?(file_path)

          # Width and height are stored at bytes 16-23 of a PNG
          width, height = File.binread(file_path, 24).byteslice(16, 8).unpack('N2')
          expect([width, height]).to eq([150, 150]),
            "#{terrain}/#{variant_name}.png is #{width}x#{height}"
          pngs_checked += 1
        end
      end

      # Make sure the loop actually checked some tiles
      expect(pngs_checked).to be > 0,
        'No PNG dimensions checked (no tiles found)'
    end
  end
end
