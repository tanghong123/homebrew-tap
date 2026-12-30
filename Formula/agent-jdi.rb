class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.731.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "c298789e4674699f24891bad5f86c94ac0612b44709b52653e35424fd91a12fa"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "f391eaf999a6014a12b02e06eceb889a497606c66083b6010599fcf7cdb7b9ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b71574d4acda99bbb043ca3a6ce1361d52682115d9dd9d4827329b11599a874c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.731.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "851babe37f3988eddb0da05b375d7fb94fdd53400af74d0b7ba23586bfda159a"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
