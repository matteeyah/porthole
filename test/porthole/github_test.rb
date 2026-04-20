require "test_helper"

class GitHubTest < Minitest::Test
  PAYLOAD = {
    "repository"  => { "full_name" => "acme/myapp" },
    "head_commit" => {
      "id"      => "abc123",
      "message" => "Add dark mode",
      "url"     => "https://github.com/acme/myapp/commit/abc123"
    }
  }.freeze

  def test_parse_returns_webhook_payload
    result = Porthole::GitHub.parse(PAYLOAD)
    assert_instance_of Porthole::GitHub::WebhookPayload, result
  end

  def test_extracts_repo
    assert_equal "acme/myapp", Porthole::GitHub.parse(PAYLOAD).repo
  end

  def test_extracts_commit_message
    assert_equal "Add dark mode", Porthole::GitHub.parse(PAYLOAD).commit_message
  end

  def test_extracts_sha
    assert_equal "abc123", Porthole::GitHub.parse(PAYLOAD).sha
  end

  def test_extracts_diff_url
    assert_equal "https://github.com/acme/myapp/commit/abc123",
                 Porthole::GitHub.parse(PAYLOAD).diff_url
  end

  def test_to_h_contains_all_fields
    result = Porthole::GitHub.parse(PAYLOAD).to_h
    assert_equal :repo,           result.keys[0]
    assert_equal "acme/myapp",    result[:repo]
    assert_equal "Add dark mode", result[:commit_message]
    assert_equal "abc123",        result[:sha]
  end

  def test_missing_fields_are_nil
    payload  = Porthole::GitHub.parse({})
    assert_nil payload.repo
    assert_nil payload.commit_message
    assert_nil payload.sha
    assert_nil payload.diff_url
  end
end
