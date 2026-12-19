class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.685.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "e01192e043a5e896b1b4b801391fd10ea0f88ebc721907c1f6fcac01ac4e9976"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "59c9f593a0a3575b3cbbbd75671b16c70f39bef7233b8b65fc6b8d2eab78b7d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b0a575ef9f5ba9989e03236aefcc7410ceddfc3c6915ceb8883109056d1d9341"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "183df147b7678f169b90255ff0c1f574583854675f716566d41f7e7ea5107643"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
