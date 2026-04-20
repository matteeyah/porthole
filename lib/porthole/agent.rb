module Porthole
  class Agent
    # Orchestrates the end-to-end pipeline:
    #   GitHub event → tweet generation → post or review queue.
    def initialize(config: Config.new)
      @config    = config
      @generator = Generator.new(@config)
      @twitter   = Twitter.new
    end

    def run(payload, format: :webhook)
      event  = GitHub.parse(payload, format: format)
      tweet  = @generator.generate(event)

      if @config["auto_post"]
        @twitter.post(tweet)
      else
        enqueue(tweet)
      end
    end

    private

    def enqueue(tweet)
      raise NotImplementedError, "Agent#enqueue (review queue) not yet implemented"
    end
  end
end
