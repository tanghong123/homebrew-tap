class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.735.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f1623a8da8dd50cb05b29f8c8e5070ab7d5ae97e4b6f40438c4f32f299383035"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "c9aa1c1a8788ad30ea20e69d8f1b2598df3c3e3e981a9f9128485d9625f80fe3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "044df02c941330b9b33136c050633f8510f0f36fd4e3a056465d30f67208fba3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.735.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e55c06e3f9ac087bd6430fdca915d53c941b072acf45b1b21e27e1d73e043b9"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
