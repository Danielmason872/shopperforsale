require "application_system_test_case"

class ItemPagesTest < ApplicationSystemTestCase
  setup do
    @item_page = item_pages(:one)
  end

  test "visiting the index" do
    visit item_pages_url
    assert_selector "h1", text: "Item pages"
  end

  test "should create item page" do
    visit item_pages_url
    click_on "New item page"

    click_on "Create Item page"

    assert_text "Item page was successfully created"
    click_on "Back"
  end

  test "should update Item page" do
    visit item_page_url(@item_page)
    click_on "Edit this item page", match: :first

    click_on "Update Item page"

    assert_text "Item page was successfully updated"
    click_on "Back"
  end

  test "should destroy Item page" do
    visit item_page_url(@item_page)
    click_on "Destroy this item page", match: :first

    assert_text "Item page was successfully destroyed"
  end
end
