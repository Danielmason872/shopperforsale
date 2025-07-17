require "application_system_test_case"

class UserSignupLoginsTest < ApplicationSystemTestCase
  setup do
    @user_signup_login = user_signup_logins(:one)
  end

  test "visiting the index" do
    visit user_signup_logins_url
    assert_selector "h1", text: "User signup logins"
  end

  test "should create user signup login" do
    visit user_signup_logins_url
    click_on "New user signup login"

    click_on "Create User signup login"

    assert_text "User signup login was successfully created"
    click_on "Back"
  end

  test "should update User signup login" do
    visit user_signup_login_url(@user_signup_login)
    click_on "Edit this user signup login", match: :first

    click_on "Update User signup login"

    assert_text "User signup login was successfully updated"
    click_on "Back"
  end

  test "should destroy User signup login" do
    visit user_signup_login_url(@user_signup_login)
    click_on "Destroy this user signup login", match: :first

    assert_text "User signup login was successfully destroyed"
  end
end
