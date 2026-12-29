# frozen_string_literal: true

# Small helpers for classifying WhatsApp webhook payloads.
#
# The helpers accept the raw JSON string received from a webhook
# endpoint and return a simple symbol describing the event kind.
module WhatsAppWebhook
  # Classify a raw webhook payload.
  #
  # @param payload [String] raw JSON body
  # @return [Symbol] :status_update, :text_message, :media_message or :unknown
  def self.classify(payload)
    text = payload.to_s
    return :status_update if text.include?('"statuses"')
    return :text_message if text.include?('"type":"text"') || text.include?('"type": "text"')
    if text.include?('"type":"image"') || text.include?('"type": "image"') ||
       text.include?('"type":"document"') || text.include?('"type": "document"')
      return :media_message
    end

    :unknown
  end

  # Whether the payload looks like a delivery status update.
  #
  # @param payload [String] raw JSON body
  # @return [Boolean]
  def self.status?(payload)
    classify(payload) == :status_update
  end
end
