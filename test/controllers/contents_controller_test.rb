require "test_helper"

class ContentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @creator = creators(:one)
    @content = contents(:instagram_post)
  end

  test "should get new" do
    get new_creator_content_url(@creator)
    assert_response :success
  end

  test "new renders form fields" do
    get new_creator_content_url(@creator)
    assert_select "form" do
      assert_select "input[name='content[title]']"
      assert_select "input[name='content[social_media_url]']"
      assert_select "select[name='content[social_media_provider]']"
    end
  end

  test "should create content with valid params" do
    assert_difference("Content.count", 1) do
      post creator_contents_url(@creator), params: {
        content: {
          title: "New Test Post",
          social_media_url: "https://www.instagram.com/p/newtest",
          social_media_provider: "instagram"
        }
      }
    end
    assert_redirected_to creator_url(@creator)
    follow_redirect!
    assert_select "div", text: /Content was successfully created/
  end

  test "should not create content with invalid params" do
    assert_no_difference("Content.count") do
      post creator_contents_url(@creator), params: {
        content: {
          title: "",
          social_media_url: "",
          social_media_provider: "instagram"
        }
      }
    end
    assert_response :unprocessable_entity
  end

  test "create renders validation errors" do
    post creator_contents_url(@creator), params: {
      content: {
        title: "",
        social_media_url: "invalid",
        social_media_provider: "instagram"
      }
    }
    assert_response :unprocessable_entity
    assert_select "li", text: /can't be blank/
  end

  test "should get edit" do
    get edit_creator_content_url(@creator, @content)
    assert_response :success
  end

  test "edit pre-fills form with existing values" do
    get edit_creator_content_url(@creator, @content)
    assert_select "input[name='content[title]'][value='#{@content.title}']"
  end

  test "should update content with valid params" do
    patch creator_content_url(@creator, @content), params: {
      content: { title: "Updated Title" }
    }
    assert_redirected_to creator_url(@creator)
    assert_equal "Updated Title", @content.reload.title
  end

  test "should not update content with invalid params" do
    patch creator_content_url(@creator, @content), params: {
      content: { title: "" }
    }
    assert_response :unprocessable_entity
  end

  test "update renders validation errors" do
    patch creator_content_url(@creator, @content), params: {
      content: { title: "", social_media_url: "bad" }
    }
    assert_response :unprocessable_entity
    assert_select "li", text: /can't be blank/
  end
end
