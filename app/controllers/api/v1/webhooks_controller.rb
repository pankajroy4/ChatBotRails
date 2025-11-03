# =================== app/controllers/api/v1/webhooks_controller.rb ======================
module Api
  module V1
    class WebhooksController < ApplicationController
      skip_before_action :verify_authenticity_token
      before_action :verify_signature, only: [ :receive ]

      def verify
        if Whatsapp::WebhookVerificationService.call(params)
          render plain: params["hub.challenge"], status: :ok
        else
          head :forbidden
        end
      end

      def receive
        ProcessWebhookJob.perform_later(request.raw_post)
        head :ok
      end

      private

      def verify_signature
        head :forbidden unless Whatsapp::SignatureVerifierService.call(
          request.raw_post,
          request.headers["X-Hub-Signature-256"]
        )
      end

      def verify_signature
        phone_number_id = extract_phone_number_id(request.raw_post)

        valid = Whatsapp::SignatureVerifierService.call(
          request.raw_post,
          request.headers["X-Hub-Signature-256"],
          phone_number_id: phone_number_id,
        )

        head :forbidden unless valid
      end

      def extract_phone_number_id(raw_payload)
        json = JSON.parse(raw_payload) rescue {}
        json.dig("entry", 0, "changes", 0, "value", "metadata", "phone_number_id")
      end
    end
  end
end
