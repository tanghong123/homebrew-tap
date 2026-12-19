class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.687.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "995e03083cb251858a0d4df2c05314d038a9aba7be6cd8ac356e76d7c9d12165"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "9ff31bef0773d2f8a17da20bbb24a13502a93ab11522982701112cc729101dec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6dc5fdb26d56ae2b1a9caaceb7519a5df2177e473a6fd1a89fd53dd69f391e4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.687.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7c1c8de40f824723689901b76aed9fc37c26fdf07eef8e8f069c481f6552ba62"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
