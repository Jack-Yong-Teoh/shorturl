# frozen_string_literal: true

class ShortUrl < ApplicationRecord
  attribute :click_count, :integer, default: 0
  has_many :url_analytics, dependent: :destroy

  validates :original_url,
            presence: { message: "This field can't be blank" },
            format: {
              with: URI::DEFAULT_PARSER.make_regexp(%w[http https]),
              message: 'must be a valid URL starting with http:// or https://'
            }

  validates :short_code,
            uniqueness: { case_sensitive: false, message: 'has already been taken' },
            length: { in: 3..15, message: 'must be between 3 and 15 chars' },
            format: {
              with: /\A[a-zA-Z0-9\-_]+\z/,
              message: 'can only contain letters, numbers, dashes(-), and underscores(_)'
            },
            allow_blank: true

  before_validation :generate_short_code, on: :create

  after_create_commit :fetch_title_async

  private

  def generate_short_code
    return if short_code.present? || original_url.blank?

    loop do
      self.short_code = SecureRandom.alphanumeric(8)
      break unless ShortUrl.exists?(short_code: short_code)
    end
  end

  def fetch_title_async
    UpdateTitleJob.perform_later(id)
  end
end
