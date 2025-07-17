require "test_helper"

class SalesItemsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @sales_item = sales_items(:one)
  end

  test "should get index" do
    get sales_items_url
    assert_response :success
  end

  test "should get new" do
    get new_sales_item_url
    assert_response :success
  end

  test "should create sales_item" do
    assert_difference("SalesItem.count") do
      post sales_items_url, params: { sales_item: {  } }
    end

    assert_redirected_to sales_item_url(SalesItem.last)
  end

  test "should show sales_item" do
    get sales_item_url(@sales_item)
    assert_response :success
  end

  test "should get edit" do
    get edit_sales_item_url(@sales_item)
    assert_response :success
  end

  test "should update sales_item" do
    patch sales_item_url(@sales_item), params: { sales_item: {  } }
    assert_redirected_to sales_item_url(@sales_item)
  end

  test "should destroy sales_item" do
    assert_difference("SalesItem.count", -1) do
      delete sales_item_url(@sales_item)
    end

    assert_redirected_to sales_items_url
  end
end
