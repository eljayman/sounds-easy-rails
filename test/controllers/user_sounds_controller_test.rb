require "test_helper"

class UserSoundsControllerTest < ActionDispatch::IntegrationTest
  test "should get create" do
    get user_sounds_create_url
    assert_response :success
  end

  test "should get destroy" do
    get user_sounds_destroy_url
    assert_response :success
  end
end
