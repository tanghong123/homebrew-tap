class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.600.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f47390c2dec9288e556dc24cdbff9560242b9130c95937d3dac7ea65ebc19042"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "40c0b0fe547f5f8796a92cb8c939235b6d71e22cbe654b7672558624f4663129"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b05fbc9b83ed7d73638f5c525994938652a5a3f1abff3aca2c9b29de24d59c21"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.600.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0b1c8f422d877087c6e76a24a1d61ed206219cb8289951022cb74519bbdd806f"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
