require "test_helper"

class AgentTest < Minitest::Test
  PAYLOAD = {
    "repository"  => { "full_name" => "acme/myapp" },
    "head_commit" => { "id" => "abc123", "message" => "Ship it", "url" => "https://example.com" }
  }.freeze

  DUMMY_TWITTER_ENV = {
    "TWITTER_BEARER_TOKEN" => "bt",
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
    config = Porthole::Config.new("/nonexistent/porthole.yml")
    agent  = Porthole::Agent.new(config: config)
    assert_raises(NotImplementedError) { agent.run(PAYLOAD) }
  end
end
