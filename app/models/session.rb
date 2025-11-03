class Session < ApplicationRecord
  include AASM
  belongs_to :tenant

  validates :phone, presence: true

  IDLE_STATES = %i[idle menu].freeze
  LEAVE_STATES = %i[leave_request].freeze
  # Later , if we will have multiple steps for leaves also, then we can add here.

  CANCEL_ORDER_STATES = %i[
    cancel_order_request cancel_order_date_selected cancel_order_shift_selected
    cancel_order_product_selected cancel_order_confirmed cancel_order_quited
  ].freeze

  ORDER_BOOKING_STATES = %i[
    order_booking_request order_booking_product_selected order_booking_quantity_selected
    order_booking_date_selected order_booking_shift_selected order_booking_confirmed order_booking_cancelled
  ].freeze

  ORDER_CHANGE_STATES = %i[
    order_change_request order_change_date_selected order_change_shift_selected
    order_change_product_selected order_change_quantity_selected order_change_confirmed order_change_cancelled
  ].freeze

  ALL_STATES = (IDLE_STATES + LEAVE_STATES + CANCEL_ORDER_STATES + ORDER_BOOKING_STATES + ORDER_CHANGE_STATES).freeze

  FLOWS = {
    order_change: ORDER_CHANGE_STATES,
    order_booking: ORDER_BOOKING_STATES,
    cancel_order: CANCEL_ORDER_STATES
    # leave: LEAVE_STATES # if we will have multiple steps for leaves also, then we can add here.
  }.freeze

  SINGLE_EVENTS = {
    show_menu: { from: ALL_STATES, to: :menu },
    reset: { from: ALL_STATES, to: :idle }
  }.freeze

  # ====== State Machine ======
  aasm column: :state do
    ALL_STATES.each { |s| state s, initial: (s == :idle) }

    FLOWS.each do |_, states|
      states.each_cons(2) do |from, to|
        event to do
          transitions from: from, to: to
        end
      end
    end

    # Multi-flow entry points (allow entering request state from common places)
    event :order_change_request do
      transitions from: %i[idle menu leave_request cancel_order_request order_booking_request], to: :order_change_request
    end

    event :order_booking_request do
      transitions from: %i[idle menu leave_request cancel_order_request order_change_request], to: :order_booking_request
    end

    event :cancel_order_request do
      transitions from: %i[menu idle leave_request order_change_request order_booking_request], to: :cancel_order_request
    end

    event :leave_request do
      transitions from: %i[menu idle order_booking_request cancel_order_request order_change_request], to: :leave_request
    end

    # Single-step or global events
    SINGLE_EVENTS.each do |event_name, config|
      event event_name do
        transitions from: config[:from], to: config[:to]
      end
    end
  end
end
