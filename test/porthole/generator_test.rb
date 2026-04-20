require "test_helper"

class GeneratorTest < Minitest::Test
  def setup
    @config    = Porthole::Config.new("/nonexistent/porthole.yml")
    @generator = Porthole::Generator.new(@config)
  end

  def test_generate_returns_tweet_text
    stub_request(:post, "https://api.anthropic.com/v1/messages")
      .to_return(
        status: 200,
        headers: { "Content-Type" => "application/json" },
        body: JSON.dump(
          id: "msg_123", type: "message", role: "assistant", model: "claude-sonnet-4-6",
          content: [{ type: "text", text: "Hello tweet!" }],
          stop_reason: "end_turn", usage: { input_tokens: 10, output_tokens: 5 }
        )
      )
    event = Porthole::GitHub.parse({}, format: :webhook)
    assert_equal "Hello tweet!", @generator.generate(event)
  end
end
