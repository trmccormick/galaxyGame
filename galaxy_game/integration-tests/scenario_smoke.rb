# frozen_string_literal: true

require_relative 'support/scenario'
require 'securerandom'

celestial_model = CelestialBodies::CelestialBody

test_id = nil
test_record_exists_after_run = false

# 1. Inside Scenario.run: create a record, check it exists (PASS)
#    When run() returns normally, the transaction auto-rolls back
Scenario.run do
  step "create a CelestialBody record" do
    id = SecureRandom.hex(6)
    celestial_model.create!(
      name: "SmokeTestWorld-#{id}",
      type: 'CelestialBodies::Planets::Rocky::TerrestrialPlanet',
      identifier: "SMOKE-#{id}",
      size: 6371.0,
      mass: 5.972e24
    )
    test_id = id
    puts "[step] created CelestialBody SmokeTestWorld-#{id}"
  end

  check("CelestialBody with #{test_id} exists in DB (inside transaction)") do
    celestial_model.where(identifier: "SMOKE-#{test_id}").exists?
  end
end

# 2. After Scenario.run returns: rollback has fired — verify the record no longer exists
test_record_exists_after_run = celestial_model.where(identifier: "SMOKE-#{test_id}").exists?

if test_record_exists_after_run
  puts "[check] CelestialBody was rolled back and no longer in DB — FAIL"
  exit(1)
else
  puts "[check] CelestialBody was rolled back and no longer in DB — PASS"
end
