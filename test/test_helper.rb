require "minitest/autorun"
require "webmock/minitest"
require "tmpdir"
require_relative "../lib/porthole"

module CredentialsHelper
  DUMMY_CREDENTIALS = {
    "ANTHROPIC_API_KEY"     => "test-anthropic-key",
    "TWITTER_API_KEY"       => "ak",
    "TWITTER_API_SECRET"    => "as",
    "TWITTER_ACCESS_TOKEN"  => "at",
    "TWITTER_ACCESS_SECRET" => "as2"
  }.freeze

  def setup
    @credentials_tmpdir = Dir.mktmpdir
    @original_xdg = ENV["XDG_CONFIG_HOME"]
    ENV["XDG_CONFIG_HOME"] = @credentials_tmpdir
    Porthole::Credentials.reset!
    Porthole::Credentials.save(DUMMY_CREDENTIALS)
    super
  end

  def teardown
    super
    ENV["XDG_CONFIG_HOME"] = @original_xdg
    ENV.delete("XDG_CONFIG_HOME") unless @original_xdg
    Porthole::Credentials.reset!
    FileUtils.rm_rf(@credentials_tmpdir)
  end
end
