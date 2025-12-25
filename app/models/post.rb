class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy

  STATUS = { draft: 0, published: 1 }.freeze

  scope :published, -> { where(status: STATUS[:published]) }
  scope :drafts,    -> { where(status: STATUS[:draft]) }
  scope :recent,    -> { order(created_at: :desc) }
  scope :by_author, ->(user_id) { where(user_id: user_id) if user_id.present? }
  scope :search, ->(q) {
    return all if q.blank?
    term = "%#{q.downcase}%"
    where("LOWER(title) LIKE ? OR LOWER(body) LIKE ?", term, term)
  }

  def status_name
    STATUS.key(status)&.to_s&.capitalize || "Unknown"
  end
end
