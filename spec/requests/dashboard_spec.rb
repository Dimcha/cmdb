require "rails_helper"

RSpec.describe "Dashboard", type: :request do
  let(:admin) { create(:user, :admin) }

  it "requires login" do
    get root_path
    expect(response).to redirect_to(new_user_session_path)
  end

  it "shows dashboard for logged in user" do
    sign_in admin
    get root_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Dashboard")
  end
end
