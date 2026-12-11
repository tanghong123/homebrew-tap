class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.644.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "53684abc10f586f64b28274fa503593127557a0638604bf579fa27c7d29f34fe"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "92fff9364e716c6639315f2b56514c97c52ab7add6b162f231632412a4eff3b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3db4d8a977ffcf52aed0ea6588bdd598e9d9bf55d8d68cd2a8a749e3ccb56090"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.644.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "262d1d96caef0b1ba7b19263f58f0be1ea68264ea824da8da90b3ca737474a9a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
