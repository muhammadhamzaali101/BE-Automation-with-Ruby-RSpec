# frozen_string_literal: true
require "faraday"
require "faraday/retry"
require "faraday_middleware"
require "json-schema"
require "uri"

module Helper

  # JSON Schema Validator
  RSpec::Matchers.define :validate_json_schema do |schema_name|
    match do |actual|
      schema = Schema.load(schema_name)
      JSON::Validator.validate!(schema, actual, strict: false)
      true
    rescue JSON::Schema::ValidationError => e
      @error = e
      false
    end

    failure_message { "expected JSON to match schema #{schema_name} but failed: #{@error}" }
  end

  # Base URL and API Key
  def base_url
    ENV.fetch("GIPHY_BASE_URL")
  end

  def api_key
    ENV.fetch("GIPHY_API_KEY")
  end

  # Faraday connection (singleton)
  def giphy_conn
    @conn ||= Faraday.new(base_url) do |f|
      f.request :retry, max: 2, interval: 0.2, backoff_factor: 2,
                        retry_statuses: [429, 500, 502, 503, 504, 404]
      f.response :json, content_type: /\bjson$/
      f.adapter Faraday.default_adapter
    end
  end

  # Generic GET request for any endpoint
  def get_request(endpoint, params = {})
    # Merge API key
    params = { api_key: api_key }.merge(params)
    giphy_conn.get(endpoint, params)
  end

  # Assertions
  def assert_equal(resp, expected)
    actual = case resp
             when Faraday::Response then resp.status
             when Hash then resp[:status] || resp["status"] || resp.fetch("status", nil)
             when Integer then resp
             else
               raise ArgumentError, "Unsupported response type: #{resp.class}"
             end

    return puts "Status OK: #{actual}" if actual == expected
    raise "Expected status #{expected}, got #{actual}"
  end

  def assert_max_length(actual_length, limit)
    if actual_length <= limit
      puts "Length OK"
    else
      raise "Expected array length <= #{limit}, but got #{actual_length}"
    end
  end
end
