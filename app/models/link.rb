class Link < ApplicationRecord
  validates :original_url, presence: true, format: URI::regexp(%w[http https])
  validates :short_code, uniqueness: true

  before_create :generate_short_code

  private

  def generate_short_code
    # gera um código curto aleatório de 6 caracteres
    begin
      self.short_code = SecureRandom.alphanumeric(6)
    end while Link.exists?(short_code: self.short_code)
  end
end
