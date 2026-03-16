# frozen_string_literal: true

require_relative 'lib/legion/extensions/resilience/version'

Gem::Specification.new do |spec|
  spec.name          = 'lex-resilience'
  spec.version       = Legion::Extensions::Resilience::VERSION
  spec.authors       = ['Matthew Iverson']
  spec.email         = ['matt@legionIO.com']
  spec.summary       = 'Anti-fragility and adversity recovery for LegionIO cognitive agents'
  spec.description   = 'Models resilience as the capacity to recover from setbacks and grow stronger from adversity'
  spec.homepage      = 'https://github.com/LegionIO/lex-resilience'
  spec.license       = 'MIT'
  spec.required_ruby_version = '>= 3.4'

  spec.files = Dir['lib/**/*']
  spec.require_paths = ['lib']

  spec.metadata['rubygems_mfa_required'] = 'true'
  spec.add_development_dependency 'legion-gaia'
end
