class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.724.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "35abef2c7e305fca02ac4f2cd6a487171575221956dfd2a5c4b8199b0d9f8813"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "4d1ae15f01e922bd98d352333eb093bb226267d14223a9530f49dcf56b937700"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "769a0fab524410d24a86630184771855988a7c1337de1fc1c629e677eaf603e2"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.724.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "82d7ae18e8140fdb5ec68e78ada6844c1a7fa41582284e44c981c2514a73027e"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
