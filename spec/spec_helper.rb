# frozen_string_literal: true
require_relative "support/env"
require_relative "support/schema"
require_relative "support/helper"
require 'allure-rspec'

RSpec.configure do |config|
  config.order = :random
  config.example_status_persistence_file_path = "spec/.rspec_status"
  Kernel.srand config.seed
end
