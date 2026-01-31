class UrlAnalytic < ApplicationRecord
  belongs_to :short_url

  after_create_commit :geocode_analytic_async

  private

  def geocode_analytic_async
    GeolocateJob.perform_later(self.id)
  end
end
