class CreatorsController < ApplicationController
  def index
    @creators = Creator.order(created_at: :desc)
    @creators = @creators.where("name LIKE ?", "%#{params[:search]}%") if params[:search].present?
  end

  def show
    @creator = Creator.find(params[:id])
    scope = @creator.contents.order(created_at: :desc)
    scope = scope.where(social_media_provider: params[:provider]) if params[:provider].present?
    @pagy, @contents = pagy(:offset, scope, limit: 10)
  end
end
