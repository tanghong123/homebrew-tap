class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.685.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "ac1ec37720e9546b860eb26946c5fb768adbdb90ce410338eb5cc464aa0cf2a9"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "630f0a14c5c714861c6f62781d7ca7f96240c3aca48a7aad65cbbe49a587a9f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bab9ba22339b40076f4b78709e41674c7ff5320162d5c9368a9da888dc17c555"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.685.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d0ccfbc15b88c81d29a9746f139d108f654af420fe44cd83252c4ecd3f531620"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
