cask "redroom" do
  version "1.4.0"
  sha256 "62ae9c5a7d3a694294316c10e5dac5df38ce626c35b803396250f59b7db49d3c"

  url "https://github.com/laurentiusco/redroom/releases/download/v#{version}/Redroom-#{version}-macos-arm64.zip"
  name "Redroom"
  desc "Keyboard-driven native photo and video viewer"
  homepage "https://github.com/laurentiusco/redroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Redroom.app"

  zap trash: [
    "~/Library/Preferences/app.redroom.viewer.plist",
    "~/Library/Saved Application State/app.redroom.viewer.savedState",
  ]
end
