class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.679.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "b6eac33935c204d7aa8b482b106d04d1b7b6660c1578fea0ee273af9f3b3da13"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "aaf73c8f43eaf27bbce85e40e628366eff05667dbc7f96119d040717f2cb284d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b07f157926a8ff91423c5bec9057b80c40fb54b8805b41d7644f5dc5ad48b6b0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.679.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "80d9a1bafeb514596e6c1c0e10b659892cf26a3d71338fa9c7836deaa7db6640"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
