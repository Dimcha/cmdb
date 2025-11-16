require "rails_helper"

RSpec.describe Relationship, type: :model do
  let!(:a) { create(:configuration_item) }
  let!(:b) { create(:configuration_item) }
  let!(:c) { create(:configuration_item) }

  it "is valid between two different CIs" do
    rel = build(:relationship, source: a, target: b)
    expect(rel).to be_valid
  end

  it "prevents source == target" do
    rel = build(:relationship, source: a, target: a)

    expect(rel).not_to be_valid
    expect(rel.errors[:base]).to include("Source and target must be different")
  end

  describe "circular dependencies" do
    it "prevents simple cycle A -> B -> A" do
      create(:relationship, source: a, target: b)

      rel = build(:relationship, source: b, target: a)

      expect(rel).not_to be_valid
      expect(rel.errors[:base]).to include("Circular dependency detected")
    end

    it "prevents deep cycle A -> B -> C -> A" do
      create(:relationship, source: a, target: b)
      create(:relationship, source: b, target: c)

      rel = build(:relationship, source: c, target: a)

      expect(rel).not_to be_valid
      expect(rel.errors[:base]).to include("Circular dependency detected")
    end

    it "allows non-cyclic relationships" do
      create(:relationship, source: a, target: b)

      rel = build(:relationship, source: b, target: c)

      expect(rel).to be_valid
    end
  end
end
