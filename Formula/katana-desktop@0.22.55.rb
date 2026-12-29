class KatanaDesktopAT02255 < Formula
  desc "Markdown viewer with live preview and Mermaid diagrams"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"
  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.55/KatanA-linux-x86_64.tar.gz"
  version "0.22.55"
  sha256 "78c3375a8b4677e876b1257f0f0168a88bd111a891d5d1b83415a265f41591d2"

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
