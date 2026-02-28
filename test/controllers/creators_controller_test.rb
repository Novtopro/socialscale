require "test_helper"

class CreatorsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @creator = creators(:one)
  end

  test "should get index" do
    get creators_url
    assert_response :success
  end

  test "index displays creators" do
    get creators_url
    assert_response :success
    assert_select "td", text: /#{@creator.name}/
  end

  test "index filters by search" do
    get creators_url, params: { search: @creator.name }
    assert_response :success
    assert_select "td", text: /#{@creator.name}/
  end

  test "index search with no results" do
    get creators_url, params: { search: "NonExistentCreator" }
    assert_response :success
    assert_select "td", text: /No creators found/
  end

  test "should get show" do
    get creator_url(@creator)
    assert_response :success
  end

  test "show displays creator info" do
    get creator_url(@creator)
    assert_response :success
    assert_select "h1", text: @creator.name
  end

  test "show filters contents by provider" do
    get creator_url(@creator), params: { provider: "instagram" }
    assert_response :success
  end

  test "show paginates contents" do
    get creator_url(@creator), params: { page: 1 }
    assert_response :success
  end
end
