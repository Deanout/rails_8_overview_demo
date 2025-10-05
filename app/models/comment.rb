class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :user

  validates :body, presence: true

  broadcasts_to ->(c) { [ c.post, :comments ] }, inserts_by: :prepend
end
