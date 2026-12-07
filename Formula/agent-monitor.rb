class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.626.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "fdd2a871bd5f53e4347b2d35434b0fce364c72755b51295d9dd25f73f4085758"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "186acf629eeb5891e8ca62f68834fa3bc87ac81a6a41caae3adf6f50035f4ad2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "73f5676d8ef9f214ec24d0cd3554d201ca83368deb88e8183de473a29930a0bb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.626.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e2065628d343438736a38a4e513914360949daad47f125236430a9acc85075b2"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
