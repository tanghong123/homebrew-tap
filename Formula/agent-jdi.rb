class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.723.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "fc84257c643a710e2aa0c95721c50062210159258fae59273ac0eb0cb640b77c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "f03e414a161d8348ead53c26748292e4411c1a917c4ba643c9ba30c6af1db30c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3ebae2ee4e7f26b6676b2e553fcf367052104610d723363d4cf19822c2873c84"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.723.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8489d3acbe285ae46703457611c39d1ad03130df2193a107394a6f70c7ddcc93"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
