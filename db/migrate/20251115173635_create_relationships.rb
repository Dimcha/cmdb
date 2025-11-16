class CreateRelationships < ActiveRecord::Migration[7.1]
  def change
    create_table :relationships do |t|
      t.references :source, null: false, foreign_key: { to_table: :configuration_items }
      t.references :target, null: false, foreign_key: { to_table: :configuration_items }
      t.timestamps
    end

    add_index :relationships, [:source_id, :target_id], unique: true
  end
end
