cask "katana-desktop" do
  version "0.22.54"
  sha256 "12a181a3b32abfea7907e5ddcd506f281ba690054f8af8295c706a8f313abe5c"

  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.54/KatanA-Desktop-0.22.54.dmg"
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
