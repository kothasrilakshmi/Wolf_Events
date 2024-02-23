require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @attendee = attendees(:attendee_one)
  end

  test "should get new" do
    get login_url 
    assert_response :success
  end

  test "should log in" do
    post sessions_url, params: { email: @attendee.email, password: 'attendee1password' }
    assert_redirected_to root_url
    assert_equal @attendee.id, session[:attendee_id]
  end

  test "should log out" do
    get logout_url 
    assert_redirected_to root_url
    assert_nil session[:attendee_id]
  end
end
