module Porthole
  class Generator
    # Generates a tweet from a parsed GitHub event using Claude.
    # Requires ANTHROPIC_API_KEY env var.
    MODEL = "claude-sonnet-4-6"

    def initialize(config)
      @config = config
    end

    def generate(event)
      raise NotImplementedError, "Generator#generate not yet implemented"
    end

    private

    def build_prompt(event)
      raise NotImplementedError, "Generator#build_prompt not yet implemented"
    end
  end
end
