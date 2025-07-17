require "application_system_test_case"

class SalesItemsTest < ApplicationSystemTestCase
  setup do
    @sales_item = sales_items(:one)
  end

  test "visiting the index" do
    visit sales_items_url
    assert_selector "h1", text: "Sales items"
  end

  test "should create sales item" do
    visit sales_items_url
    click_on "New sales item"

    click_on "Create Sales item"

    assert_text "Sales item was successfully created"
    click_on "Back"
  end

  test "should update Sales item" do
    visit sales_item_url(@sales_item)
    click_on "Edit this sales item", match: :first

    click_on "Update Sales item"

    assert_text "Sales item was successfully updated"
    click_on "Back"
  end

  test "should destroy Sales item" do
    visit sales_item_url(@sales_item)
    click_on "Destroy this sales item", match: :first

    assert_text "Sales item was successfully destroyed"
  end
end
