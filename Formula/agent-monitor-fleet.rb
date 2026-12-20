class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.689.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "55ed2f66bd5a2a495327f17a0c256df861397a4f71ba95e512cf2df81e19864a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "cc56934a879ef6f02121bd236fc484cc906c317db01f9e3f89fd011f50270679"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b802b0ab89beaf792e096277a83ff23e8b4d5a184c3fc03d7cc243e1d8ebfd5d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.689.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da4d65d7c0d5a5fc40f3e08c9a46d21eaa39e61814d8906ed7831b8482bbc7e8"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
