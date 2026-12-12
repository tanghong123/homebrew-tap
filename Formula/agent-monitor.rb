class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.652.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "0a3a5a77b95bfe48e62e681686c03a7bf78588efde07cdb55ff79c6d7ed69120"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "53eefb9837d43d1c016f85cf17c443a5ceb13e9635b32831add3bce7adac2336"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "71cac510024f47783e1298a84a3b7ec73458dfe737fe5696b0c9d5597745bcf4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.652.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "abff00c9bf0a715f61fae8bd5ac500f2fda6f8519c93cb16ef7d0e2e385f90ae"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
