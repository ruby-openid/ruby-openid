# frozen_string_literal: true

# Run from the repo root: ruby -Ilib -Ifwd/ruby-openid2/lib fwd/ruby-openid2/test/smoke_test.rb
require "minitest/autorun"

class RubyOpenid2SmokeTest < Minitest::Test
  def test_require_loads_canonical_gem
    require "ruby-openid2"

    assert defined?(OpenID::Consumer)
    assert_equal "3.2.0", OpenID::VERSION
  end

  def test_gemspec_depends_on_canonical_gem
    spec = Gem::Specification.load(File.expand_path("../ruby-openid2.gemspec", __dir__))
    dep = spec.runtime_dependencies.find { |d| d.name == "ruby-openid" }

    assert dep
    assert dep.requirement.satisfied_by?(Gem::Version.new(OpenID::VERSION))
    assert_equal ["ruby-openid"], spec.runtime_dependencies.map(&:name)
  end

  def test_ships_no_paths_owned_by_canonical_gem
    spec = Gem::Specification.load(File.expand_path("../ruby-openid2.gemspec", __dir__))
    root = File.expand_path("../../..", __dir__)

    overlap = spec.files.grep(%r{\Alib/}).select { |path| File.exist?(File.join(root, path)) }

    assert_empty overlap
  end
end
