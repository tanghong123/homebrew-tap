class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.645.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "8f6b36920973b1a99c20a835c64bcab4350fc410a6a0608c74e6c1ed80e021f7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "862ef0ce767cb9764e9b573ec7579f5aa308be77626c6bf3a5ce19df397b48e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7222a087c5bbd6996e97bddcdd801d037357cc84dc4acce5687b3169fca798a9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a02e1ea479716de800f47fe22a47c559777c037c5fb093ee2a703bff69101346"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
