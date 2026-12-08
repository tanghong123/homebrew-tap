class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.627.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "75634373a372b7f300b1e2c2ac80789c5e0cab1b1a6524b7d2f48353305fad21"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "31ec46bb5555704a7395e9d46cd8450cbaa3688e382d581e68f64f28290ddb2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "be77c1044033412e622a1b38d386385b980969be8389a680686ca4f08342b75b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.627.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34b88cbd984de3c74b03d71716aed0d7dee5fe9725588d00c1ef3aa55f1e49cc"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
