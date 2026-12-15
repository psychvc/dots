# -*- encoding: utf-8 -*-
# stub: multimarkdown 4.5.0.2 ruby lib
# stub: ext/extconf.rb

Gem::Specification.new do |s|
  s.name = "multimarkdown".freeze
  s.version = "4.5.0.2".freeze

  s.required_rubygems_version = Gem::Requirement.new(">= 0".freeze) if s.respond_to? :required_rubygems_version=
  s.require_paths = ["lib".freeze]
  s.authors = ["Till Schulte-Coerne".freeze]
  s.date = "2014-03-02"
  s.description = "A MultiMarkdown 4 binding for Ruby".freeze
  s.email = ["till.schulte-coerne@innoq.com".freeze]
  s.executables = ["ruby_multi_markdown".freeze]
  s.extensions = ["ext/extconf.rb".freeze]
  s.extra_rdoc_files = ["README.md".freeze, "LICENSE".freeze]
  s.files = ["LICENSE".freeze, "README.md".freeze, "bin/ruby_multi_markdown".freeze, "ext/extconf.rb".freeze]
  s.homepage = "http://github.com/tillsc/multi_markdown".freeze
  s.post_install_message = "'!    The ''multimarkdown'' gem has been deprecated and has been replaced by ''rmultimarkdown''.\n!    See: https://rubygems.org/gems/rmultimarkdown\n!    And: https://github.com/tillsc/multi_markdown".freeze
  s.rubygems_version = "1.8.23".freeze
  s.summary = "A MultiMarkdown 4 binding for Ruby".freeze

  s.installed_by_version = "4.2.0.dev".freeze

  s.specification_version = 3

  s.add_runtime_dependency("bundler".freeze, [">= 0".freeze])
end
