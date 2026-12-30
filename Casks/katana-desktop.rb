cask "katana-desktop" do
  version "0.22.56"

  on_macos do
    sha256 "df2eebc164215e538c01580b74253499cddfb37f38bb5a74a7ff1dc7d328881a"
    url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.56/KatanA-Desktop-0.22.56.dmg"

    depends_on macos: :ventura

    app "KatanA Desktop.app"

    # 署名済みの macOS アプリに対する従来の処理を維持する。
    postflight_steps do
      run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/KatanA Desktop.app"]
    end

    zap trash: [
      "~/Library/Caches/com.katana.desktop",
      "~/Library/Preferences/com.katana.desktop.plist",
    ]
  end

  on_linux do
    sha256 "4cc7a447ec8867a08bed13544b02fdb0880d65a476c37a9bbfe7203aef011291"
    url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.56/KatanA-linux-x86_64.tar.gz"

    depends_on arch: :x86_64

    binary "KatanA", target: "katana-desktop"
    binary "kdv-office-worker"
  end

  name "KatanA Desktop"
  desc "Markdown viewer with live preview, Mermaid diagrams and syntax highlighting"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"

  livecheck do
    url :url
    strategy :github_latest
  end
end
