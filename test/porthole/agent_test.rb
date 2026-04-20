require "test_helper"

class AgentTest < Minitest::Test
  PAYLOAD = {
    "repository"  => { "full_name" => "acme/myapp" },
    "head_commit" => { "id" => "abc123", "message" => "Ship it", "url" => "https://example.com" }
  }.freeze

  DUMMY_TWITTER_ENV = {
    "TWITTER_API_KEY"      => "ak",
    "TWITTER_API_SECRET"   => "as",
    "TWITTER_ACCESS_TOKEN" => "at",
    "TWITTER_ACCESS_SECRET"=> "as2"
  }.freeze

  def setup
    DUMMY_TWITTER_ENV.each { |k, v| ENV[k] = v }
  end

  def teardown
    DUMMY_TWITTER_ENV.each_key { |k| ENV.delete(k) }
  end

  def test_run_raises_not_implemented
    stub_request(:post, "https://api.anthropic.com/v1/messages")
      .to_return(
        status: 200,
        headers: { "Content-Type" => "application/json" },
        body: JSON.dump(
          id: "msg_123", type: "message", role: "assistant", model: "claude-sonnet-4-6",
          content: [{ type: "text", text: "dummy tweet" }],
          stop_reason: "end_turn", usage: { input_tokens: 10, output_tokens: 5 }
        )
      )
    config = Porthole::Config.new("/nonexistent/porthole.yml")
    agent  = Porthole::Agent.new(config: config)
    assert_raises(NotImplementedError) { agent.run(PAYLOAD) }
  end
end
