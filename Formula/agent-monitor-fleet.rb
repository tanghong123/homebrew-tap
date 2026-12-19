class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.685.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "022c750e3a657db960b3ecada0ac53ebf36f5cbb8510223a487042212ddf8337"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "9d1d17c0470a54ae617b252ad3b8061964229b1154635c67dc72bd40425c5a96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "208ee06a467f7389817fd796f2e27169d1aeb1c9dadf119470539fb7cdcad6aa"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2e24cce528fc363be2e57ce6b918edccda72eace706e77d7d4ff30673cb8b0a4"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
