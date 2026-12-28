cask "katana-desktop" do
  version "0.22.54"

  on_macos do
    sha256 "12a181a3b32abfea7907e5ddcd506f281ba690054f8af8295c706a8f313abe5c"
    url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.54/KatanA-Desktop-0.22.54.dmg"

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
    sha256 "2a071f12a2c38dc5e652ee3346686fae32c435e5b56ac4a3db53b0149a969a78"
    url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.54/KatanA-linux-x86_64.tar.gz"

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
