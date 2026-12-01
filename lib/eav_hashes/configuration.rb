module ActiveRecord
  module EavHashes

    class Configuration
      attr_accessor :permitted_classes

      def initialize
        @permitted_classes = []
      end
    end

    def self.configuration
      @configuration ||=  Configuration.new
    end
    
    def self.configure
      yield(configuration) if block_given?
    end
  end
end
