class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.653.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "5180aa4779d6c2c747a7b3d857c99120a2fec30f167a6f7af7330e4f056b831d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "b2ae9067dfb4040511a58ee146670a5b9232fe78a1e85c45e4d1dbdf9e0012f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5ab22fe81fa06ce9fc20c24aca429d9613ceb55f699f37de090ef2dd07ca7b85"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.653.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "95383fb3b6f7599494104caaf643ce9d3f286cfe560fb851a871a2a76cf20529"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
