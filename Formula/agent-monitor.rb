class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.727.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "2367acc55240249a1ef0125b0abf5c33857851637b3b96a7a9cedf877db3a17e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "8ff935679fd10ecd7dd9d4a60aef16d2cdc5a4b0fe212d505a52cc186fe3e641"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "795286a4f3a4004d29d311314084cc78b12ce37ad66786eebcb9aac50ebc82df"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "360b8235e1fe99923fdde0b5357cc12dbad30b1896e3f54e8976af526c271cfa"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
