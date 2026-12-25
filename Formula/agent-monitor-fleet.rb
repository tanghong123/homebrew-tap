class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.710.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "28fe293921bd5405d465b64d783e4c865814837cf012b3fc63d4827f67fd62e0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "9fa815b5dc2f02ff2e47f5ae69a6110cfc63773d17affb71569104dfcf88663a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2637970691f79185a2df8309c60296a5c81fcdf5635b07ae6ab276646f217d3e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.710.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "802b85762f7017babc970f46bc0ee0d997438a9d6af56c123a4aa7227c99892b"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
