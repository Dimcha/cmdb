class CreateConfigurationItems < ActiveRecord::Migration[7.1]
  def change
      create_table :configuration_items do |t|
      t.string :name, null: false
      t.integer :kind, null: false, default: 0
      t.integer :status, null: false, default: 0
      t.integer :env, null: false, default: 0
      t.timestamps
    end

    add_index :configuration_items, :name, unique: true
  end
end
