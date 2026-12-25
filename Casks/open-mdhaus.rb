# Homebrew cask for open mdHaus.
# Install: brew install --cask klanghaus/tap/open-mdhaus
#
# After a GitHub release, update version and sha256 with scripts/update-cask-sha.sh
# in github.com/30Blackbirds/mdhaus.

cask "open-mdhaus" do
  version "0.2.0"

  on_arm do
    sha256 "3d6e7cacb832bbc033df24bb72607fca0c26177ad30d3c692f28f725278083b7"

    url "https://github.com/30Blackbirds/mdhaus/releases/download/v#{version}/open.mdHaus_#{version}_aarch64.dmg",
        verified: "github.com/30Blackbirds/mdhaus/"
  end
  on_intel do
    sha256 "e72d37abbf38215bc7dbe7399c68caaa68dbe2715d35b8eb626d1e8c0fdbe11b"

    url "https://github.com/30Blackbirds/mdhaus/releases/download/v#{version}/open.mdHaus_#{version}_x64.dmg",
        verified: "github.com/30Blackbirds/mdhaus/"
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
