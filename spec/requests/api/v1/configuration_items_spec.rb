require "rails_helper"

RSpec.describe "API V1 ConfigurationItems", type: :request do
  let!(:ci) { create(:configuration_item, name: "web-server-1") }

  it "returns list of CIs as JSON" do
    get "/api/v1/configuration_items"

    expect(response).to have_http_status(:ok)
    json = JSON.parse(response.body)
    expect(json).to be_an(Array)
    expect(json.first["name"]).to eq("web-server-1")
  end

  it "returns a single CI as JSON" do
    get "/api/v1/configuration_items/#{ci.id}"

    expect(response).to have_http_status(:ok)
    json = JSON.parse(response.body)
    expect(json["id"]).to eq(ci.id)
    expect(json["name"]).to eq("web-server-1")
  end
end
