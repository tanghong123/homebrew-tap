class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.628.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "e79ea6599ae6684d661a9236b1a89796c39c8a7ae260a36cd98505f700707373"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "385eae41fd9591acf6b48c29043429953c524f7b2fbf862723b8cf9709ec84c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f500eb0f8906d0c553b31b7962b1b18c69ed60d63254caa523e7e03248a5b005"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.628.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0b1d6705b263044fb9c498e0cd5025e5da52be9b5328e413a3622f76ff26853c"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
