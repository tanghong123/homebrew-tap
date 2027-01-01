class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.741.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "13b7ce38d97afe81a41e2008454a1691354a13932cefe3df0c835c2a750d04ef"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "1014eb58bc76dca48f914ac83896326dc02a17260c2665581c31e4c509833595"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "076fe88b0492b16ca0d0c745cae0d74ebbf9a9b8071a331a8cef544f38874ce7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.741.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "05a2d21c357d511d174c6ba55a9e93f9ad9b10fe30750fb94217b4e5dd4666e3"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
