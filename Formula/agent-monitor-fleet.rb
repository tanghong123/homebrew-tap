class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.717.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "738171e0270aab0ea01d0d191d962afb2bb88b6b9cd47ff4de4ff7cb45f9600e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "44a90f297226fd9f3c77ed2c9b7aa10c117d573b6efd0ae1ff78c4788cc4dbab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eb8a3ad99d21819ff817565f307b8eb6ebec1fadcc2e0d649fcb9d9eb17328a5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.717.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b8cb5151879930411e99021f9e1f72718ea4e3aa15e7590ec3a9f89557219e03"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
