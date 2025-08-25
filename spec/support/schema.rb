# frozen_string_literal: true
require "json"
module Schema
  ROOT = File.expand_path("../..", __dir__)
  def self.load(name)
    path = File.join(ROOT, "schemas", "#{name}.json")
    JSON.parse(File.read(path))
  end
end
