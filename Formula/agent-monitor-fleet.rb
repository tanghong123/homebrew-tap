class AgentMonitorFleet < Formula
  desc "SSH tunnels to several machines' agent-monitor, for the Agent Monitor Mac app"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.720.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "60d1e014588c0d78a51357a90b09b96721b007ec6dc0be8d7d6a2ba1da7968d5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "6d26a049deff99e4f0833d9935f2df9ba01c620cedd0bd88234fed86adb29d05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "00378f40f3af4aa8f7d017e9b2a1e947fe17042fa3674cb28423bd2228e0eb42"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.720.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6931bcb71027a8567e3fc5e601dfc21786caeb182d7aea6a8736f82df3494406"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
