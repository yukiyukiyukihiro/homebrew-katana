class KmlAT0207 < Formula
  desc "Markdownlint-compatible Markdown linter library and CLI"
  homepage "https://github.com/yukiyukiyukihiro/katana-markdown-linter"
  version "0.20.7"
  license "MIT"

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.7/kml-v0.20.7-aarch64-apple-darwin.tar.gz"
      sha256 "2f106a27bad5a5f31fe439f190298794dce44eba93c701203705a65f99aa51a4"
    end
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.7/kml-v0.20.7-x86_64-apple-darwin.tar.gz"
      sha256 "673a59408bd85f62192bc526cd61206cf0708f3c582463b874661ef988fae502"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yukiyukiyukihiro/katana-markdown-linter/releases/download/v0.20.7/kml-v0.20.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d86ca69dd3abd4b59f8a0ce3c306c1678e28fd36f1efe3be185018c3fce51c4"
    end
  end

  def install
    bin.install "kml"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kml --version")
  end
end
