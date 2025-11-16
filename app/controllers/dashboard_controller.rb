class DashboardController < ApplicationController
  def index
    @total = ConfigurationItem.count
    @by_kind = ConfigurationItem.group(:kind).count
    @by_status = ConfigurationItem.group(:status).count
  end
end
