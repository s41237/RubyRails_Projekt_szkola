require "test_helper"

class PackageServicesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @package_service = package_services(:one)
  end

  test "should get index" do
    get package_services_url
    assert_response :success
  end

  test "should get new" do
    get new_package_service_url
    assert_response :success
  end

  test "should create package_service" do
    assert_difference("PackageService.count") do
      post package_services_url, params: { package_service: { additional_service_id: @package_service.additional_service_id, package_id: @package_service.package_id } }
    end

    assert_redirected_to package_service_url(PackageService.last)
  end

  test "should show package_service" do
    get package_service_url(@package_service)
    assert_response :success
  end

  test "should get edit" do
    get edit_package_service_url(@package_service)
    assert_response :success
  end

  test "should update package_service" do
    patch package_service_url(@package_service), params: { package_service: { additional_service_id: @package_service.additional_service_id, package_id: @package_service.package_id } }
    assert_redirected_to package_service_url(@package_service)
  end

  test "should destroy package_service" do
    assert_difference("PackageService.count", -1) do
      delete package_service_url(@package_service)
    end

    assert_redirected_to package_services_url
  end
end
