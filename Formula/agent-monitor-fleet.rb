class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.734.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "0a691b2fec3801f0c47fd7ba107c547df29b1f4ef9fdaa790fffed94d288f072"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "412bead0c289cd8f46624c626de361f2d7055d112d5bebeeecfae2f12450202b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c0cce9b2ed3a5d5345dd78b1d01fcbdf768c398b74eec670edcabe467a32f2b7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.734.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51408a787429970eac02e2a80cf83a625ceb2bef79a86ad94eab4e7512a34f1f"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
