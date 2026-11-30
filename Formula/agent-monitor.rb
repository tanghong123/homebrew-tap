class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.584.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f5fd0334ca078e51d0b9950cc2147a940d5a932786be89d703c14def9f97020d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "3f8830a245d9a357771355c18af5439087ab5befb075216700a939e509c1dcd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "72eacc37a527f63fd26c4801ddc1b8ba9516ffe7a09b3b13528c580619c6f88d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.584.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "639f6b6d1e32f242fd74f717c864b4b7b97f1b3751c73e945282d39851c67a64"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
