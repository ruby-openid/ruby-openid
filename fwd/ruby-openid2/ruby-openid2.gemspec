# frozen_string_literal: true

# Thin wrapper gem: ruby-openid2 forwards to the canonical ruby-openid gem.
# Built from fwd/ruby-openid2/ in the ruby-openid repository.

Gem::Specification.new do |spec|
  spec.name = "ruby-openid2"
  spec.version = "3.2.0"
  spec.authors = ["Peter H. Boling"]
  spec.email = ["floss@galtzo.com"]

  spec.summary = "🪪 Wrapper for ruby-openid. Use ruby-openid directly."
  spec.description = "ruby-openid2 was a fork of ruby-openid. The fork has been merged back, " \
    "and ruby-openid is canonical again. This gem only depends on ruby-openid and " \
    "keeps `require \"ruby-openid2\"` working."
  spec.homepage = "https://github.com/ruby-openid/ruby-openid"
  spec.licenses = ["Ruby", "Apache Software License 2.0"]
  spec.required_ruby_version = ">= 2.7.0"

  # Signing is optional; see the root gemspec for details.
  unless ENV.include?("SKIP_GEM_SIGNING")
    user_cert = File.join(__dir__, "..", "..", "certs", "#{ENV.fetch("GEM_CERT_USER", ENV["USER"])}.pem")
    if File.exist?(user_cert)
      spec.cert_chain = [user_cert]
      if $PROGRAM_NAME.end_with?("gem") && ARGV[0] == "build"
        spec.signing_key = File.join(Gem.user_home, ".ssh", "gem-private_key.pem")
      end
    end
  end

  tree = "#{spec.homepage}/tree/ruby-openid2/v#{spec.version}/fwd/ruby-openid2"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = tree
  spec.metadata["changelog_uri"] = "#{tree}/CHANGELOG.md"
  spec.metadata["bug_tracker_uri"] = "#{spec.homepage}/issues"
  spec.metadata["canonical_gem"] = "ruby-openid"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.files = %w[
    lib/ruby-openid2.rb
    README.md
    CHANGELOG.md
    Ruby.md
    Apache\ Software\ License\ 2.0.md
  ]
  spec.require_paths = ["lib"]

  spec.add_dependency("ruby-openid", "~> 3.2")

  unless ENV.include?("RUBY_OPENID2_NO_POST_INSTALL_MESSAGE")
    spec.post_install_message = <<~MSG
      ruby-openid2 is now only a wrapper around ruby-openid, which is canonical again.
      Switch with: bundle remove ruby-openid2 && bundle add ruby-openid
      No code changes are needed.
    MSG
  end
end
