class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.706.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "7b6b65203f6107018ce8402b67e53d0015b93700ddb335f3bae01c4575cc3c50"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "d147ee7cea2bce1ccd31adb28ab173aa8f25df8e53f414d1211f800ade50ff3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b7f648b49bd7491517d2e81b4a6cd25dd2f1189fa2533d8db4d930c052c506aa"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.706.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb6be67f3e2dc7c36076e89d6ede3a93563bdc1e2a8e7d99d7ad1cc69e57c3f8"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
