class CreateMissionContracts < ActiveRecord::Migration[7.0]
  def change
    create_table :mission_contracts do |t|
      t.string :mission_id, null: false
      t.string :name, null: false
      t.text :description
      t.text :requirements
      t.text :reward
      t.text :manifest
      t.text :phases
      t.integer :status, null: false, default: 0
      t.json :operational_data
      t.references :offered_by, polymorphic: true, null: false
      t.references :accepted_by, polymorphic: true, null: true

      t.timestamps
    end
    add_index :mission_contracts, :mission_id, unique: true
    add_index :mission_contracts, :status
  end
end
