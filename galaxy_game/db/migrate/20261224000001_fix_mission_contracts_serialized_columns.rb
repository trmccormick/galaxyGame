class FixMissionContractsSerializedColumns < ActiveRecord::Migration[7.0]
  def up
    # requirements, reward, manifest, phases are serialized with coder: JSON in the model
    # Rails 7 json columns implement native serialization which conflicts with serialize :field, coder: JSON
    # Change them to text so the serialize macro works correctly
    change_column :mission_contracts, :requirements, :text
    change_column :mission_contracts, :reward, :text
    change_column :mission_contracts, :manifest, :text
    change_column :mission_contracts, :phases, :text
  end

  def down
    change_column :mission_contracts, :requirements, :json
    change_column :mission_contracts, :reward, :json
    change_column :mission_contracts, :manifest, :json
    change_column :mission_contracts, :phases, :json
  end
end
