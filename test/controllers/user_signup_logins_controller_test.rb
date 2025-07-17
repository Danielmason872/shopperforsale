require "test_helper"

class UserSignupLoginsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user_signup_login = user_signup_logins(:one)
  end

  test "should get index" do
    get user_signup_logins_url
    assert_response :success
  end

  test "should get new" do
    get new_user_signup_login_url
    assert_response :success
  end

  test "should create user_signup_login" do
    assert_difference("UserSignupLogin.count") do
      post user_signup_logins_url, params: { user_signup_login: {  } }
    end

    assert_redirected_to user_signup_login_url(UserSignupLogin.last)
  end

  test "should show user_signup_login" do
    get user_signup_login_url(@user_signup_login)
    assert_response :success
  end

  test "should get edit" do
    get edit_user_signup_login_url(@user_signup_login)
    assert_response :success
  end

  test "should update user_signup_login" do
    patch user_signup_login_url(@user_signup_login), params: { user_signup_login: {  } }
    assert_redirected_to user_signup_login_url(@user_signup_login)
  end

  test "should destroy user_signup_login" do
    assert_difference("UserSignupLogin.count", -1) do
      delete user_signup_login_url(@user_signup_login)
    end

    assert_redirected_to user_signup_logins_url
  end
end
