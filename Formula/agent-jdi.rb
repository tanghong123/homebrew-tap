class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.599.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "e03418afb02d25bfdeb435d089c698887094231510f3aceeeaac5f6704d040de"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "dfa888daa373bee0cc959cb3bbbde0aee6e24450fb972c14d6efb1a717d29686"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c361887b21b4d34b99b3b4778caf2f32c64303f023c2121bbc45ba830df83a8c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.599.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b473061aaa1e130775a3bdcab704d1f33031e1bc6d50c3462ed65d75b93d0f4f"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
