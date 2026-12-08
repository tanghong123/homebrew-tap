class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.629.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "c1b3340137e5ec4ec2ddfb0fdc36a51adc635a72684a5d64e4428dfd50d01475"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "85a028ee5589b177d7bd0b55098474f5792e88a6826f6b9dd2b48995a3bdc7c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe9e1b2515ac88330eeb3b46cf76bd075b6583644d88da710b686585e258d2f3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.629.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9930a4056a94d756ff3e463d5e40b4230f367f6e9a77b93e2a2452bc2d4ca725"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
