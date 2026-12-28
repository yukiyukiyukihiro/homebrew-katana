cask "katana-desktop" do
  version "0.22.53"

  on_macos do
    sha256 "f969220aa20d793e102ca4e66ac4a2e0f552d9f85cbdd84f610e545742da0e3a"
    url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.53/KatanA-Desktop-0.22.53.dmg"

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
    sha256 "2074a89686339c8ccf5f2bc42ce8cdfd48b702f674d11b98c71d9b207cb29898"
    url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.53/KatanA-linux-x86_64.tar.gz"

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
