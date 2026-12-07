class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.622.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "5c569afcee8662f469ae2f1a1e03685e476b3922b00788f764ff37204621945c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "aaffb02deecfd2c2a3ba95e34c21a950040a2cdf1e3acdbffcbd02ec4c9c562f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe02da8e45918e06a67d6add654e8423f8b5b266fac3dbe5beb59ab4b1ac4b52"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "599a9e0379ec59c1ed478e418ba82d15bd60828e5637c488fc97a17edfdbfaf5"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
