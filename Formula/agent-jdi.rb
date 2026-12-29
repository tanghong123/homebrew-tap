class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.727.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "421b9cd1d986d5eb71fdbe979913a583e99f456bb47ac9d5a6b8978ae74d5a31"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "7c7e5cd6aeab9638b860989b6fdd55b3c6a42edfde1d966fa81d36f43ddbb89c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e4482d938acd084715d00c36f0cf6370dcf676e2cb8f7e78dec351ceb11a7e64"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.727.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f0f4f8278f25d69e31959bbbe03076601f0a05aef38be3b1d0b116e86d31d549"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
