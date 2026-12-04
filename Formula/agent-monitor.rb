class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.609.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "f5c0b8aa6480ef69be2095aca31dbc69392865e5110e854e2276e3143186f4dd"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "7cc317e241947cff1324beffd00ee5d238747b685aa69d2162a5ad5e2fe7d38a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ad5a1c17800a0ebbb51f7a71acbbcf76baddb84e555cf8e6058abdfa7737daf7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.609.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "edeb399b2fb98987972ebf8de1996e267629be8c34114c38f33220abbbfa2448"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
