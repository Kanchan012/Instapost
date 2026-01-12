class User < ApplicationRecord
  has_secure_password
  validates :email, presence: true, uniqueness: true

  has_one_attached :photo
  has_many :posts
  has_many :comments

  acts_as_voter

  private

  def photo_format
    return unless photo.attached?

    unless photo.content_type.in?(%w[image/png image/jpg image/jpeg])
      errors.add(:photo, "must be PNG, JPG, or JPEG")
    end

    if photo.byte_size > 5.megabytes
      errors.add(:photo, "should be less than 5MB")
    end
  end
end
