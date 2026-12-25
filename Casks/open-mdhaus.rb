# Homebrew cask for open mdHaus.
# Install: brew install --cask klanghaus/tap/open-mdhaus
#
# After a GitHub release, update version and sha256 with scripts/update-cask-sha.sh
# in github.com/30Blackbirds/mdhaus.

cask "open-mdhaus" do
  version "0.3.0"

  on_arm do
    sha256 "c7773026d71f82337c1eddc60d68ab5878894ed9429907871a591e9ba8bab89f"

    url "https://github.com/30Blackbirds/mdhaus/releases/download/v#{version}/open.mdHaus_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "3f09c84a4edeff3ddaee3f5af93da1c28da4f9fdb6a64b2c369adc8099a67301"

    url "https://github.com/30Blackbirds/mdhaus/releases/download/v#{version}/open.mdHaus_#{version}_x64.dmg"
  end

  name "open mdHaus"
  desc "Open markdown editor with live split-pane preview"
  homepage "https://github.com/30Blackbirds/mdhaus"

  depends_on :macos

  app "open mdHaus.app"

  zap trash: [
    "~/Library/Application Support/com.klanghaus.open-mdhaus",
    "~/Library/Caches/com.klanghaus.open-mdhaus",
    "~/Library/Preferences/com.klanghaus.open-mdhaus.plist",
    "~/Library/Saved Application State/com.klanghaus.open-mdhaus.savedState",
  ]

  caveats <<~EOS
    mdHaus is not notarized by Apple yet, so macOS stops it the first time you open
    a new version. Close the message, then choose "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
