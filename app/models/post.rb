class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  validates :title, presence: true, length: { maximum: 100 }
  validates :body, presence: true, length: { maximum: 5000 }
  has_rich_text :body

  extend FriendlyId
  friendly_id :title, use: [ :slugged, :history ]

  def should_generate_new_friendly_id?
    slug.blank? || will_save_change_to_title?
  end
end
