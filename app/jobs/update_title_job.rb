# frozen_string_literal: true

class UpdateTitleJob < ApplicationJob
  queue_as :default

  def perform(short_url_id)
    short_url = ShortUrl.find_by(id: short_url_id)
    return unless short_url

    begin
      response = HTTParty.get(short_url.original_url, timeout: 5)
      doc = Nokogiri::HTML(response.body)
      title = doc.title&.strip.presence || 'No Title Found'

      short_url.update(title: title)
    rescue StandardError => e
      Rails.logger.error "Failed to fetch title for ShortURL ##{short_url_id}: #{e.message}"
    end
  end
end
