require "test_helper"

class ContentTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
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
