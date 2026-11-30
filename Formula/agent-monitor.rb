class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.586.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "72a64bf28ce1bc0bccaf9730e976f68fbacd2f0e37276b75afc25c03c568d2f8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "f8f6d04499e90f1642feeb8591019e8f51d3b055ede1e2fc54e49272dfea0ed9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e1f06ccdbe448f4af5b0c2f4a6ed0e759b6348cceb7878292b1420e3a137614"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.586.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d49b42b4e5e2726a13240f3588238f9f5bef18bc509a63c34bef0bcb0c06d24b"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
