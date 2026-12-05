class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.613.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "c708a57c81cf8cfbe0140aa7541ebde414e00d799577eb9203f2d48ba1803907"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "7c66382ff89fc7ec2ddd1ec4bcb7f3e2b9e6dd53fdd80560da30250a37461863"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e6f0eafe385f0ba7f7016f4a3705c677f4b48d67f0e19c1591d89fd9994c6fa4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.613.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "874fc8068f8706d4af7db394c79a384c2b712b333334d472e8b4ff346f6444e8"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
