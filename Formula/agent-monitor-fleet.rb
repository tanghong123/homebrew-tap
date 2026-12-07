class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.621.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "e818d86bde50c0dd5afcac800b3525ce650b6e7b998a35179abf607820091bfd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "3fa3d256588e2baa35e056b774f73b5bb63c554e543abde17f11119ce1be54cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b396f60327cdaa0f4fea5d34ee93242f45ca5d102b4c52a7be7773b4ce4c572e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1c89fa7f8103db762d8c87d6f101e5c8b85b8132f89067716b72abb203b53746"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
