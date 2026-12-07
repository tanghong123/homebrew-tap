class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.623.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "7f6fbd73172ac20e502b78fc89c7b3c5af46fc1b05e94658dbd9637c8f5ab80a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "48fdd0e0d69abccab2cf77af9dfe065981a7e26a42d8b234f8da5924da1a71a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "981355979630a073f8a42abc5f0ee60a311056d6f1ec8ac2bab13b338c1197e0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.623.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "53f9ce6029b11ea2d8e45e26555de5edd15ea170b1faad465d8239977dff186b"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
