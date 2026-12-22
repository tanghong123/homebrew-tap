class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.695.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "7a97615939fb226137a8a649c282a18ae9fb3a75c0bc28cc422676a396050b98"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "4b37c8a79cc69d9333a5cd35a9aced37cba1e4ee566d9a6b965c94ef67cb708b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "97c309832e3fe78589dd7b863e13d7633e1ca2bd282d415366c3a7a2e92ac6a7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ce16c93714f307b8ee260ea2b39a2f96eec48f97b22d97d53efdf9501b223839"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
