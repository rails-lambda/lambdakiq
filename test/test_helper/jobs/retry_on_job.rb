module TestHelper
  module Jobs
    class RetryOnJob < ApplicationJob
      retry_on StandardError, wait: 3.seconds, attempts: 3
      def perform(object)
        TestHelper::PerformBuffer.add "RetryOnJob with: #{object.inspect}"
        raise('HELL')
      end
    end
  end
end
