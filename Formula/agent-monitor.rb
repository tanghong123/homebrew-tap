class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.621.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "1b71585a8cb3719a210942450d7916156d714a0981732285b2fea3c4f4ba0208"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ada88f6dd3d21b93171809a91a7330c75514a784fee0b81afe004234102cd21d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f0816d3c379c3d7a3020793868c596e4775aed783845f30be8cba1efd2a44b9c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.621.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1398c29751e0fc7afcf255f265f7953be450b63ab464c64ab6c1e849dd473223"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
