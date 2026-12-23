class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.698.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "f5f76abbd05c4b4ea7cd074f6eb47fee4717af54b80c2a77ab878b35533270e6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "3e89fcd4a9a9b2f5d884ccfc19e8e6ce9fc9ab2091d9df409aa438baba49b008"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eec98c72ac262f06e0436d72bee36cb44dcbb055daa071a59b8d84284850908f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.698.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c22631ebc716badea5ef68777412cdcd6361fedccbea135d52db3ef9011edf71"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
