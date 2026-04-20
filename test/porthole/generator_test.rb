require "test_helper"

class GeneratorTest < Minitest::Test
  def setup
    @config    = Porthole::Config.new("/nonexistent/porthole.yml")
    @generator = Porthole::Generator.new(@config)
  end

  def test_generate_raises_not_implemented
    event = Porthole::GitHub.parse({}, format: :webhook)
    assert_raises(NotImplementedError) { @generator.generate(event) }
  end
end
