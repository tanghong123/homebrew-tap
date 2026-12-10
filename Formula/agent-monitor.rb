class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.640.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "addcacd7b622bfa3fec54e80d624818e27d6f5274fd6364c01bbefa2f986d03b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "f80e2092278f8c9822acb0b5f6675bc9ae12cf1c2d3ad20da7c0bbf357cc4459"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e8c971df634ded82dcbf2063055d27312dbbf68a75254d0c93e760e31a6e4666"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a4109729dde700561334eed84a1060f5d8de7be55551fe26edb538eb5fe68bac"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
