class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.736.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "5a49d84febc272806886e81886367cc6ae04d9e1fadbd1cb151bfce55ffad40c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "bda34603560fbb22fc94275dcaa7916e03add5aa4836b67332f0b4f1414a70b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7b37b4e83029ad69b4c5d28ec8b028283e32f692ce55fff9527c26d4ae271c65"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.736.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fe4342663110359041cebdb13b2e85a55f678222e0ac8b629fa50640eeb050e3"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
