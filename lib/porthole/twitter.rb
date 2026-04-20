module Porthole
  class Twitter
    # Wraps Twitter/X API v2. Requires TWITTER_BEARER_TOKEN,
    # TWITTER_API_KEY, TWITTER_API_SECRET, TWITTER_ACCESS_TOKEN,
    # TWITTER_ACCESS_SECRET env vars.
    TWEET_ENDPOINT = "https://api.twitter.com/2/tweets"

    def initialize
      @credentials = {
        bearer_token:  ENV.fetch("TWITTER_BEARER_TOKEN"),
        api_key:       ENV.fetch("TWITTER_API_KEY"),
        api_secret:    ENV.fetch("TWITTER_API_SECRET"),
        access_token:  ENV.fetch("TWITTER_ACCESS_TOKEN"),
        access_secret: ENV.fetch("TWITTER_ACCESS_SECRET")
      }
    end

    def post(text)
      raise NotImplementedError, "Twitter::post not yet implemented"
    end
  end
end
