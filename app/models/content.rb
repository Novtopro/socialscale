class Content < ApplicationRecord
  belongs_to :creator, counter_cache: true

  enum :social_media_provider, { instagram: "instagram", tiktok: "tiktok", youtube: "youtube" }

  validates :title, presence: true
  validates :social_media_url, presence: true,
    format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]), message: "must be a valid URL" }
  validates :social_media_provider, presence: true
end

# == Schema Information
#
# Table name: contents
#
#  id                    :integer          not null, primary key
#  social_media_provider :string(50)       not null
#  social_media_url      :string           not null
#  title                 :string           not null
#  created_at            :datetime         not null
#  updated_at            :datetime         not null
#  creator_id            :integer          not null
#
# Indexes
#
#  index_contents_on_creator_id  (creator_id)
#
# Foreign Keys
#
#  creator_id  (creator_id => creators.id)
#
