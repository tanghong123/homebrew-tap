class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.619.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "442173a16b69609b7094e71dbebaad8ffdbca0baca66da843b7586782b75b996"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "d7cc57bf01e65f0d745d72f1d29dff08f306b596db59d96faef6fca7f7248ca8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4d641e69da3f1de54eb9d7b05cc605853edfa61db8d8c6e70191c62d6bc97fd2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.619.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d09656d35ef88b4b4af88fe856c4ffa4f5b3eed3ca69b37cb54b674d2c6b42ce"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
