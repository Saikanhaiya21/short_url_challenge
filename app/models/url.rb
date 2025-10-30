class Url < ApplicationRecord
  validates :original_url, presence: true, format: URI::DEFAULT_PARSER.make_regexp(%w[http https])
  validates :short_code, presence: true, uniqueness: true, length: { in: 6..10 }

  before_validation :generate_short_code, on: :create

  def generate_short_code
    self.short_code = loop do
      code = SecureRandom.alphanumeric(6)
      break code Url.exists?(short_code: code)
    end
  end
end
