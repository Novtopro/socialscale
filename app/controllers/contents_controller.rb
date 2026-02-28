class ContentsController < ApplicationController
  before_action :set_creator
  before_action :set_content, only: %i[edit update]

  def new
    @content = @creator.contents.build
  end

  def create
    command = Contents::Create.call(creator: @creator, params: content_params)

    if command.success?
      redirect_to creator_path(@creator), notice: "Content was successfully created."
    else
      @content = command.result
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @content.update(content_params)
      redirect_to creator_path(@creator), notice: "Content was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_creator
    @creator = Creator.find(params[:creator_id])
  end

  def set_content
    @content = @creator.contents.find(params[:id])
  end

  def content_params
    params.require(:content).permit(:title, :social_media_url, :social_media_provider)
  end
end
