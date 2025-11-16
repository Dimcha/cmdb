class ConfigurationItemsController < ApplicationController
  before_action :set_configuration_item, only: %i[show edit update destroy]

  def index
    @configuration_items = ConfigurationItem.all

    @configuration_items = @configuration_items.where(env: params[:env]) if params[:env].present?
    @configuration_items = @configuration_items.where(kind: params[:kind]) if params[:kind].present?
    @configuration_items = @configuration_items.where(status: params[:status]) if params[:status].present?
  end

  def show
    @outgoing_relationships = @configuration_item.outgoing_relationships.includes(:target)
    @incoming_relationships = @configuration_item.incoming_relationships.includes(:source)
  end

  def new
    @configuration_item = ConfigurationItem.new
  end

  def create
    @configuration_item = ConfigurationItem.new(configuration_item_params)

    if @configuration_item.save
      redirect_to @configuration_item, notice: "Configuration item created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @configuration_item.update(configuration_item_params)
      redirect_to @configuration_item, notice: "Configuration item updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @configuration_item.destroy
      redirect_to @configuration_item, notice: "Configuration item deleted."
    else
      redirect_to configuration_items_path, notice: "Configuration item could not be deleted."
    end
  end

  private

  def set_configuration_item
    @configuration_item = ConfigurationItem.find(params[:id])
  end

  def configuration_item_params
    params.require(:configuration_item).permit(:name, :kind, :status, :env)
  end
end

