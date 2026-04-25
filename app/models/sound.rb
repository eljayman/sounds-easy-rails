class Sound < ApplicationRecord
  has_many :user_sounds, dependent: :destroy
  has_many :users, through: :user_sounds

  validates :name, presence: true
  validates :url, presence: true
end
