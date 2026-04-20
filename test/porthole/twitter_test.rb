require "test_helper"

class TwitterTest < Minitest::Test
  DUMMY_ENV = {
    "TWITTER_BEARER_TOKEN" => "bt",
    "TWITTER_API_KEY"      => "ak",
    "TWITTER_API_SECRET"   => "as",
    "TWITTER_ACCESS_TOKEN" => "at",
    "TWITTER_ACCESS_SECRET"=> "as2"
  }.freeze

  def setup
    DUMMY_ENV.each { |k, v| ENV[k] = v }
    @twitter = Porthole::Twitter.new
  end

  def teardown
    DUMMY_ENV.each_key { |k| ENV.delete(k) }
  end

  def test_post_raises_not_implemented
    assert_raises(NotImplementedError) { @twitter.post("hello") }
  end

  def test_raises_key_error_without_env_vars
    DUMMY_ENV.each_key { |k| ENV.delete(k) }
    assert_raises(KeyError) { Porthole::Twitter.new }
  end
end
