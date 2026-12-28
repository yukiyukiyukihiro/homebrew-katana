class KmlAT0208 < Formula
  desc "Markdownlint-compatible Markdown linter library and CLI"
  homepage "https://github.com/yukiyukiyukihiro/katana-markdown-linter"
  version "0.20.8"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.8/kml-v0.20.8-aarch64-apple-darwin.tar.gz"
      sha256 "defaf766ea64d22b3582a7826bc305d6342eb098de54b757680cdfdec0660c3c"
    end
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.8/kml-v0.20.8-x86_64-apple-darwin.tar.gz"
      sha256 "5a19d441cf2f24d227813903bb1b80a18b651e97ed6037d28651daa3ffd55262"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.8/kml-v0.20.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "594941963cc0ca62f3ac0a58a9584ed5a74286a64ddd63c5cc52aa77f42e0ed4"
    end
  end

  def install
    bin.install "kml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kml --version")
  end
end
