class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.650.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "dbe44fa03c925bb013d71c2982da13df61b2a327bc9319f91de5ca2f0bf79a52"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b1d1d5d77fe6e48bd7d51bc144e2ad3632b95812b7b562ae119b777cbcac3d66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "76e7a52fbb96f921e00ccec278b5c3a4f9d2c863c506b175e07a635ebed8da7f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.650.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5b8ae9368ef77b282b560b561511742f6e97a54f8f4ff9eb22654e5afed2aee9"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
