# app/services/whatsapp/api_client.rb
# frozen_string_literal: true

require "httparty"

module Whatsapp
  class ApiClient
    include HTTParty
    base_uri "https://graph.facebook.com/v23.0"

    def initialize(tenant)
      @tenant = tenant
      @access_token = tenant.access_token
      @phone_number_id = tenant.phone_number_id
      @logger = defined?(WHATSAPP_LOGGER) ? WHATSAPP_LOGGER : Rails.logger
    end

    def post_message(payload, max_attempts: 3)
      url = "/#{@phone_number_id}/messages"
      headers = {
        "Authorization" => "Bearer #{@access_token}",
        "Content-Type" => "application/json"
      }

      attempts = 0
      begin
        attempts += 1
        resp = self.class.post(url, body: payload.to_json, headers: headers)
        log_response(resp)
        resp
      rescue StandardError => e
        @logger.error("[Whatsapp::ApiClient] Exception: #{e.class} #{e.message}")
        retry if attempts < max_attempts
        raise
      end
    end

    private

    def log_response(resp)
      if resp.respond_to?(:success?) && resp.success?
        @logger.info("[WhatsApp #{@tenant.try(:name)}] Success: #{resp.body}")
      else
        @logger.error("[WhatsApp #{@tenant.try(:name)}] Error: #{resp.try(:code)} - #{resp.try(:body)}")
      end
    end
  end
end
