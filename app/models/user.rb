class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :user_sounds, dependent: :destroy
  has_many :sounds, through: :user_sounds

  validates :username, presence: true, uniqueness: true, length: { minimum: 3 }
end
