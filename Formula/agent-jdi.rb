class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.612.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "5b95b4de3515d16de01ff9c543c51d2c4c5a2a40ea969934e0780c40cc7e951d"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "394855ea9611ebd8ffc6128eeae10969e93594bded0d4e0ee5a160111b42b243"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b398018a68fc4397a143300b3bba9e85fc6d8f0ab627e92d739e6a6cd890006"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.612.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a48772fb69daa98fc71a024e34135798bd716a91f7aa1bd86187a0980fde41fc"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
