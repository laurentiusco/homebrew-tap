cask "redroom" do
  version "1.6.2"
  sha256 "d147b2321764418aa08b29c81d2faf57e33dcf2eb759da649dc6e2740d2b6bda"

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
