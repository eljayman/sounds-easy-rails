require "test_helper"

class SoundsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get sounds_index_url
    assert_response :success
  end
end
