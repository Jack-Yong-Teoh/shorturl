class ShortUrl < ApplicationRecord
has_many :url_analytics, dependent: :destroy

validates :original_url, presence: true, format: URI.regexp(%w[http https])
validates :short_code, presence: true, uniqueness: true, length: { maximum: 15 }

before_validation :generate_short_code, on: :create
after_create_commit :fetch_title_async

private

def generate_short_code
  return if short_code.present?

  loop do
    self.short_code = SecureRandom.alphanumeric(10)
    break unless ShortUrl.exists?(short_code: short_code)
  end
end

def fetch_title_async
  UpdateTitleJob.perform_later(self.id)
end
end
