class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.674.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "0f1c5c7ad9fee0181f73fd36e527c872914a96889ab294a89b2498cf409ecd51"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "885c629f10c7f91b179c7ba8906e90a6704006948a8fd3a21b3a7edb21779f61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "78cf3fed83bc5d568a566734c67087c39a11fa2980d85b6f445a37b43e3ecc63"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.674.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df8d1efd9194b518a8829d08d6f3a709b7e41a2a7ac3399f9efb606b317240c8"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
