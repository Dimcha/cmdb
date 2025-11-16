class ConfigurationItem < ApplicationRecord
  enum kind: { server: 0, application: 1, database: 2 }
  enum status: { active: 0, retired: 1, maintenance: 2 }
  enum env: { production: 0, staging: 1, development: 2 }

  has_many :outgoing_relationships, class_name: 'Relationship', foreign_key: :source_id, dependent: :destroy
  has_many :incoming_relationships, class_name: 'Relationship', foreign_key: :target_id, dependent: :destroy

  has_many :targets, through: :outgoing_relationships, source: :target
  has_many :sources, through: :incoming_relationships, source: :source

  validates :name, presence: true, uniqueness: true
  validates :kind, :status, :env, presence: true
end
