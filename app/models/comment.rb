class Comment < ApplicationRecord
  belongs_to :post, counter_cache: true
  belongs_to :user, optional: true

  validates :content, presence: true
end
