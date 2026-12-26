class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.712.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "3b2219c72d9a38b814ad7e2bf17bdb097cbcf702c9e57db661da3570accef7b7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "df6e06b4e61920811a8e87451bb7346e1ad47d8f97fe174dd79a019782c8ae03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8daafbb64e634a81f0207807e8eb7e8c2649dd7109500981d90e0391ebac7f6f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.712.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "520321ac2ca37fa60593cbb819a150814d0bccef53c684d436d85252abd9db4b"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
