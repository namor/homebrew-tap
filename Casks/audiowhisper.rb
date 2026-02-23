cask "audiowhisper" do
  version "2.1.0"
  sha256 :no_check

  url "https://github.com/namor/AudioWhisper/releases/download/v#{version}/AudioWhisper.zip"
  name "AudioWhisper"
  desc "Lightweight macOS menu bar app for quick audio transcription"
  homepage "https://github.com/namor/AudioWhisper"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "AudioWhisper.app"

  zap trash: [
    "~/Library/Application Support/AudioWhisper",
    "~/Library/Caches/AudioWhisper",
    "~/Library/Preferences/com.audiowhisper.app.plist",
  ]
end
