class Relationship < ApplicationRecord
  belongs_to :source, class_name: 'ConfigurationItem'
  belongs_to :target, class_name: 'ConfigurationItem'

  validates :source_id, :target_id, presence: true
  validates :target_id, uniqueness: { scope: :source_id }

  validate :no_self_link
  validate :no_cycles

  private

  def no_self_link
    return if source_id.blank? || target_id.blank?

    errors.add(:base, 'Source and target must be different') if source_id == target_id
  end

  def no_cycles
    return if source_id.blank? || target_id.blank?

    if creates_cycle?(source_id, target_id)
      errors.add(:base, "Circular dependency detected")
    end
  end

  def creates_cycle?(source_id, target_id)
    to_check = [target_id]
    checked  = []

    while (current_id = to_check.pop)
      return true if current_id == source_id
      next if checked.include?(current_id)

      checked << current_id

      child_ids = Relationship.where(source_id: current_id).pluck(:target_id)
      to_check.concat(child_ids)
    end

    false
  end
end


