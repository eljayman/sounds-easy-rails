require "test_helper"

class SoundboardControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get soundboard_index_url
    assert_response :success
  end
end
