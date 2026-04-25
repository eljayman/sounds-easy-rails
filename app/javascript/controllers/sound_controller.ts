import { Controller } from "@hotwired/stimulus"

export default class SoundController extends Controller {
  static targets = ["button", "icon"]
  static values = { url: String }

  declare urlValue: string
  declare buttonTarget: HTMLButtonElement
  declare iconTarget: HTMLElement

  private audio: HTMLAudioElement | null = null
  private playing: boolean = false

  connect(): void {
    this.element.addEventListener("sound:stop", () => this.stop())
  }

  disconnect(): void {
    this.stop()
  }

  toggle(): void {
    if (this.playing) {
      this.stop()
    } else {
      this.play()
    }
  }

  private play(): void {
    document.querySelectorAll("[data-controller~='sound']").forEach((el) => {
      if (el !== this.element) {
        el.dispatchEvent(new CustomEvent("sound:stop"))
      }
    })

    this.audio = new Audio(this.urlValue)
    this.audio.play()
    this.playing = true
    this.iconTarget.innerHTML = "&#9646;&#9646;"
    this.buttonTarget.classList.replace("bg-purple-600", "bg-green-600")
    this.buttonTarget.classList.replace("hover:bg-purple-500", "hover:bg-green-500")
    this.audio.addEventListener("ended", () => this.onEnded())
  }

  private stop(): void {
    if (this.audio) {
      this.audio.pause()
      this.audio.currentTime = 0
    }
    this.onEnded()
  }

  private onEnded(): void {
    this.playing = false
    this.iconTarget.innerHTML = "&#9654;"
    this.buttonTarget.classList.replace("bg-green-600", "bg-purple-600")
    this.buttonTarget.classList.replace("hover:bg-green-500", "hover:bg-purple-500")
  }
}
