class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.681.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "1bdf06e96c517e0338343637f0909cd44a6c426ab462693eeb416a9ca570fbb1"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "616478e5c8b01cab633d6c050460b3eac406995f064271a1da763bbc1dd289e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4fef3dc43bddc2e39dde510d09229cbb641cc0e307847f0a3edac7bf4503608f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.681.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "44172111b94c6ba4287e03c0d26ecb0b0d31eaa877a4b98415a48f316a739f5e"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
