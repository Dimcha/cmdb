require "rails_helper"

RSpec.describe ConfigurationItem, type: :model do
  it "is valid with factory defaults" do
    ci = build(:configuration_item)
    expect(ci).to be_valid
  end

  it "requires a unique name" do
    ci1 = create(:configuration_item)
    ci2 = build(:configuration_item, name: ci1.name)

    expect(ci2).not_to be_valid
    expect(ci2.errors[:name]).to include("has already been taken")
  end

  it "has empty relationships by default" do
    ci = create(:configuration_item)
    expect(ci.outgoing_relationships).to be_empty
    expect(ci.incoming_relationships).to be_empty
  end
end
