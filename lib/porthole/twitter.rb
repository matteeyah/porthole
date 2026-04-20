require "x"
require "json"

module Porthole
  class Twitter
    # Wraps Twitter/X API v2. Requires TWITTER_BEARER_TOKEN,
    # TWITTER_API_KEY, TWITTER_API_SECRET, TWITTER_ACCESS_TOKEN,
    # TWITTER_ACCESS_SECRET env vars.
    def initialize
      @client = X::Client.new(
        api_key:             ENV.fetch("TWITTER_API_KEY"),
        api_key_secret:      ENV.fetch("TWITTER_API_SECRET"),
        access_token:        ENV.fetch("TWITTER_ACCESS_TOKEN"),
        access_token_secret: ENV.fetch("TWITTER_ACCESS_SECRET")
      )
      ENV.fetch("TWITTER_BEARER_TOKEN")
    end

    def post(text)
      @client.post("tweets", JSON.generate({ text: text }))
    end
  end
end
