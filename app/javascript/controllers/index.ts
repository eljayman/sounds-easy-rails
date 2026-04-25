import { Application } from "@hotwired/stimulus"
import SoundController from "./sound_controller"

const application = Application.start()
application.register("sound", SoundController)

export { application }
