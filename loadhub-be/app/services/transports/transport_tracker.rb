# frozen_string_literal: true

module Transports
  class TransportTracker
    attr_reader :pause_iterations

    def initialize
      @nearby = false
      @pause_iterations = 0
    end

    def nearby?
      @nearby
    end

    def clear_nearby!
      @nearby = false
    end

    def mark_nearby!
      @nearby = true
    end

    def inc_pause!
      @pause_iterations += 1
    end

    def reset_pause!
      @pause_iterations = 0
    end
  end
end
