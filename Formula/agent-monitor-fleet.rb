class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.715.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "fd45a5d70f0b3712db587d3e5a097880ee9e43c2baf41a75c4e89e4f6b2c1b7c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "fd967ca933f0cc44488ea1d2946332e3c2aa77492dd539aacf18ac4286aa3a16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d3b6c50827e076cc270f2ad5b69ca868e6ad2f96cb57938092b738187285dfa0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.715.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e16e53952a2c6151410ad3caa64413e42782b50edd134e63fd30b0ad03120b54"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
