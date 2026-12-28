class KmlAT0211 < Formula
  desc "Markdownlint-compatible Markdown linter library and CLI"
  homepage "https://github.com/yukiyukiyukihiro/katana-markdown-linter"
  version "0.21.1"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.21.1/kml-v0.21.1-aarch64-apple-darwin.tar.gz"
      sha256 "72922090928e11596d90c6ba1a1943346b968a9b573e77fcdda416160ccaca2b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.21.1/kml-v0.21.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66c7284650e5c5feadae096f4ea7b4dd0ced5a991775f545024452b7e9b2e405"
    end
  end

  def install
    bin.install "kml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kml --version")
  end
end
