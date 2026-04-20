# frozen_string_literal: true

require "test_helper"
require "tempfile"
require "yaml"

class AgentTest < Minitest::Test
  include CredentialsHelper

  PAYLOAD = {
    "repository"  => { "full_name" => "acme/myapp" },
    "head_commit" => { "id" => "abc123", "message" => "Ship it", "url" => "https://example.com" }
  }.freeze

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
    file = Tempfile.new(["porthole", ".yml"])
    file.write(YAML.dump("auto_post" => false))
    file.close
    config = Porthole::Config.new(file.path)
    agent  = Porthole::Agent.new(config: config)
    assert_raises(NotImplementedError) { agent.run(PAYLOAD) }
  ensure
    file&.unlink
  end
end
