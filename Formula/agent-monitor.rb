class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.603.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "8f83a7944b58d83b64770295de3b8ae68804c88cb9af01e336cc2ddca611b1c5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "c57d19c78afbc8ab1b31e220d8254807119a49080cd6769830c48aa3ea381f8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3dd8b937fe0b3df98301f5ad49fa3fe27d9c535dd30154e0e683029064548399"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.603.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "832542d73e105c2d48d968c3ec45ac2cbf30a0c703aa5618f28b742c776508ba"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
