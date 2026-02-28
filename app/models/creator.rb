class Creator < ApplicationRecord
  has_many :contents, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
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
