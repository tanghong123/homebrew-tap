class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.648.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "76da379187ddf90d1a621774f7f56d66438d6d2ff64f92edbc4828bcc266e42a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "59e7a0d7c4f128fbe9d5084cccc84f8f92c18df2b3615c544ae8709f9d002147"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5775835afa447eb0b7ce28435fbbe3d8b2ae77d15c69bf2214c9edc1ee7143ed"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8e788e7d3e2a7355421ccbcddf2989056486ecfb42b7db5149073228af68d8a0"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
