class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.623.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "b0babbf382ffc23fdc7655e32ed2f372a8fbf2cc20768978285031b5b74336a5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "6fbc509dd99e5b3cfbbc7b6459558bff8f9e7ff45606cd90e8a30e57f62a5854"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d2fdab1391ceee3d7a859073e4c69cc403ee8f1046387e153c42fcc8747f7b4d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b3d260b57e8db94a35005a697f69ca5b85e9639097816f1607a847711c529b9b"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
