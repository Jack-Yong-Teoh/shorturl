# frozen_string_literal: true

class GeolocateJob < ApplicationJob
  queue_as :default

  def perform(url_analytic_id)
    url_analytic = UrlAnalytic.find_by(id: url_analytic_id)
    return unless url_analytic

    results = Geocoder.search(url_analytic.ip_address)

    if (result = results.first)
      url_analytic.update(
        country: result.country,
        city: result.city
      )
    end
  end
end
