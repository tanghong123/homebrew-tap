class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.630.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "ba9bb71576c04b9b584cfb5d1e513320965c67e5b0328fd1b0f0be40ee888109"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "bb770a488fedbcc808a87b2bf9d596a1b16834fb0162c253b55f0100b3335c6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa3ba6a5b02c6664bccec0af505c65cbc1a77f4ffd48dc01d16e3ab5130d67d0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.630.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34b2db7aafec16b09e3dd810a6de628e65048684687f9aaf2da08b9ee37d8064"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
