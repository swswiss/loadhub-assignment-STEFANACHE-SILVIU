# frozen_string_literal: true

class Transports::AutoGenerateStatuses < Service::Base
  parameters :transport_id

  include Transports::StatusOptions

  def init
    @transport = Transport.find(transport_id)
    @transport_tracker = Transports::TransportTracker.new
  end

  def call
    return if transport.draft?

    locations = transport.location_data.order(:timestamp)
    return if locations.size < 2

    # if we have [A, B, C, D] -> [A, B], [B, C], [C, D]
    #
    locations.each_cons(2) do |prev, curr|
      track_progress(prev, curr)
    end
  end

  private

  attr_reader :transport, :transport_tracker

  # MAIN
  #
  def track_progress(prev, curr)
    mark_finalized_if_arrived(curr)
    return if transport.finalised?

    #maybe refactor
    case
    when transport.ready?
      process_ready(curr)
    
    when transport.moving?
      process_moving(prev, curr)

    when transport.paused?
      process_paused(prev, curr)
    end
  end

  # READY -> MOVING
  #
  def process_ready(location)
    if close_to_start?(location)
      transport_tracker.mark_nearby!
    elsif transport_tracker.nearby?
      create_status!(:moving)
      transport_tracker.clear_nearby!
    end
  end

  # MOVING -> PAUSED
  #
  def process_moving(prev, curr)
    speed = speed_kmh(prev, curr)

    if speed <= PAUSE_SPEED_KMH
      transport_tracker.inc_pause!
      create_status!(:paused) if transport_tracker.pause_iterations >= PAUSE_ITERATIONS
    else
      transport_tracker.reset_pause!
    end
  end

  # PAUSED → MOVING
  #
  def process_paused(prev, curr)
    speed = speed_kmh(prev, curr)

    if speed > RESUME_SPEED_KMH
      transport_tracker.reset_pause!
      create_status!(:moving)
    end
  end

  # FINAL
  #
  def mark_finalized_if_arrived(location)
    return unless transport.moving? || transport.paused? || transport.ready?
    return unless close_to_destination?(location) # here

    create_status!(:finalised)
  end

  # Helpers
  #
  def create_status!(status)
    transport.transport_statuses.create!(status: status, happened_at: Time.zone.now)
  end
  def close_to_start?(location)
    distance_between(location, transport.start_address) <= NEAR_DISTANCE_METERS
  end

  def close_to_destination?(location)
    distance_between(location, transport.final_address) <= NEAR_DISTANCE_METERS
  end

  def distance_between(location, address)
    factory = RGeo::Geographic.spherical_factory
    long_address = address.latitude
    lat_address = address.longitude

    long_location = location.longitude
    lat_location = location.latitude
    ####
    x1 = factory.point(long_location, lat_location)
    x2 = factory.point(long_address, lat_address)

    x1.distance(x2)
  end

  def speed_kmh(prev, curr)
    distance_km = distance_between(prev, curr) / 1000
    time_h = (curr.timestamp - prev.timestamp) / 3600

    return 0 if time_h == 0

    distance_km / time_h
  end
end
