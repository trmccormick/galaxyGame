# app/models/celestial_bodies/spheres/atmosphere.rb
module CelestialBodies
  module Spheres
    class Atmosphere < ApplicationRecord
      self.table_name = 'atmospheres'
      
      include AtmosphereConcern
      include MaterialTransferable
      
      # Associations
      belongs_to :celestial_body, class_name: 'CelestialBodies::CelestialBody'
      has_many :materials, as: :materializable, dependent: :destroy
      has_many :gases, class_name: 'CelestialBodies::Materials::Gas', dependent: :destroy
      
      # Stored attributes
      store_accessor :temperature_data, :effective_temperature,
                                        :greenhouse_temperature,
                                        :polar_temperature,
                                        :tropical_temperature

      store_accessor :dust, :concentration, :particle_size

      #---------------------------------------------------------------------------
      # Dust JSON coercion — prevents legacy YAML-string / scalar values from
      # silently breaking callers that expect Hash semantics.
      #---------------------------------------------------------------------------

      before_validation :coerce_dust_attribute

      # Public accessor overrides that always normalize to a Hash.
      def dust
        raw = read_attribute(:dust)
        return raw if raw.is_a?(Hash)
        write_attribute(:dust, normalize_dust_value(raw))
        read_attribute(:dust)
      end

      def dust=(value)
        write_attribute(:dust, normalize_dust_value(value))
      end

      #---------------------------------------------------------------------------
      # Validations
      validates :pressure, :temperature, presence: true
      validates :pressure, numericality: { greater_than_or_equal_to: 0 }
      validates :temperature, numericality: true
      validates :total_atmospheric_mass, numericality: { greater_than_or_equal_to: 0 }

      # Callbacks
      after_create :initialize_gases
      after_save :update_celestial_body_material_tracking, if: :total_atmospheric_mass_changed?

      #---------------------------------------------------------------------------
      # Planetary Atmosphere Overrides
      #---------------------------------------------------------------------------

      # Planetary atmospheres are never artificially sealed
      def sealed?
        false
      end

      # Is this planet naturally habitable for humans without a spacesuit?
      # Applies to both natural and terraformed atmospheres
      def habitable?
        return false if pressure < 60.0
        return false if o2_percentage < 16.0
        return false if co2_percentage > 0.5
        return false if temperature < 273.15 || temperature > 313.15
        true
      end

      # Buffer gases (N2, Ar, He) — used by habitable? check
      def buffer_gas_percentage
        buffer_names = ['N2', 'Ar', 'He']
        gases.select { |g| buffer_names.include?(g.name) }.sum { |g| g.percentage.to_f }
      end

      #---------------------------------------------------------------------------
      # Temperature Management
      #---------------------------------------------------------------------------

      def set_effective_temp(temp)
        self.effective_temperature = temp
        save!
      end

      def set_greenhouse_temp(temp)
        self.greenhouse_temperature = temp
        self.temperature = temp
        save!
      end

      def set_polar_temp(temp)
        self.polar_temperature = temp
        save!
      end

      def set_tropic_temp(temp)
        self.tropical_temperature = temp
        save!
      end

      def effective_temp
        effective_temperature || temperature
      end

      def greenhouse_temp
        greenhouse_temperature || temperature
      end

      def polar_temp
        polar_temperature || (temperature - 40)
      end

      def tropic_temp
        tropical_temperature || (temperature + 10)
      end

      #---------------------------------------------------------------------------
      # Mass Management
      #---------------------------------------------------------------------------

      def recalculate_mass!
        update_total_atmospheric_mass
      end

      #---------------------------------------------------------------------------
      # Atmospheric Physical Properties
      #---------------------------------------------------------------------------

      def density
        return 0.0 if pressure.to_f <= 0 || temperature.to_f <= 0
        pressure_pa = pressure.to_f * 100000.0
        r_specific = calculate_gas_constant
        pressure_pa / (r_specific * temperature.to_f)
      end

      def calculate_gas_constant
        if gases.any?
          total_mass = gases.sum(:mass)
          return GameConstants::EARTH_ATMOSPHERE[:average_gas_constant] if total_mass <= 0
          material_service = Lookup::MaterialLookupService.new
          weighted_sum = gases.sum do |gas|
            next 0 if gas.mass.to_f <= 0
            mass_fraction = gas.mass.to_f / total_mass
            material_data = material_service.find_material(gas.name)
            if material_data && material_data['properties'] && material_data['properties']['specific_gas_constant']
              gas_constant = material_data['properties']['specific_gas_constant']
            elsif material_data && material_data['properties'] && material_data['properties']['molar_mass']
              molar_mass = material_data['properties']['molar_mass'].to_f / 1000.0
              gas_constant = GameConstants::IDEAL_GAS_CONSTANT / molar_mass
            elsif gas.molar_mass.to_f > 0
              gas_constant = GameConstants::IDEAL_GAS_CONSTANT / (gas.molar_mass.to_f / 1000.0)
            else
              gas_constant = GameConstants::EARTH_ATMOSPHERE[:average_gas_constant]
            end
            mass_fraction * gas_constant
          end
          return weighted_sum
        end
        GameConstants::EARTH_ATMOSPHERE[:average_gas_constant]
      end

      def calculate_average_molar_mass
        if gases.any?
          total_mass = gases.sum(:mass)
          return estimate_molar_mass(composition || {}) if total_mass <= 0
          material_service = Lookup::MaterialLookupService.new
          weighted_sum = gases.sum do |gas|
            next 0 if gas.mass.to_f <= 0
            mass_fraction = gas.mass.to_f / total_mass
            if gas.molar_mass.to_f > 0
              molar_mass = gas.molar_mass.to_f / 1000.0
            else
              material_data = material_service.find_material(gas.name)
              if material_data && material_data['properties'] && material_data['properties']['molar_mass']
                molar_mass = material_data['properties']['molar_mass'].to_f / 1000.0
              else
                molar_mass = 0.029
              end
            end
            mass_fraction * molar_mass
          end
          return weighted_sum
        end
        estimate_molar_mass(composition || {})
      end

      def scale_height
        gravity = celestial_body.respond_to?(:gravity) ? celestial_body.gravity : 9.8
        molar_mass = calculate_average_molar_mass
        r_universal = GameConstants::IDEAL_GAS_CONSTANT
        return nil if temperature.nil? || molar_mass.nil? || gravity.nil? || 
                      molar_mass == 0.0 || gravity == 0.0
        (r_universal * temperature.to_f) / (molar_mass * gravity) / 1000.0
      end

      def get_celestial_atmosphere_data
        {
          temperature: temperature || 273.15,
          pressure: pressure || 0.0,
          composition: composition || {}
        }
      end

      def transfer_material(material_name, amount, target_sphere)
        gas = gases.find_by(name: material_name)
        Rails.logger.warn "[Atmosphere] Transfer failed: #{material_name} has insufficient mass (#{gas&.mass || 0})" if gas.nil? || gas.mass < amount
        return false unless gas && gas.mass >= amount
        CelestialBodies::Material.transaction do
          remove_gas(material_name, amount)
          target_sphere.materials.create!(
            name: material_name,
            amount: amount
          )
        end
      end

      private

      def default_temperature
        celestial_body.surface_temperature
      end

      def update_celestial_body_material_tracking
        return unless celestial_body.present?
        if celestial_body.respond_to?(:validate_mass_conservation)
          celestial_body.validate_mass_conservation
        end
      end

      #---------------------------------------------------------------------------
      # Dust JSON coercion helpers
      #---------------------------------------------------------------------------

      # Normalize a raw dust value to a Hash with string keys.
      # Called by the public dust= setter and before_validation callback.
      def normalize_dust_value(value)
        case value
        when Hash   then value.to_hash.transform_keys(&:to_s)
        when String then parse_dust_string(value)
        else {}
        end
      end

      def parse_dust_string(str)
        return {} if str.strip.empty?
        loaded =
          begin
            Psych.safe_load(str,
                            permitted_classes: [Symbol, ActiveSupport::HashWithIndifferentAccess],
                            aliases: false)
          rescue Psych::SyntaxError, Psych::Exception  # SyntaxError is not a Psych::Exception subclass
            begin
              JSON.parse(str)
            rescue JSON::ParserError
              nil
            end
          end
        loaded.is_a?(Hash) ? loaded.to_hash.transform_keys(&:to_s) : {}
      end

      # before_validation callback: ensure self[:dust] is a JSON object (not a string).
      def coerce_dust_attribute
        raw = read_attribute(:dust)
        coerced = normalize_dust_value(raw)
        write_attribute(:dust, coerced) if raw != coerced
      end
    end
  end
end