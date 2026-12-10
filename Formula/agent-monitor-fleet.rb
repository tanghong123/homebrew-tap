class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.640.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "e83f9bc85c534ef4fe7ee6ed8bd27825643a48daea2d07a4a46857e96e5c4e26"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "ab003eaa96107d28c4d9edaad5e831b03d92221c665929fb7e6e73839208ac2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "77065e34ab47c3a9bdc2de780acb0235d9dfa6a2e00e4d80d6b2229632963a99"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.640.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1bde91846300ea6692ed5d8fa67f8ff94bf62ea0cc1be51870983300486bd71c"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
