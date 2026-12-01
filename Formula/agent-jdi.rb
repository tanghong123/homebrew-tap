class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.590.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "41ca7b28eee958597979a308d0ddfa4d8abcd1217f9118f20e9738ea8ad96d39"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "c262e3e63694091ae2a365695920b6f975851e8accdebf6ba58781f9f202287d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6054279f64b99e2a668bc62dfbba9e60342431134c0c8e3f763bd482bc067f77"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.590.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa60958b4dbd92444ff368aa46c96b3fa75ece2b13b31ee034a94a18cba22673"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
