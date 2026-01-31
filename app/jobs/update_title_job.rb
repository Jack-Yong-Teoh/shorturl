require "open-uri"

class UpdateTitleJob < ApplicationJob
  queue_as :default

  def perform(short_url_id)
    short_url = ShortUrl.find_by(id: short_url_id)
    return unless short_url

    begin
      html = URI.open(short_url.original_url, read_timeout: 5).read
      title = Nokogiri::HTML(html).title&.strip || "No Title Found"
      short_url.update(title: title)

    rescue => e
      Rails.logger.error "Failed to fetch title for ShortURL ##{short_url_id}: #{e.message}"
    end
  end
end
