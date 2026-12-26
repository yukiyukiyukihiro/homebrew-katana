class KmlAT0206 < Formula
  desc "Markdownlint-compatible Markdown linter library and CLI"
  homepage "https://github.com/yukiyukiyukihiro/katana-markdown-linter"
  version "0.20.6"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.6/kml-v0.20.6-aarch64-apple-darwin.tar.gz"
      sha256 "3a50339edda0f20e280bbe2845135b66c85a344838e66d6ee95f009beef2ba4d"
    end
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.6/kml-v0.20.6-x86_64-apple-darwin.tar.gz"
      sha256 "bd1c7c4f029d0e0d4431032d006535ffe07a148a674bfd584db9fbbb56505bb2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.6/kml-v0.20.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31aa79e5ba5d1331da3007a573753626391dfda6d55e66bdd5e92b08428f3d89"
    end
  end

  def install
    bin.install "kml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kml --version")
  end
end
