class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.731.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "49fb096fc2bc156df88923f2cdad3426a33464509830d07c3de7559e19c53dfe"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "9de69dd4abf8d763039cc51930156d4f0e2c3614351fa6a48f100220a43697d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e547cc87afc06f0586ee64a360b3339aebad75e943e496e26ee74fcedfcedb94"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "78a1fbb5c055cefe2d27bdbf7d79a38f7744631de5db13b8b3f4000f7059d659"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
