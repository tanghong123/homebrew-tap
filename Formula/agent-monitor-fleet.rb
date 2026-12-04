class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.610.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "367dff5f4b64429c424be6bd3508dc42b780db83fb3af3c45e3bd1bb7f52c84b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "76741405ff07a8b30e50d6538d68db86a040616ca05a4afa8a89b09b4342ee9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2fda9e1cfe35285edd9dcb4d83b99ec78e70f87d08c8e94a787d12de12f9d21"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.610.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1af78ce94080696b96af9602c213a7f2fc9175e551e01f6e3b498dc4662a229a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
