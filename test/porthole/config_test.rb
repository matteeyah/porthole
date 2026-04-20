require "test_helper"
require "tempfile"
require "yaml"

class ConfigTest < Minitest::Test
  def test_defaults_when_no_file
    config = Porthole::Config.new("/nonexistent/porthole.yml")
    assert_equal false, config["auto_post"]
    assert_equal "casual", config["tone"]
  end

  def test_loads_yaml_file
    file = Tempfile.new(["porthole", ".yml"])
    file.write(YAML.dump("auto_post" => true, "tone" => "professional"))
    file.close

    config = Porthole::Config.new(file.path)
    assert_equal true,           config["auto_post"]
    assert_equal "professional", config["tone"]
  ensure
    file.unlink
  end

  def test_yaml_values_override_defaults
    file = Tempfile.new(["porthole", ".yml"])
    file.write(YAML.dump("tone" => "excited"))
    file.close

    config = Porthole::Config.new(file.path)
    assert_equal false,    config["auto_post"]
    assert_equal "excited", config["tone"]
  ensure
    file.unlink
  end

  def test_accessor_coerces_symbol_key
    config = Porthole::Config.new("/nonexistent/porthole.yml")
    assert_equal false, config[:auto_post]
  end

  def test_accessor_returns_nil_for_unknown_key
    config = Porthole::Config.new("/nonexistent/porthole.yml")
    assert_nil config["unknown"]
  end
end
