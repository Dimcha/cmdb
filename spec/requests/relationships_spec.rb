require "rails_helper"

RSpec.describe "Relationships", type: :request do
  let(:admin)  { create(:user, :admin) }
  let(:viewer) { create(:user, :viewer) }
  let!(:a)     { create(:configuration_item, name: "web-server-1") }
  let!(:b)     { create(:configuration_item, name: "app-server-1", kind: :application) }

  it "lets admin link two CIs" do
    sign_in admin

    expect {
      post relationships_path, params: { source_id: a.id, target_id: b.id }
    }.to change(Relationship, :count).by(1)
  end

  describe 'unlink' do
    let!(:rel) { create(:relationship, source: a, target: b) }

    it "allows admin to unlink a relationship" do
      sign_in admin

      expect {
        delete relationship_path(rel), headers: { "HTTP_REFERER" => configuration_item_path(a) }
      }.to change(Relationship, :count).by(-1)

      expect(response).to redirect_to(a)
    end

    it "prevents viewer from unlinking a relationship" do
      sign_in viewer

      expect {
        delete relationship_path(rel)
      }.not_to change(Relationship, :count)

      expect(response).to redirect_to(root_path)
      follow_redirect!
      expect(response.body).to include("Not allowed")
    end
  end
end
