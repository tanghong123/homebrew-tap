class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.703.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "36d591cc922f8d43fad32abed8735f3242f658212bf2093cbab2e2873fdb8e86"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "9f55380832ddcac883b933154e1c63181d2312b38c4416a0a6fbeb1dfefa108d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6bbd319ad7550d5bc349041f5dd3aee9881250c12de337f1128e04a3e42085ae"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.703.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3be5fafa41d884bf9cae6371971e6b56dd55b37671d194bf2fd9e0c114429040"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
