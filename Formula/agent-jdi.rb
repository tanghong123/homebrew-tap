class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.697.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "45f6a1d50a3ea148bad22eb3f7a39e778a23200b19df516865b14f3fafbe6611"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "ce1aaed6cfd9dbefa324b90b266390f617bae0727ad0b090d6f35422bf94c325"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a95d5c54852e3f4bde9be4091d0f8d10aeb30d1aa0f3a93dc52c515926f0555e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.697.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "48c5eca7747bc78522dd98f9eb17a032563f4c6ff46b55f706d23176977d88ed"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
