cask "redroom" do
  version "1.15.0"
  sha256 "3ec751466c9edd2602a58cd2364423e9c3eaeaa6939de81225c42897aa3e2f59"

  url "https://github.com/laurentiusco/redroom/releases/download/v#{version}/Redroom-#{version}-macos-arm64.zip"
  name "Redroom"
  desc "Native photo, video, and audio viewer written in Blood"
  homepage "https://github.com/laurentiusco/redroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Redroom.app"

  zap trash: [
    "~/Library/Caches/app.redroom.viewer",
    "~/Library/Preferences/app.redroom.viewer.plist",
    "~/Library/Saved Application State/app.redroom.viewer.savedState",
  ]
end
