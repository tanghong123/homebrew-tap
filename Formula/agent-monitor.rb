class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.598.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "38710523ceb5b15a73b4e70ca8d8b0c5a5b198ccddd497814c6dff322faa02b7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "2432ceed94b9b85dace8b8fab926d20ec5cd9e3cc445511104f138748f7ba9e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c4eaf4fdfc9d3675e20af9b2327aeb19abd8c4c0a727bb27d6aeb71e2f67d8df"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.598.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a86c2b0212e4cb83ba65270ebf35b3436c813a3d0a8012c94bab4df59ebe3258"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
