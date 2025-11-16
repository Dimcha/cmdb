class RelationshipsController < ApplicationController
  def create
    rel = Relationship.new(source_id: params[:source_id], target_id: params[:target_id])

    if rel.save
      redirect_back fallback_location: configuration_items_path, notice: 'Linked.'
    else
      redirect_back fallback_location: configuration_items_path, alert: rel.errors.full_messages.to_sentence
    end
  end

  def destroy
    rel = Relationship.find(params[:id])
    message = rel.destroy ? ["Unlinked.", :notice] : ["Could not unlink.", :alert]

    redirect_back fallback_location: configuration_items_path, message[1] => message[0]
  end
end
