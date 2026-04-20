module Porthole
  class Config
    DEFAULTS = {
      "auto_post" => false,
      "tone" => "casual"
    }.freeze

    attr_reader :data

    def initialize(path = "porthole.yml")
      @data = DEFAULTS.merge(load(path))
    end

    def [](key)
      @data[key.to_s]
    end

    private

    def load(path)
      return {} unless File.exist?(path)

      require "yaml"
      YAML.safe_load(File.read(path)) || {}
    end
  end
end
