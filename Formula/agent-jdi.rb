class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.695.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "836660fe5cf9c38339afb34f8d2e01ceaefbf88d0221f7c7cb39f9f678143208"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "1789e1c3f4e5d1e23741c00a6e781351fb3a3f03204a6c563bd4fcaa111b9ea8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc018ef64dbffe769e33b1094eaf57c0924ae0d436fc6d670215f0a34d1cf4f3"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.695.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11cf1c0fea7fb82c17b6c7268d78d9a945691e63396c42c1365f0ad182d5fd79"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
