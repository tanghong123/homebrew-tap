class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.626.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "ab382da43cdd41de9897c22b890b5c19752ccff94d9bcfbf3856602f69fcef8b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "9a61486aa4e8ed1ee5b2ec643bcdd77b42ad4ed97b709cd189b496c7820d4954"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa5cf2aa220046cb2f635a9ef7e5e1361b32c7169a1ccd36f4c98655bcd9c026"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b862b8dcce20f58828e599f85987d297a5f26cb6776c180a0df3f97a8cb85821"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
