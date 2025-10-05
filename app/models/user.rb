class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  validates :username, presence: true, uniqueness: { case_sensitive: false },
  length: { minimum: 3, maximum: 20 },
  format: { with: /\A[a-zA-Z0-9_]+\z/,
  message: "only allows letters, numbers, and underscores" }

  before_validation :downcase_username

  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_one_attached :avatar

  enum :role, { user: 0, admin: 1 }, default: :user

  extend FriendlyId
  friendly_id :username, use: [ :slugged, :history ]

  def should_generate_new_friendly_id?
    slug.blank? || will_save_change_to_username?
  end

  private

  def downcase_username
    self.username = username.downcase if username.present?
  end
end
