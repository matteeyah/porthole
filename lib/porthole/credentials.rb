# frozen_string_literal: true

require "yaml"
require "fileutils"

module Porthole
  class Credentials
    KEYS = %w[
      ANTHROPIC_API_KEY
      TWITTER_API_KEY
      TWITTER_API_SECRET
      TWITTER_ACCESS_TOKEN
      TWITTER_ACCESS_SECRET
    ].freeze

    def self.config_dir
      base = ENV.fetch("XDG_CONFIG_HOME", File.join(Dir.home, ".config"))
      File.join(base, "porthole")
    end

    def self.path
      File.join(config_dir, "credentials.yml")
    end

    def self.get(key)
      value = ENV[key] || instance[key]
      raise KeyError, "credential #{key} not set — run `porthole auth login`" unless value

      value
    end

    def self.save(data)
      FileUtils.mkdir_p(config_dir)
      File.write(path, data.to_yaml)
      File.chmod(0o600, path)
      @instance = nil
    end

    def self.clear
      File.delete(path) if File.exist?(path)
      reset!
    end

    def self.reset!
      @instance = nil
    end

    def self.status
      stored = instance.data
      KEYS.map do |key|
        source = if ENV[key]
          :env
        elsif stored[key]
          :file
        end
        [key, source]
      end.to_h
    end

    def self.instance
      @instance ||= new
    end

    def [](key)
      data[key.to_s]
    end

    def data
      @data ||= load_file
    end

    private

    def load_file
      return {} unless File.exist?(self.class.path)

      YAML.safe_load(File.read(self.class.path)) || {}
    end
  end
end
