class SoundsController < ApplicationController
  def index
    @sounds = Sound.all.order(:name)
    @user_sound_ids = current_user ? current_user.sound_ids.to_set : Set.new
  end
end
