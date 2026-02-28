class HomeController < ApplicationController
  def index
    @total_creators = Creator.count
    @total_contents = Content.count
    @provider_counts = Content.group(:social_media_provider).count
  end
end
