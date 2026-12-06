class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.616.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "d3f8dfd8c3e6c07f2491384a4b7ad0dd20e80ded24171e94e04c4cec7e486f60"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "2d7f275e3e85144d6d11fae98f64e19b7e12d360a4f4c98f78e3b34f2b706074"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1ea1527acb6376b576b622c16f26a4d31310802474e099a8e72372ebc2d5694a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.616.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38545b64e4dc1235859a7d1b437850dbee95bef3daddaf9587c86b6fdfc41e57"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
