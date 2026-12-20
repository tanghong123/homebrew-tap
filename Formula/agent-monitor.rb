class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.692.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "3e97b924ef834d5d872249e6b7d65e6021cb21d7661d8b9b3ce8739c33472502"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "dea430df857786d94fd7aa61fe6b41c732dbf26507497d1e5ce4ad5c13a0c94b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4e32c3525e29b780b2c6e598be19b7c8291d6ef78a16d72a23eaf59d7f293b7b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.692.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fd06ec80069c431867eee36cf9f3106f7632c69c80b2dd65caf0648262003576"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
