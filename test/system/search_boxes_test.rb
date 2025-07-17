require "application_system_test_case"

class SearchBoxesTest < ApplicationSystemTestCase
  setup do
    @search_box = search_boxes(:one)
  end

  test "visiting the index" do
    visit search_boxes_url
    assert_selector "h1", text: "Search boxes"
  end

  test "should create search box" do
    visit search_boxes_url
    click_on "New search box"

    click_on "Create Search box"

    assert_text "Search box was successfully created"
    click_on "Back"
  end

  test "should update Search box" do
    visit search_box_url(@search_box)
    click_on "Edit this search box", match: :first

    click_on "Update Search box"

    assert_text "Search box was successfully updated"
    click_on "Back"
  end

  test "should destroy Search box" do
    visit search_box_url(@search_box)
    click_on "Destroy this search box", match: :first

    assert_text "Search box was successfully destroyed"
  end
end
