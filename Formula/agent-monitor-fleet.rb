class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.638.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "3b3c9721ac9ebfa76ee015eb6089743797d89fdb69ee93776dcc833a5a422366"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "d7a9ae40ebfb34156c96d9489ac762dd21c2487aa869f10bdfdedc3e62f0fc8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e634acb2988627d5d04e0e95ff7e586e919895c98c55a45a0cc56e0933df8d83"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.638.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4c90b70379811e79a031127a42492593adac18de18b59f4c91e062f01b4e767f"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
