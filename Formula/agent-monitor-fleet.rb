class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.732.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "0274564e6e85828d74c60e474bf028d4d249d80bdced79ee5060e9c4c878629b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "c7de649536b325aff6acf24b8a438189d554d1d9c40a33e1ad5860bb9233c67a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "95ed99ab780c27aa3174b4f76c00400fcd6594fc1ed520bf29e5ced2d995f25c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.732.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d03f045d385694e86369b4c3534fe21647baef47514748e02d30d8950ccb75e4"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
