class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.702.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "fab6b0eeeaa218466070c0bfaae3a60d8d8becb88b87f98f47bd07aefc511d37"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "ffb2b20955eee09cb221d051d6ab546ba96e14084cf059f475d9f2cb4245a4cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9c19c1ddada8c6e15b478bf5ddce0ea4f2824f7e060c0c9a456c76983d256998"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.702.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7bd320bd81e63fb7cbce8df09c17db44f121172212d25c4d77803759572171ed"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
