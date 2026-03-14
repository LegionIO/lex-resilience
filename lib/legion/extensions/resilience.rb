# frozen_string_literal: true

require 'legion/extensions/resilience/version'
require 'legion/extensions/resilience/helpers/constants'
require 'legion/extensions/resilience/helpers/adversity_tracker'
require 'legion/extensions/resilience/helpers/resilience_model'
require 'legion/extensions/resilience/runners/resilience'
require 'legion/extensions/resilience/client'

module Legion
  module Extensions
    module Resilience
      extend Legion::Extensions::Core if Legion::Extensions.const_defined?(:Core)
    end
  end
end
