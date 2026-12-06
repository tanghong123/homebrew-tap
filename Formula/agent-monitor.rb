class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.618.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "24bee87a9c4ab44c0ad07f5db443046fd8482bcee65175d2cb42d111f733ee9b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "d4202e0a0e1973c69fc06d9919d556eb9123922717c338aec7240856b6fcf4a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "61dbb92dd3f60a54f7b474dd1aabe40020d2c4206b40c5443bca7ddedaaf4afd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.618.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0e2c0efa47e4770950c33e7d3f2d54937d1a785df864b4e209e8969eb069f669"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
