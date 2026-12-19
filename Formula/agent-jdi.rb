class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.684.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "3a3c30bdd293d266be0f8c7819a08c463398ad87f263fa7d7861564bc3604c03"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "2cfa422b4b368bab304dc838900a033dec91041e158ff792e71841e1cb76f991"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3a4b7e7b8acf9cccb4065a1deeff0d480585307a6903a5f44eaf4c6d6c0f87a4"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.684.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "580427f95d96900f9f906be5873d3b4cb4332d58b6f9bed64e850762f0c5cacf"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
