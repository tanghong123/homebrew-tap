class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.729.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "4a82e95dd1c81f874a134b2ff97f83a76ea9a2cbe75bb049dbd5ad328be48e3f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "29c18fb201d469aaa887147cd43d7f66163df0dfa5e8c337a933a94229641a0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "827e8e3c6c8dd589a2bb4de36599e94e01814247f65c6e2047744e600d0c6709"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.729.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f92bcac037e6693360fbb5d6f4a712bea64bacf6497652230535f2f659156a81"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
