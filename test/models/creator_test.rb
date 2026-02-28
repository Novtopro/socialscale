require "test_helper"

class CreatorTest < ActiveSupport::TestCase
  test "valid with all required attributes" do
    creator = Creator.new(name: "Test Creator", email: "new_test@example.com")
    assert creator.valid?
  end

  test "invalid without name" do
    creator = Creator.new(email: "test@example.com")
    assert_not creator.valid?
    assert_includes creator.errors[:name], "can't be blank"
  end

  test "invalid without email" do
    creator = Creator.new(name: "Test")
    assert_not creator.valid?
    assert_includes creator.errors[:email], "can't be blank"
  end

  test "invalid with duplicate email" do
    existing = creators(:one)
    creator = Creator.new(name: "Another", email: existing.email)
    assert_not creator.valid?
    assert_includes creator.errors[:email], "has already been taken"
  end

  test "invalid with malformed email" do
    invalid_emails = ["plaintext", "@no-local.com", "spaces in@email.com"]
    invalid_emails.each do |email|
      creator = Creator.new(name: "Test", email: email)
      assert_not creator.valid?, "#{email} should be invalid"
    end
  end

  test "valid with proper email format" do
    creator = Creator.new(name: "Test", email: "valid.user+tag@example.co.jp")
    assert creator.valid?
  end

  test "has many contents association" do
    creator = creators(:one)
    assert_respond_to creator, :contents
    assert_kind_of ActiveRecord::Associations::CollectionProxy, creator.contents
  end

  test "dependent destroy removes contents" do
    creator = creators(:one)
    content_count = creator.contents.count
    assert content_count > 0

    assert_difference("Content.count", -content_count) do
      creator.destroy
    end
  end
end
