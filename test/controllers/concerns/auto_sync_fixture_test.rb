require "test_helper"

class AutoSyncFixtureTest < ActionDispatch::IntegrationTest
  test "requests do not auto-sync the fixture family after the date changes" do
    sign_in users(:family_admin)

    travel_to Time.current.tomorrow.beginning_of_day

    assert_no_difference "Sync.count" do
      get root_path
    end
  end
end
