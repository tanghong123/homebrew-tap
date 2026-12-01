class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.592.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d75aa29daad2941cc80903717e7eab335f6b453946e5edc33736c744fd1d804c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "59ca5e4a9a329d2d63afb835d5fa15412b04afa5651ce203fd8e218a47e8f84b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "60b2432e1914efdb2fa0a441094f7ec030ee1007ba90398df7d9ff0db52476bb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.592.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fcc5675b9fe32b6f2ddedcda02e686241b84dbc928c7925489432dcccce05fd3"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
