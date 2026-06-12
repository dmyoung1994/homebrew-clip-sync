class ClipSync < Formula
  desc "Cross-platform Network Clipboard Sync"
  homepage "https://github.com/dmyoung1994/clip-sync"
  url "https://github.com/dmyoung1994/clip-sync/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "90f17f699aaeec35f231c580302b4dae90099b6a81ed9b6e2daf49a0aad63e5f"
  license "MIT"

  depends_on "python@3.12"

  def install
    system "#{ENV["python"].exec", "-m", "pip", "install", ".", "--prefix=#{prefix}"}
  end

  def caveats
    <<~EOS
      This tool requires a running Microbin instance on your network.
      Example: clip-sync --hub http://192.168.68.62:8081
    EOS
  end
end
