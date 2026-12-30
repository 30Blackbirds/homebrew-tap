# Homebrew cask for open mdHaus.
# Install: brew install --cask 30blackbirds/tap/open-mdhaus
#
# After a GitHub release, update version and sha256 with scripts/update-cask-sha.sh
# in github.com/30Blackbirds/mdhaus.

cask "open-mdhaus" do
  version "0.6.0"

  on_arm do
    sha256 "0db0e86092581c308697dfb16fd2702c9e40a51c0c56328a3dc53b044a898fe6"

    url "https://github.com/30Blackbirds/mdhaus/releases/download/v#{version}/open.mdHaus_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "666afa8da9e2e657ee0fb9e9e43561f629092cd7a51f90083afcc34bf3c886cf"

    url "https://github.com/30Blackbirds/mdhaus/releases/download/v#{version}/open.mdHaus_#{version}_x64.dmg"
  end

  name "open mdHaus"
  desc "Open markdown editor with live split-pane preview"
  homepage "https://github.com/30Blackbirds/mdhaus"

  depends_on :macos

  app "open mdHaus.app"

  zap trash: [
    "~/Library/Application Support/com.30blackbirds.open-mdhaus",
    "~/Library/Application Support/com.klanghaus.open-mdhaus",
    "~/Library/Caches/com.30blackbirds.open-mdhaus",
    "~/Library/Caches/com.klanghaus.open-mdhaus",
    "~/Library/Preferences/com.30blackbirds.open-mdhaus.plist",
    "~/Library/Preferences/com.klanghaus.open-mdhaus.plist",
    "~/Library/Saved Application State/com.30blackbirds.open-mdhaus.savedState",
    "~/Library/Saved Application State/com.klanghaus.open-mdhaus.savedState",
    "~/Library/WebKit/com.30blackbirds.open-mdhaus",
    "~/Library/WebKit/com.klanghaus.open-mdhaus",
  ]

  caveats <<~EOS
    mdHaus is not notarized by Apple yet, so macOS stops it the first time you open
    a new version. Close the message, then choose "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
