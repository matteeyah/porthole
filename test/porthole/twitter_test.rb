# frozen_string_literal: true

require "test_helper"

class TwitterTest < Minitest::Test
  include CredentialsHelper

  def setup
    super
    @twitter = Porthole::Twitter.new
  end

  def test_raises_key_error_without_credentials
    Porthole::Credentials.clear
    assert_raises(KeyError) { Porthole::Twitter.new }
  end
end
