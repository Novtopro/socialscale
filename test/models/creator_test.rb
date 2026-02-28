require "test_helper"

class CreatorTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end

# == Schema Information
#
# Table name: creators
#
#  id             :integer          not null, primary key
#  contents_count :integer          default(0), not null
#  email          :string           not null
#  name           :string           not null
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#
# Indexes
#
#  index_creators_on_email  (email) UNIQUE
#
