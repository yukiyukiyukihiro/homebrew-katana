class KmlAT0210 < Formula
  desc "Markdownlint-compatible Markdown linter library and CLI"
  homepage "https://github.com/yukiyukiyukihiro/katana-markdown-linter"
  version "0.21.0"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.21.0/kml-v0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "97e280b6c6d5c8169a3ccdb93b5d45cf467612dc3a7922df0ee273c7a0c53ba1"
    end
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.21.0/kml-v0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "c53dfce8db7a10a5e260e7fd13e95b4c174e60d9efb1533edcf7561500bf4e30"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.21.0/kml-v0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9138a1a323efeca1efaa97e1ffd25d37a56352fca39507e08dcf24894aebc9b2"
    end
  end

  def install
    bin.install "kml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kml --version")
  end
end
