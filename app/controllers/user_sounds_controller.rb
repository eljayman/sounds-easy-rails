class UserSoundsController < ApplicationController
  before_action :authenticate_user!

  def create
    sound = Sound.find(params[:sound_id])
    current_user.sounds << sound unless current_user.sounds.include?(sound)
    redirect_back fallback_location: sounds_path
  end

  def destroy
    sound = Sound.find(params[:sound_id])
    current_user.sounds.delete(sound)
    redirect_back fallback_location: soundboard_path
  end
end
