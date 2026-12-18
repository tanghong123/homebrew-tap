class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.675.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "c07e9a6dbab808222d8eff092501d462a0835774ceca10825c732e45ec9f8ff6"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "897ef0d494091bf07edcdf76135be0b24abd29e732550c8bf615ef2acd3e2fb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3b21a128f6a6b8e0fff1901310bf638f32993a8e644be7366812e1c93663fbdb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.675.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d6a37dbc5a7cc1aa9db5f7951980452b1b37844bb0b6bf4faec0d41987fb8ef8"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
