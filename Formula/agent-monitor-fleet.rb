class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.625.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "18b1292269e46983740860565a3ccbff0ae433e32129c5e7d218e025fbd90601"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "2bbf573a53f494bad9337386d363fd2ce830b367a4469bc805a9effbd5b831a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aeddfbff7139fd06fd98eb398e355aa01387d3359c5b98017b2150e649bbdf58"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.625.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4eb72d4247244362c356961584c33081cac92d8712e811ec102be9022232bf01"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
