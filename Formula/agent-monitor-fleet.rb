class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.681.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "176efd0c1fb88f7590b1d7839ad423f31455833c5e51871d7aa68a3275dfb139"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "29447197f2663838b5be96206616837e88c990d9353cddd7b02a8bcaef92bb51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9be9783b781462245654714e6d1bbafc06949b1d39fbe2924f6478348958c0d2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4129dfc0975afceb36bed70d0261e600eb2078caa5975f156aaaef2cf1aa38b3"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
