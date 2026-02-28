require "test_helper"

class Contents::CreateTest < ActiveSupport::TestCase
  setup do
    @creator = creators(:one)
  end

  test "creates content with valid params" do
    params = {
      title: "New Post",
      social_media_url: "https://www.instagram.com/p/new123",
      social_media_provider: "instagram"
    }

    result = Contents::Create.call(creator: @creator, params: params)

    assert result.success?
    assert result.result.persisted?
    assert_equal "New Post", result.result.title
    assert_equal @creator, result.result.creator
    assert_equal "instagram", result.result.social_media_provider
  end

  test "returns content record on success" do
    params = {
      title: "Test Video",
      social_media_url: "https://www.tiktok.com/@user/video/789",
      social_media_provider: "tiktok"
    }

    result = Contents::Create.call(creator: @creator, params: params)

    assert_kind_of Content, result.result
    assert result.result.persisted?
  end

  test "fails with missing title" do
    params = {
      social_media_url: "https://www.instagram.com/p/abc",
      social_media_provider: "instagram"
    }

    result = Contents::Create.call(creator: @creator, params: params)

    assert_not result.success?
    assert result.errors[:title].any?
  end

  test "fails with invalid URL" do
    params = {
      title: "Test",
      social_media_url: "not-a-url",
      social_media_provider: "instagram"
    }

    result = Contents::Create.call(creator: @creator, params: params)

    assert_not result.success?
    assert result.errors[:social_media_url].any?
  end

  test "fails with missing provider" do
    params = {
      title: "Test",
      social_media_url: "https://example.com/post"
    }

    result = Contents::Create.call(creator: @creator, params: params)

    assert_not result.success?
    assert result.errors[:social_media_provider].any?
  end

  test "returns content object on failure for form re-rendering" do
    params = { title: "", social_media_url: "", social_media_provider: "instagram" }

    result = Contents::Create.call(creator: @creator, params: params)

    assert_not result.success?
    assert_kind_of Content, result.result
    assert_not result.result.persisted?
  end

  test "increments creator contents_count on success" do
    params = {
      title: "Counter Test",
      social_media_url: "https://www.youtube.com/watch?v=test",
      social_media_provider: "youtube"
    }

    assert_difference -> { @creator.reload.contents_count }, 1 do
      Contents::Create.call(creator: @creator, params: params)
    end
  end

  test "does not increment counter on failure" do
    params = { title: "", social_media_url: "", social_media_provider: "instagram" }

    assert_no_difference -> { @creator.reload.contents_count } do
      Contents::Create.call(creator: @creator, params: params)
    end
  end

  test "persists content to database" do
    params = {
      title: "Persisted Post",
      social_media_url: "https://www.instagram.com/p/persist123",
      social_media_provider: "instagram"
    }

    assert_difference("Content.count", 1) do
      Contents::Create.call(creator: @creator, params: params)
    end
  end

  test "does not persist content on validation failure" do
    params = { title: "", social_media_url: "" }

    assert_no_difference("Content.count") do
      Contents::Create.call(creator: @creator, params: params)
    end
  end
end
