cask "front-matter@beta" do
  version "0.3.0-beta.4"
  sha256 "5379875ce8ecb697cc1bd1fc3d12df7e054c28be436e645f8461db70112527d8"

  url "https://github.com/estruyf/frontmatter-desktop/releases/download/v#{version}/Front-Matter-#{version}-arm64.zip"
  name "Front Matter"
  desc "Write, manage and publish the pages of a static site"
  homepage "https://frontmatter.codes/desktop"

  livecheck do
    skip "Set by the release workflow"
  end

  # The app updates itself, so `brew upgrade` leaves it alone, unless it is asked with `--greedy`.
  # macOS 13 is what Electron needs. When that changes (LSMinimumSystemVersion), this has to follow.
  auto_updates true
  conflicts_with cask: "estruyf/tap/front-matter"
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
