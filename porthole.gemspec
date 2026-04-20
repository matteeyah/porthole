require_relative "lib/porthole/version"

Gem::Specification.new do |spec|
  spec.name    = "porthole"
  spec.version = Porthole::VERSION
  spec.authors = ["Matija Čupić"]
  spec.email   = ["mail@matteeyah.com"]

  spec.summary     = "Automatically market your project as you build it."
  spec.description = "Porthole watches your GitHub activity and posts build-in-public " \
                     "tweets on your behalf using Claude."
  spec.license     = "MIT"

  spec.required_ruby_version = ">= 3.1"

  spec.files         = Dir["lib/**/*.rb", "exe/*", "porthole.gemspec"]
  spec.bindir        = 'exe'
  spec.executables   = ["porthole"]
  spec.require_paths = ["lib"]

  spec.add_dependency "anthropic", "~> 1.35"
  spec.add_dependency "x", "~> 0.14"

  spec.add_development_dependency "minitest", "~> 5.0"
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "webmock", "~> 3.0"
end
