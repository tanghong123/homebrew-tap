class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.644.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "67684a8eb10622a83d884e8c4fcc40a4fd228cb78ef73107d39da4d9c740c5d2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "8757f8e5c631f4e9e4d28a07a202c1722989256ba9bb2d03e23d9df4ba665ad5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f753069c8253225d9061e702246169a0d73f0842bb5f42213273467271c44090"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "09faa94dc0722e0393d462e25aae8766b4f47b32983c1a78bb8297982b031226"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
