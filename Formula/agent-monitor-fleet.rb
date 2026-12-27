class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.719.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "57e9cdc01155a05f06e4ad6af0ef3a11945507796088ef8b565f9c1b93b610d3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "14bf6f069d578a95fb3c4183c8d89f93a5e137ee9d75d0a813b0dadff1405c01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "62b6fb4a8c7b24c4f8115ebad4f6301092371f40b21ae0e58bf0f6c447a5895b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.719.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "493de6bf6f4e8f1c6e026c9dcd283a96f6905cf6b1890382e934759c964c8011"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
