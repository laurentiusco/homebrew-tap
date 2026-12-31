cask "redroom" do
  version "1.8.0"
  sha256 "b59cde7fb14656043f195f0af2af96c2c1c4a9c49ac459ac4c8770eb3c80557d"

  url "https://github.com/laurentiusco/redroom/releases/download/v#{version}/Redroom-#{version}-macos-arm64.zip"
  name "Redroom"
  desc "Native photo, video, and audio viewer written in Blood"
  homepage "https://github.com/laurentiusco/redroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Redroom.app"

  zap trash: [
    "~/Library/Caches/app.redroom.viewer",
    "~/Library/Preferences/app.redroom.viewer.plist",
    "~/Library/Saved Application State/app.redroom.viewer.savedState",
  ]
end
