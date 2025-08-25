# RSpec API Test Automation Framework

This project is a test automation framework built in Ruby with RSpec to validate API functionality.
It follows a modular structure with helpers, schemas, and routes separated for maintainability.

## Project Structure
.
├── routes/
│   └── routes.rb              # Stores API routes/endpoints
├── schemas/
│   └── search_success.json    # JSON schema for validating responses
├── spec/
│   ├── api/
│   │   └── search_spec.rb     # API test cases (search endpoint)
│   ├── support/
│   │   ├── constants.rb       # Stores constants for tests
│   │   ├── env.rb             # Environment variable loader
│   │   ├── helper.rb          # Helper methods (request, assertions, validators)
│   │   └── schema.rb          # Schema loader
│   └── spec_helper.rb         # RSpec configuration
├── .env.test                  # Environment variables (API key, base URL)
├── .gitignore                 # Files ignored by git
├── .rspec                     # RSpec configuration file
├── Gemfile                    # Project dependencies
├── Gemfile.lock               # Dependency lock file
├── report.html                # HTML report generated after test run
└── README.md                  # Documentation

## Setup Instructions
### 1. Install Ruby

    Check if Ruby is installed:
    ruby -v

    If not, install Ruby from Ruby Downloads

### 2. Install Bundler
    gem install bundler

### 3. Install Dependencies
#### Run from project root:
    bundle install

### 4. Configure Environment Variables

    Set your API key and Base URL in .env.test:

    GIPHY_API_KEY=your_api_key_here
    GIPHY_BASE_URL=https://api.giphy.com/v1/

## Running Tests
### Run all tests
    rspec

### Run specific file
    rspec spec/api/search_spec.rb

## Run with Reporting
### Generate HTML Report
    rspec --format html --out report.html

## Open Report

### Windows:
    start report.html

### MacOS:
    open report.html

### Linux:
    xdg-open report.html