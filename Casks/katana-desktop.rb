cask "katana-desktop" do
  version "0.22.53"
  sha256 "f969220aa20d793e102ca4e66ac4a2e0f552d9f85cbdd84f610e545742da0e3a"

  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.53/KatanA-Desktop-0.22.53.dmg"
  name "KatanA Desktop"
  desc "Markdown viewer with live preview, Mermaid diagrams and syntax highlighting"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "KatanA Desktop.app"

  # Remove quarantine attribute (required for ad-hoc signed apps without Apple notarization)
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/KatanA Desktop.app"]
  end

  zap trash: [
    "~/Library/Caches/com.katana.desktop",
    "~/Library/Preferences/com.katana.desktop.plist",
  ]
end
