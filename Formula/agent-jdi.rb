class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.648.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "d32c3cd04c45383cc29a09dd61ca06c4ad60b166a7544d9e6c8604b756eef8f5"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "8a61b60ce479fbd92108f203dcaf916ed2229f73c2a65375a0577a924b384cbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "09c096586995e18b1f72bf0dc19c36bb73add76a2d2b1b3f31f7662ca0811d1b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.648.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b290891bd5df2b21baf44abdfa15ee8c74cd697162aa1fa508fd039599ac6012"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
