class AgentMonitor < Formula
  desc "Every AI-agent session on this machine, one page, over loopback HTTP"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.630.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-monitor-aarch64-apple-darwin.tar.gz"
      sha256 "ab23f1646b47051918ccd8c248022880cbeee0992cdab1b3d7ea1587edcc952b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-monitor-x86_64-apple-darwin.tar.gz"
      sha256 "f59c25ce4fee7c3544b5b351c717919b29a2b287e8e820845f1e8cc63aaf2b4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-monitor-aarch64-unknown-linux-musl.tar.gz"
      sha256 "787ce7bfda6bbe0b035ce6c84e72df76121e4d9bcd8b9a09355a190afdffbc04"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-monitor-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c7e8f0d06f9eee6281fd02ec37cd0a32645aa99b0f142105ed6d9bc95ea45f6f"
    end
  end

  def install
    bin.install "agent-monitor"
  end

  test do
    assert_match "agent-monitor", shell_output("#{bin}/agent-monitor --help")
  end
end
