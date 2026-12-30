cask "loupe" do
  version "1.2.0"
  sha256 "7ad2d40530cc75b5a461e1928623f0b943d89658ab324f53a4136bc25abaa85b"

  url "https://github.com/laurentiusco/loupe/releases/download/v#{version}/Loupe-#{version}-macos-arm64.zip"
  name "Loupe"
  desc "Keyboard-driven native photo viewer"
  homepage "https://github.com/laurentiusco/loupe"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Loupe.app"

  zap trash: [
    "~/Library/Preferences/app.loupe.viewer.plist",
    "~/Library/Saved Application State/app.loupe.viewer.savedState",
  ]
end
