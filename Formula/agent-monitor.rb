class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.737.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "e81bb6f4af9af7f745ebb7cb718dc84ce6ac0a3abe96dd070883ac47dd1e7d83"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "f21a56006968a9780369967503ab96d046cadafd7744c8b0d9907c7062b7a2e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e36d55e816fbb8092ab020df10ca19edec855619cdcbac02c9ea2819f2429a36"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.737.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba0e7fa7fb5a32917c06290cfbbae056125ca431c3848b2226b1d5637aeac167"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
