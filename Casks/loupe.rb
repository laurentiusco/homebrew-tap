cask "loupe" do
  version "1.3.0"
  sha256 "04921d41afa1928efc98aa25b1ef726479341eedf10dc557b50fccf5a869a228"

  url "https://github.com/laurentiusco/loupe/releases/download/v#{version}/Loupe-#{version}-macos-arm64.zip"
  name "Loupe"
  desc "Keyboard-driven native photo viewer"
  homepage "https://github.com/laurentiusco/loupe"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Loupe.app"

  zap trash: [
    "~/Library/Preferences/app.loupe.viewer.plist",
    "~/Library/Saved Application State/app.loupe.viewer.savedState",
  ]
end
