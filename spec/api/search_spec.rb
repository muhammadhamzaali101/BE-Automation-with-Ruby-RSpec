# frozen_string_literal: true
require "spec_helper"
require_relative "../../spec/support/helper"
require_relative "../../spec/support/constants"
require_relative "../../routes/routes"

RSpec.describe "GIPHY Search API" do
  include Helper  # include our helper methods
  include Constants # include our constants
  include Routes    # include our routes

  it "When search request sent with the given query, offset, and limit then response is correct" do
    
    # Get call for the search function
    resp = get_request(
      Routes::SEARCH,
      {
        q: Constants::SEARCH_QUERY,
        limit: Constants::SEARCH_LIMIT,
        offset: Constants::SEARCH_OFFSET
      }
    )

    # Assert response status
    assert_equal(resp, 200)

    body = resp.body
    # Assert meta status
    assert_equal(body.dig("meta", "status"), 200)

    # Verify pagination
    pagination = body.fetch("pagination")
    data       = body.fetch("data")
    assert_equal(pagination.fetch("offset"), Constants::SEARCH_OFFSET)
    assert_equal(pagination.fetch("count"), data.length)
    assert_max_length(data.length, Constants::SEARCH_LIMIT)

    # Verifying Schema
    expect(body).to validate_json_schema("search_success")
  end
end
