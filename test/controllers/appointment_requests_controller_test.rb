require "test_helper"

class AppointmentRequestsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get appointment_requests_new_url
    assert_response :success
  end

  test "should get create" do
    get appointment_requests_create_url
    assert_response :success
  end
end
