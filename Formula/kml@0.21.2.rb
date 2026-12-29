class KmlAT0212 < Formula
  desc "Markdownlint-compatible Markdown linter library and CLI"
  homepage "https://github.com/yukiyukiyukihiro/katana-markdown-linter"
  version "0.21.2"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.21.2/kml-v0.21.2-aarch64-apple-darwin.tar.gz"
      sha256 "4223c1c21fae012418f7b1c3957b0c2482936a847dd383c2261ca6d9775f03d6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.21.2/kml-v0.21.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d217d2649f9905f6fff7f03268dfdd23b2f512c00f6db8f6573c2b99adc2a5ab"
    end
  end

  def install
    bin.install "kml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kml --version")
  end
end
