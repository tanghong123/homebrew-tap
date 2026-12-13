class AgentJdi < Formula
  desc "Supervise unattended AI-agent (Claude, Codex) runs and follow them live"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.655.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"
  depends_on "tanghong123/tap/agent-replay"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-jdi-aarch64-apple-darwin.tar.gz"
      sha256 "7fce5c9c6dc2332ac80c7dc33866edc151bb3fded002cea761ffec16ad959494"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-jdi-x86_64-apple-darwin.tar.gz"
      sha256 "d8f8ac6ebd2b3f4a729e35b623085ee969d53685c3f93d76bd53aa3c1cfb9145"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-jdi-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1dbaec0022515a76531d35cd91d4fe3afd4c48b7f88ab279b932f2edd3e1404f"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.655.0/agent-jdi-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d07de63542e518b6631e2e4b4ccecd23a731a9045a90442676bdb5c2c98d5e58"
    end
  end

  def install
    bin.install "agent-jdi"
  end

  test do
    assert_match "agent-jdi #{version}", shell_output("#{bin}/agent-jdi --version")
  end
end
