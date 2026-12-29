cask "katana-desktop" do
  version "0.22.55"

  on_macos do
    sha256 "271def3c7d59e6cd38dfe6d135607bafe2a711e8e947ee991ff861db027db132"
    url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.55/KatanA-Desktop-0.22.55.dmg"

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
    sha256 "78c3375a8b4677e876b1257f0f0168a88bd111a891d5d1b83415a265f41591d2"
    url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.55/KatanA-linux-x86_64.tar.gz"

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
