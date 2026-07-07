require "test_helper"

class Api::V1::CustomerPurchasesControllerTest < ActionDispatch::IntegrationTest
  test "should get create" do
    get api_v1_customer_purchases_create_url
    assert_response :success
  end

  test "should get show" do
    get api_v1_customer_purchases_show_url
    assert_response :success
  end
end
