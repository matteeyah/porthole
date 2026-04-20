# frozen_string_literal: true

require "test_helper"
require "tmpdir"

class CredentialsTest < Minitest::Test
  def setup
    @tmpdir = Dir.mktmpdir
    # Redirect credentials to temp dir for isolation
    @original_xdg = ENV["XDG_CONFIG_HOME"]
    ENV["XDG_CONFIG_HOME"] = @tmpdir
    Porthole::Credentials.reset!
  end

  def teardown
    if @original_xdg
      ENV["XDG_CONFIG_HOME"] = @original_xdg
    else
      ENV.delete("XDG_CONFIG_HOME")
    end
    Porthole::Credentials.reset!
    FileUtils.rm_rf(@tmpdir)
  end

  def test_get_prefers_env_over_file
    Porthole::Credentials.save("ANTHROPIC_API_KEY" => "from-file")
    ENV["ANTHROPIC_API_KEY"] = "from-env"
    assert_equal "from-env", Porthole::Credentials.get("ANTHROPIC_API_KEY")
  ensure
    ENV.delete("ANTHROPIC_API_KEY")
  end

  def test_get_falls_back_to_file
    Porthole::Credentials.save("ANTHROPIC_API_KEY" => "stored-key")
    assert_equal "stored-key", Porthole::Credentials.get("ANTHROPIC_API_KEY")
  end

  def test_get_raises_key_error_when_missing
    assert_raises(KeyError) { Porthole::Credentials.get("ANTHROPIC_API_KEY") }
  end

  def test_save_sets_restrictive_permissions
    Porthole::Credentials.save("ANTHROPIC_API_KEY" => "k")
    assert_equal 0o600, File.stat(Porthole::Credentials.path).mode & 0o777
  end

  def test_clear_removes_file
    Porthole::Credentials.save("ANTHROPIC_API_KEY" => "k")
    Porthole::Credentials.clear
    refute File.exist?(Porthole::Credentials.path)
  end

  def test_status_shows_env_source
    ENV["ANTHROPIC_API_KEY"] = "k"
    assert_equal :env, Porthole::Credentials.status["ANTHROPIC_API_KEY"]
  ensure
    ENV.delete("ANTHROPIC_API_KEY")
  end

  def test_status_shows_file_source
    Porthole::Credentials.save("ANTHROPIC_API_KEY" => "k")
    assert_equal :file, Porthole::Credentials.status["ANTHROPIC_API_KEY"]
  end

  def test_status_shows_nil_when_missing
    assert_nil Porthole::Credentials.status["ANTHROPIC_API_KEY"]
  end
end
