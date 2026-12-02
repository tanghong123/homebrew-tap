class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.596.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "ab8779c38c2fd68e6cb8f032f7720040fe841a27e7a95873df7949765a629c16"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "cee70759dcedcf45cd32cf9a12e15fffea36e2e76850e89442db1b7815ab19be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "22f37d68c9ba2ceb2e878439e685c68a5d378688416a2e77742f376f0b558cdf"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cb26b26ae4378889e9897a1a7cb5e3e98f203c18463d6634110c5d39842a7462"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
