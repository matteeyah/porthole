require "test_helper"

class GitHubTest < Minitest::Test
  WEBHOOK_PAYLOAD = {
    "repository"  => { "full_name" => "acme/myapp" },
    "head_commit" => {
      "id"      => "abc123",
      "message" => "Add dark mode",
      "url"     => "https://github.com/acme/myapp/commit/abc123"
    }
  }.freeze

  GH_PR_PAYLOAD = {
    "number"         => 42,
    "title"          => "Add dark mode",
    "body"           => "Implements dark mode support.",
    "url"            => "https://github.com/acme/myapp/pull/42",
    "headRepository" => { "nameWithOwner" => "acme/myapp" }
  }.freeze

  GH_COMMIT_PAYLOAD = {
    "sha"      => "abc123def456",
    "commit"   => { "message" => "Add dark mode" },
    "html_url" => "https://github.com/acme/myapp/commit/abc123def456"
  }.freeze

  # WebhookPayload

  def test_webhook_parse_returns_webhook_payload
    assert_instance_of Porthole::GitHub::WebhookPayload, Porthole::GitHub.parse(WEBHOOK_PAYLOAD)
  end

  def test_webhook_extracts_repo
    assert_equal "acme/myapp", Porthole::GitHub.parse(WEBHOOK_PAYLOAD).repo
  end

  def test_webhook_extracts_commit_message
    assert_equal "Add dark mode", Porthole::GitHub.parse(WEBHOOK_PAYLOAD).commit_message
  end

  def test_webhook_extracts_sha
    assert_equal "abc123", Porthole::GitHub.parse(WEBHOOK_PAYLOAD).sha
  end

  def test_webhook_extracts_diff_url
    assert_equal "https://github.com/acme/myapp/commit/abc123",
                 Porthole::GitHub.parse(WEBHOOK_PAYLOAD).diff_url
  end

  def test_webhook_body_is_nil
    assert_nil Porthole::GitHub.parse(WEBHOOK_PAYLOAD).body
  end

  # GhPR

  def test_pr_parse_returns_gh_pr
    assert_instance_of Porthole::GitHub::GhPR, Porthole::GitHub.parse(GH_PR_PAYLOAD, format: :pr)
  end

  def test_pr_extracts_repo
    assert_equal "acme/myapp", Porthole::GitHub.parse(GH_PR_PAYLOAD, format: :pr).repo
  end

  def test_pr_extracts_commit_message
    assert_equal "Add dark mode", Porthole::GitHub.parse(GH_PR_PAYLOAD, format: :pr).commit_message
  end

  def test_pr_extracts_sha_as_number_string
    assert_equal "42", Porthole::GitHub.parse(GH_PR_PAYLOAD, format: :pr).sha
  end

  def test_pr_extracts_diff_url
    assert_equal "https://github.com/acme/myapp/pull/42",
                 Porthole::GitHub.parse(GH_PR_PAYLOAD, format: :pr).diff_url
  end

  def test_pr_extracts_body
    assert_equal "Implements dark mode support.",
                 Porthole::GitHub.parse(GH_PR_PAYLOAD, format: :pr).body
  end

  # GhCommit

  def test_commit_parse_returns_gh_commit
    assert_instance_of Porthole::GitHub::GhCommit, Porthole::GitHub.parse(GH_COMMIT_PAYLOAD, format: :commit)
  end

  def test_commit_extracts_repo
    assert_equal "acme/myapp", Porthole::GitHub.parse(GH_COMMIT_PAYLOAD, format: :commit).repo
  end

  def test_commit_extracts_commit_message
    assert_equal "Add dark mode", Porthole::GitHub.parse(GH_COMMIT_PAYLOAD, format: :commit).commit_message
  end

  def test_commit_extracts_sha
    assert_equal "abc123def456", Porthole::GitHub.parse(GH_COMMIT_PAYLOAD, format: :commit).sha
  end

  def test_commit_extracts_diff_url
    assert_equal "https://github.com/acme/myapp/commit/abc123def456",
                 Porthole::GitHub.parse(GH_COMMIT_PAYLOAD, format: :commit).diff_url
  end

  def test_commit_body_is_nil
    assert_nil Porthole::GitHub.parse(GH_COMMIT_PAYLOAD, format: :commit).body
  end

  # Unknown format

  def test_unknown_format_raises
    assert_raises(ArgumentError) { Porthole::GitHub.parse({}, format: :unknown) }
  end
end
