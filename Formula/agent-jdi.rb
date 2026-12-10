class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.642.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "6f3c27289408d6fa45e9321b008b1abfe80b453201218ff06ef41e929e9a5ec0"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "117b04e7b374d21373e10dbe81522a510ba5ff0b4df732de9232ed2921adac79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "943a4e21ea9aba64adfd7ac6cd2824eb741c23d0ffcef7471b93eb9217dbe1bb"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.642.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "178a009d061ec15002db3c0bc70e3711bf8a75667d108bd2e026eda114e9390e"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
