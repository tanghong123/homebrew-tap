class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.651.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "29487750eb9aec632b074e9b294a904ee9ada78975e0a6fc7203c19d397d2c42"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "78823f9384f961c23036c6985303855616a3bb22b689bb72dc9f182ab43635b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "22017cb9efcf5c5bb97031aaf3e353efa540c3efc6adfcf9c06ead9924313b16"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.651.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "95b3eb6d233f59793f875eace443ead8761e3e33e51ef2d50143d4ca9b651bf1"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
