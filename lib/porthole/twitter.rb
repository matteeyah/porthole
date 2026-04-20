require "x"
require "json"

module Porthole
  class Twitter
    # Wraps Twitter/X API v2. Requires TWITTER_API_KEY, TWITTER_API_SECRET,
    # TWITTER_ACCESS_TOKEN, TWITTER_ACCESS_SECRET env vars.
    def initialize
      @client = X::Client.new(
        api_key:             Credentials.get("TWITTER_API_KEY"),
        api_key_secret:      Credentials.get("TWITTER_API_SECRET"),
        access_token:        Credentials.get("TWITTER_ACCESS_TOKEN"),
        access_token_secret: Credentials.get("TWITTER_ACCESS_SECRET")
      )
    end

    def post(text)
      @client.post("tweets", JSON.generate({ text: text }))
    end
  end
end
