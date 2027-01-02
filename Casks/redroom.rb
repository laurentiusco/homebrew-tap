cask "redroom" do
  version "1.13.0"
  sha256 "8f790681134248a70400ab28e6afc2a4727f72dfc502a8c1febd4186a20f7528"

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
