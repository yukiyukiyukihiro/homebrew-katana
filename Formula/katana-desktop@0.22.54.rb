class KatanaDesktopAT02254 < Formula
  desc "Markdown viewer with live preview and Mermaid diagrams"
  homepage "https://github.com/yukiyukiyukihiro/KatanA"
  url "https://github.com/yukiyukiyukihiro/KatanA/releases/download/v0.22.54/KatanA-linux-x86_64.tar.gz"
  version "0.22.54"
  sha256 "2a071f12a2c38dc5e652ee3346686fae32c435e5b56ac4a3db53b0149a969a78"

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
