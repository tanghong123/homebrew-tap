class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.622.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "3968b001e1cd2bd66cd405804c690b1121c92ad88019df2ffb96726adfd5cc74"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "18b4ce6c5e452e8651eed7e86269e806194319659effe0f1b915afa872a56b0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cb0ec27a4ea3c76cfddeddcbf70c47b932fc6abb86376a875094592bb2443bc0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.622.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9d83aaa5aafcc9499a9c82e39111ef5032647480675a9c512dc77d8b62fecfa0"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
