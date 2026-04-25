class SoundboardController < ApplicationController
  before_action :authenticate_user!

  def show
    @sounds = current_user.sounds.order(:name)
  end
end
