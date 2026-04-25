class UserSound < ApplicationRecord
  belongs_to :user
  belongs_to :sound

  validates :user_id, uniqueness: { scope: :sound_id }
end
