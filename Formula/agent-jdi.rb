class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.606.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "4e57f30d1b53e773f6f70c78d0871f5ce93762d31db88e2fd601a878ac62905c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ac6f38d26160e6a01b6d44e44a2700d875f7180ec653c9f95ea584e90f4caa82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2081b0805fba2b6b2bf53aae338738d1619090ea8eae5e636087e94c6b2de042"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.606.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b02e87e5fa6ddaf4263bba5fa96d702c843f8666e2925aa393c9afd88d14f233"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
