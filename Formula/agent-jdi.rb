class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.631.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "1b6ebe7ac353e6c2acda684728aecc63a55fc91a7f081b2b77a74186639d6569"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "f0976102ce403d0dd75536178c1994833d3318fed83b2dba1053a6dd1a14b6cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a27d88ecf29a5a10fd5ac44e89e15c3c76058b5cf5dcb1d7124b150d42d63d3c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.631.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9f13263edbd42f9808d88a68079673406a0ab300ad3a40e2ee56089bcc96d697"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
