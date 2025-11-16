class Api::V1::ConfigurationItemsController < ApplicationController
  skip_before_action :authenticate_user!
  skip_before_action :authorize_user

  def index
    items = ConfigurationItem.all
    render json: items.as_json(only: %i[id name kind status env])
  end

  def show
    item = ConfigurationItem.find(params[:id])
    render json: item.as_json(only: %i[id name kind status env], methods: %i[target_ids source_ids])
  end
end
