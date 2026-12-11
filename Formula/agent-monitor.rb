class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.647.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "028cd7c7c33245fa669e62362492b8ae0fc912cb82d3017a82dfe3bb50474585"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "721fd8318f6b5459efa2221605e449451a5fff8eca0d749ccc0fc7b859d56695"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c93ec9b8f2aedf0428565b49c88967e2abc134286cba6cba0d0be7085318bffb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.647.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "58750117d4232a1ab71faf7551eae7caffd5759fa13781893f788925e25c3b5f"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
