class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.677.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "6291bd6e54542d759d0fd633139d587e35b8456c8481b64970a42622edddd47e"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "dc54b8252905d1009d87697c4b3711fd49a94f7857e447fe6818a6a095574da3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6f66bef984ffe5e2376db83c98660825093f60390d3b7d324cd01c68518a0a7a"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.677.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a4b7797afcd453d5bfc2b73a1b241acc3c846c6367eb68ebd497c4928991484"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
