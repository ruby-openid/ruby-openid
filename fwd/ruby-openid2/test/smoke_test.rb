# frozen_string_literal: true

# Run from the repo root: ruby -Ilib -Ifwd/ruby-openid2/lib fwd/ruby-openid2/test/smoke_test.rb
require "minitest/autorun"
require "ruby-openid2"

class RubyOpenid2SmokeTest < Minitest::Test
  ROOT = File.expand_path("../../..", __dir__)

  def fwd_spec
    Gem::Specification.load(File.expand_path("../ruby-openid2.gemspec", __dir__))
  end

  def canonical_spec
    Dir.chdir(ROOT) { Gem::Specification.load(File.join(ROOT, "ruby-openid.gemspec")) }
  end

  def test_require_loads_canonical_entrypoint
    assert($LOADED_FEATURES.any? { |path| path.end_with?("/ruby-openid.rb") })
  end

  def test_gemspec_depends_on_canonical_gem
    dep = fwd_spec.runtime_dependencies.find { |d| d.name == "ruby-openid" }

    assert dep
    assert dep.requirement.satisfied_by?(canonical_spec.version)
    assert_equal ["ruby-openid"], fwd_spec.runtime_dependencies.map(&:name)
  end

  def test_ships_no_paths_owned_by_canonical_gem
    overlap = fwd_spec.files.grep(%r{\Alib/}).select { |path| File.exist?(File.join(ROOT, path)) }

    assert_empty overlap
  end
end
