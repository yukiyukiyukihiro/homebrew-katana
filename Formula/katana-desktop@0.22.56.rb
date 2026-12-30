class KatanaDesktopAT02256 < Formula
  desc "Markdown viewer with live preview and Mermaid diagrams"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"
  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.56/KatanA-linux-x86_64.tar.gz"
  version "0.22.56"
  sha256 "4cc7a447ec8867a08bed13544b02fdb0880d65a476c37a9bbfe7203aef011291"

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
