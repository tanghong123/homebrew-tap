class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.607.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "978b4a51ae305e7c2c2cc1d23529cc34bbb431f2cdbc2f719505502359fea280"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "184a0083b3bb0e52a3cb2ee2e660d9ead08106dcdf29803f42158a4dcbeaef03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b1ce63c484eddd58a205ffef66c7d8a89e9653265792bc62013a6fa97c474041"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.607.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1317577a7e3451d3ced92052a8258e9232150def83d83f49a70937bd31e448a4"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
