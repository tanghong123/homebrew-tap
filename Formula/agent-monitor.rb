class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.681.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f79e779771add2fb8313390b098810c54aa00bcaa41600b92a277268320bf16f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "a64d8379bf0a44c29e81418e08ee8c4694b632f817fd6c3d0ad942ca09954db4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c72d0610acb86d0ffe38b00bb5a6bc1b9195c236db13411be0a6149b3acc199f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "582c076d205dfcb2a1948e791eee4f7de63faea0fd1db559fb412f7912304eda"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
