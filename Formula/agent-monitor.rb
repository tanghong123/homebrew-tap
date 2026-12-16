class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.670.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "ed44c4b511f00686a9ba962628d9a749023f76fa9a6eea5b0ab2bcc73a84879e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "9cb221b13eb2c4c4de553f788dbb943bddd736ed898e6236c7e12bda29fdf5f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "943158614aaba52357885306c7fad4b63101d6ef66fba58f8fb606432df84341"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.670.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a2eb8a073b6d501543a0de7e2b8b88e35c97ca923d0b1224a7b78e7b9e959bf2"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
