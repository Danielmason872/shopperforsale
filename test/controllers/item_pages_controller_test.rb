require "test_helper"

class ItemPagesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @item_page = item_pages(:one)
  end

  test "should get index" do
    get item_pages_url
    assert_response :success
  end

  test "should get new" do
    get new_item_page_url
    assert_response :success
  end

  test "should create item_page" do
    assert_difference("ItemPage.count") do
      post item_pages_url, params: { item_page: {  } }
    end

    assert_redirected_to item_page_url(ItemPage.last)
  end

  test "should show item_page" do
    get item_page_url(@item_page)
    assert_response :success
  end

  test "should get edit" do
    get edit_item_page_url(@item_page)
    assert_response :success
  end

  test "should update item_page" do
    patch item_page_url(@item_page), params: { item_page: {  } }
    assert_redirected_to item_page_url(@item_page)
  end

  test "should destroy item_page" do
    assert_difference("ItemPage.count", -1) do
      delete item_page_url(@item_page)
    end

    assert_redirected_to item_pages_url
  end
end
