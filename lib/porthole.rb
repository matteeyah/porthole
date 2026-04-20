require_relative "porthole/version"
require_relative "porthole/credentials"
require_relative "porthole/config"
require_relative "porthole/github"
require_relative "porthole/twitter"
require_relative "porthole/generator"
require_relative "porthole/agent"

module Porthole
  def self.run(payload, format: :webhook, config: Config.new)
    Agent.new(config: config).run(payload, format: format)
  end
end
