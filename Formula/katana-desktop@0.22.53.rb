class KatanaDesktopAT02253 < Formula
  desc "Markdown viewer with live preview and Mermaid diagrams"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"
  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.53/KatanA-linux-x86_64.tar.gz"
  version "0.22.53"
  sha256 "2074a89686339c8ccf5f2bc42ce8cdfd48b702f674d11b98c71d9b207cb29898"

  depends_on :linux

  link_overwrite "bin/katana-desktop"

  def install
    bin.install "KatanA" => "katana-desktop"
    bin.install "kdv-office-worker"
  end

  test do
    assert_path_exists bin/"katana-desktop"
    output = shell_output("#{bin}/kdv-office-worker 2>&1", 64)
    assert_match "KDV office worker usage error: workspace argument is missing", output
  end
end
