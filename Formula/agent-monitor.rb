class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.740.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "cdf87d58ff69d7e58b681c7f6fe3e195236dd8074d80da23ff363abef5719a8d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "bede39bbffe1ddb80e2bc9440411fba6d3be6cb78121fa89f6912066de04d12e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0983cb9ae369719c64b18a4f108c222e787bd60bfc0b85b0cc5dc03d9ad84fe0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.740.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e139bd3d3ba9f83399b7fdcc06e3f46cfec8c0b0569af7ddd6a6239bc0d2999"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
