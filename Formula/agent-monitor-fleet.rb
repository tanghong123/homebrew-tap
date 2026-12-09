class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.634.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "42a2dc859249758475125f158f505b5e865ae4a496b77268af8791860d8863e0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "9f5bf63e1a50f74ae54560000f05f791796bbd6732224f1497fb05bf7650fa0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "97e7d11866936b4d3cadffe538ee554c632877981f26bed5cc54920ef24abe51"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.634.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d711c604ef71f48995bd98f1340fea6749ac408004f878c01c60777dc7021a40"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
