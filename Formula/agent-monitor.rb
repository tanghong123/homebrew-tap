class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.648.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "dd412943ce7bad16a18161bbc11bf60e971005304204d52f6d07aacc48637902"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "ed6ade40a470fe5cbc236cc52c15481de9505dc20a6a3e608fece7f478410776"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3139cfe8b9aa475ba96544aeb79cbbde6fe09afa73bb5ce0a9127ec46e84f0d4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "24490b87c4c3e9e2e3c4840303a472877c000770eebafca5b6fea416278f2f88"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
