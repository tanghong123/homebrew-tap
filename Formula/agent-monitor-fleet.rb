class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.673.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "e9bd7b5386bc00caaabc15842e016793cd38ac94160877ab0457d0d3230a1337"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "87e92ad834581969dc1155ce2739ffd1dfc78b8a7a5ad9b96621d7abd2741c11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fbddf09453993bac54627cc4d617d846216c5e596d91cdeb2c58837bc70b7ed0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.673.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "031b97b8e242d7e18b4bfa10ba4f00c2df0819108bdb879c4408395d0f95ed7d"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
