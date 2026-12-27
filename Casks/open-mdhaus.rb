# Homebrew cask for open mdHaus.
# Install: brew install --cask 30blackbirds/tap/open-mdhaus
#
# After a GitHub release, update version and sha256 with scripts/update-cask-sha.sh
# in github.com/30Blackbirds/mdhaus.

cask "open-mdhaus" do
  version "0.4.1"

  on_arm do
    sha256 "a330b56b8347fc02051bd58d38cc8cf02a33b5934c8edcec29b46159614cfe45"

    url "https://github.com/30Blackbirds/mdhaus/releases/download/v#{version}/open.mdHaus_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "769cd6b41bde121202822b116bd8b369d78bc3ed100ebb42d77b3698fed58abf"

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
