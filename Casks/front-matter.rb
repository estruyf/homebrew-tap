cask "front-matter" do
  version "0.2.0"
  sha256 "90e4759224bd73468df0f75ad1936a59ef923f189ef9d9c0587091c49053f89e"

  url "https://github.com/estruyf/frontmatter-desktop/releases/download/v#{version}/Front-Matter-#{version}-arm64.zip"
  name "Front Matter"
  desc "Write, manage and publish the pages of a static site"
  homepage "https://frontmatter.codes/desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself, so `brew upgrade` leaves it alone, unless it is asked with `--greedy`.
  # macOS 13 is what Electron needs. When that changes (LSMinimumSystemVersion), this has to follow.
  auto_updates true
  conflicts_with cask: "estruyf/tap/front-matter@beta"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Front Matter.app"

  uninstall quit: "dev.frontmatter.desktop"

  # Only what the app keeps for itself. The sites are folders of their own.
  zap trash: [
    "~/Library/Application Support/Front Matter",
    "~/Library/Caches/dev.frontmatter.desktop",
    "~/Library/Caches/dev.frontmatter.desktop.ShipIt",
    "~/Library/Caches/front-matter-updater",
    "~/Library/HTTPStorages/dev.frontmatter.desktop",
    "~/Library/Preferences/dev.frontmatter.desktop.plist",
    "~/Library/Saved Application State/dev.frontmatter.desktop.savedState",
  ]
end
