require "rails_helper"

RSpec.describe "ConfigurationItems", type: :request do
  let(:admin)  { create(:user, :admin) }
  let(:viewer) { create(:user, :viewer) }
  let!(:ci)    { create(:configuration_item) }

  it "allows viewer to see index" do
    sign_in viewer
    get configuration_items_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Configuration items")
  end

  describe "create" do
    it "blocks viewer from creating CI" do
      sign_in viewer

      post configuration_items_path, params: {
        configuration_item: {
          name: "ci99",
          kind: :application,
          status: :active,
          env: :production
        }
      }

      expect(response).to redirect_to(root_path)
      follow_redirect!
      expect(response.body).to include("Not allowed")
    end

    it "allows admin to create CI" do
      sign_in admin

      expect {
        post configuration_items_path, params: {
          configuration_item: {
            name: "ci99",
            kind: :application,
            status: :active,
            env: :production
          }
        }
      }.to change(ConfigurationItem, :count).by(1)

      expect(response).to redirect_to(ConfigurationItem.last)
    end
  end

  describe "destroy" do
    let!(:a) { create(:configuration_item) }
    let!(:b) { create(:configuration_item) }
    let!(:rel) { create(:relationship, source: a, target: b) }

    it "allows admin to destroy CI and removes its relationships" do
      sign_in admin

      expect {
        delete configuration_item_path(a)
      }.to change(ConfigurationItem, :count).by(-1)
       .and change(Relationship, :count).by(-1)

      expect(response).to redirect_to(configuration_items_path)
    end

    it "prevents viewer from destroying CI" do
      sign_in viewer

      expect {
        delete configuration_item_path(a)
      }.not_to change(ConfigurationItem, :count)

      expect(response).to redirect_to(root_path)
      follow_redirect!
      expect(response.body).to include("Not allowed")
    end
  end

end
