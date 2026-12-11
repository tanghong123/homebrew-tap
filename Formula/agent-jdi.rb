class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.645.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "62a20b8f897102be823e20e14795ef4191289f4bf9109d49dc0be141fd3c11f7"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "9ce58ffa28296a41de5e341065c0ef893ce4aea559625ff5914f5e4bf53ad9fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb8e998fe41865f9f38852770593a6c0be426aef0f1cb043cc6acb626615b7af"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.645.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "02ec043084e5837890c081514a6105c64b81ac3263e21fc780325a1e90855711"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
