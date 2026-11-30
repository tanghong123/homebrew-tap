class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.585.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f91f1f36c0a65f24ceaa6aec74f95d82921248bebde2c5ff0298db128c6beaa7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "c3dd860e798cc9b933dec3b51a37c37696378392ccb48d9fc6ee7e505adb3da8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "86cd43be6c6506221295beaa0f88b515feba6eea7edfd630b41771e4f6c87e7b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "73cafd88b2e6849188f79ee737e1c83abcf4d0bde215a3edd12ebf988fbb360c"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
