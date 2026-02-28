require "test_helper"

class ContentTest < ActiveSupport::TestCase
  setup do
    @creator = creators(:one)
  end

  test "valid with all required attributes" do
    content = Content.new(
      creator: @creator,
      title: "Test Post",
      social_media_url: "https://www.instagram.com/p/test123",
      social_media_provider: "instagram"
    )
    assert content.valid?
  end

  test "invalid without title" do
    content = Content.new(
      creator: @creator,
      social_media_url: "https://www.instagram.com/p/test",
      social_media_provider: "instagram"
    )
    assert_not content.valid?
    assert_includes content.errors[:title], "can't be blank"
  end

  test "invalid without social_media_url" do
    content = Content.new(
      creator: @creator,
      title: "Test",
      social_media_provider: "instagram"
    )
    assert_not content.valid?
    assert_includes content.errors[:social_media_url], "can't be blank"
  end

  test "invalid with non-URL social_media_url" do
    content = Content.new(
      creator: @creator,
      title: "Test",
      social_media_url: "not-a-valid-url",
      social_media_provider: "instagram"
    )
    assert_not content.valid?
    assert_includes content.errors[:social_media_url], "must be a valid URL"
  end

  test "invalid with ftp URL" do
    content = Content.new(
      creator: @creator,
      title: "Test",
      social_media_url: "ftp://files.example.com/file",
      social_media_provider: "instagram"
    )
    assert_not content.valid?
  end

  test "valid with http URL" do
    content = Content.new(
      creator: @creator,
      title: "Test",
      social_media_url: "http://example.com/post",
      social_media_provider: "instagram"
    )
    assert content.valid?
  end

  test "valid with https URL" do
    content = Content.new(
      creator: @creator,
      title: "Test",
      social_media_url: "https://www.instagram.com/p/abc",
      social_media_provider: "instagram"
    )
    assert content.valid?
  end

  test "invalid without social_media_provider" do
    content = Content.new(
      creator: @creator,
      title: "Test",
      social_media_url: "https://example.com"
    )
    assert_not content.valid?
    assert_includes content.errors[:social_media_provider], "can't be blank"
  end

  test "raises ArgumentError for invalid social_media_provider" do
    assert_raises(ArgumentError) do
      Content.new(social_media_provider: "facebook")
    end
  end

  test "accepts instagram provider" do
    content = Content.new(
      creator: @creator, title: "Test",
      social_media_url: "https://instagram.com/p/123",
      social_media_provider: "instagram"
    )
    assert content.valid?
    assert content.instagram?
  end

  test "accepts tiktok provider" do
    content = Content.new(
      creator: @creator, title: "Test",
      social_media_url: "https://tiktok.com/@user/video/123",
      social_media_provider: "tiktok"
    )
    assert content.valid?
    assert content.tiktok?
  end

  test "accepts youtube provider" do
    content = Content.new(
      creator: @creator, title: "Test",
      social_media_url: "https://youtube.com/watch?v=abc",
      social_media_provider: "youtube"
    )
    assert content.valid?
    assert content.youtube?
  end

  test "belongs to creator" do
    content = contents(:instagram_post)
    assert_equal creators(:one), content.creator
  end

  test "updates counter cache on create" do
    assert_difference -> { @creator.reload.contents_count }, 1 do
      Content.create!(
        creator: @creator,
        title: "Counter Test",
        social_media_url: "https://example.com/test",
        social_media_provider: "instagram"
      )
    end
  end

  test "updates counter cache on destroy" do
    content = contents(:instagram_post)
    creator = content.creator

    assert_difference -> { creator.reload.contents_count }, -1 do
      content.destroy
    end
  end
end
