require "test_helper"

class SearchBoxesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @search_box = search_boxes(:one)
  end

  test "should get index" do
    get search_boxes_url
    assert_response :success
  end

  test "should get new" do
    get new_search_box_url
    assert_response :success
  end

  test "should create search_box" do
    assert_difference("SearchBox.count") do
      post search_boxes_url, params: { search_box: {  } }
    end

    assert_redirected_to search_box_url(SearchBox.last)
  end

  test "should show search_box" do
    get search_box_url(@search_box)
    assert_response :success
  end

  test "should get edit" do
    get edit_search_box_url(@search_box)
    assert_response :success
  end

  test "should update search_box" do
    patch search_box_url(@search_box), params: { search_box: {  } }
    assert_redirected_to search_box_url(@search_box)
  end

  test "should destroy search_box" do
    assert_difference("SearchBox.count", -1) do
      delete search_box_url(@search_box)
    end

    assert_redirected_to search_boxes_url
  end
end
