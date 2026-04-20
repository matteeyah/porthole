require "anthropic"

module Porthole
  class Generator
    # Generates a tweet from a parsed GitHub event using Claude.
    # Requires ANTHROPIC_API_KEY env var.
    MODEL = "claude-sonnet-4-6"

    def initialize(config)
      @config = config
      @client = Anthropic::Client.new(api_key: Credentials.get("ANTHROPIC_API_KEY"))
    end

    def generate(event)
      message = @client.messages.create(
        model: MODEL,
        max_tokens: 512,
        messages: [{ role: "user", content: build_prompt(event) }]
      )
      message.content.find { |b| b.type == :text }&.text
    end

    private

    def build_prompt(event)
      body_line = event.body&.then { |b| "Description: #{b}\n" }
      <<~PROMPT
        You are a developer sharing an update about your project on Twitter. Write a single tweet (max 280 characters) in a #{@config["tone"]} tone. It could be about a commit, a PR, a release, or a general project milestone — pick whatever framing best fits the context below.

        Repository: #{event.repo}
        Reference: #{event.sha}
        Message: #{event.commit_message}
        #{body_line}URL: #{event.diff_url}

        Requirements:
        - Max 280 characters
        - Include the URL
        - No hashtags unless they fit naturally
        - Output only the tweet text, nothing else
      PROMPT
    end
  end
end
