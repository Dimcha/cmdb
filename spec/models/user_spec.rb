require "rails_helper"

RSpec.describe User, type: :model do
  it "has viewer as default role" do
    user = build(:user)
    expect(user.role).to eq("viewer")
  end

  it "can be admin" do
    user = build(:user, :admin)
    expect(user).to be_admin
  end
end
