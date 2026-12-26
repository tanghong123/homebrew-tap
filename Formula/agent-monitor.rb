class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.712.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "3b6774f2bd70fb03e799bb7560ddf5ba35d93aac49fdab51a946784d2b655b75"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "522694359fdf689184d987287d28ddf1aa5b8f71e64822294e533e1d73cf05e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f3aea60ea58dc6d13562aefdc9450fb73812c514264900beeee837c82cdd4f9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5570de5ff8fe3b80562d2c93a80236c31ba7a2f802ce84c158ef705c553bc37e"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
