class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.600.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "d9476aa8d80856443194ff08c151012585bdaf7035c4762e0e0c0c1675d6b807"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "06f83af72a519a61506fcbb9edd220a01b0941075698f3359bb74490e471d25a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e1c3db2fa9ef167887269f93cdffa75a3b358395d8d95abd26aa675b6e5df93f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c184b07b705df3a7ce5ed36bc4e4b02dfcdb3b940640ee040b92cd73ff57f0a"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
