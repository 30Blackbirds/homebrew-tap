# Homebrew cask for open mdHaus.
# Install: brew install --cask 30blackbirds/tap/open-mdhaus
#
# After a GitHub release, update version and sha256 with scripts/update-cask-sha.sh
# in github.com/30Blackbirds/mdhaus.

cask "open-mdhaus" do
  version "0.5.0"

  on_arm do
    sha256 "4aa210d3674b70288ca05bbc919cce31efe625560f582377ce11837ebbde7a1c"

    url "https://github.com/30Blackbirds/mdhaus/releases/download/v#{version}/open.mdHaus_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "670902d98ba652530a27ab33bd8e45c6420689c3c1e89791fe99f2173ee2c21c"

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
