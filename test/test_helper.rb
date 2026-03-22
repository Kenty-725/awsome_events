ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require_relative "sign_in_helper"
require "rails/test_help"
require "minitest/mock"

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: 1)

    # Use FactoryBot instead of fixtures
    include FactoryBot::Syntax::Methods

    # Add more helper methods to be used by all tests here...
  end
end
