class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.683.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "beba20349048cf7a258ba1c390500a48e23cc90896782d9aa590f5c3d22739cb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "1de17920d28a4d8c3c1b21b1b24ac7d506cc639205e9c6337a1afe58a4421692"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "38b3f4550d957b8069c87950169f4b9c426f73fe7d9d2c598d9214dae5ec0047"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.683.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63fd82cde4bcc9e513b5039a1e6d0cf1ceec4ccd11ececf7c927d7c031a353ab"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
