cask "front-matter" do
  version "0.1.0"
  sha256 "8783ac28d6dfaf9d5951d65f4e907f01c3022b9165a3626ffb802b8832666f9e"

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
