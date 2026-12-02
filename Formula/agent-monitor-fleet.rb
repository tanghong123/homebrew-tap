class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.596.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "61b311b4f2dbecb1f14f4d330e1941733bbdc633648901908983f1910b35875b"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "16734ce73b38e7f5f4ea81030a6f9e295f304bced412b6dbf8621d6e94c87796"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "62bb565097f1886e2900e9abfbec38cf5e4ea90a359bd26cbfbc5a9f3f74c12c"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.596.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f439d636ab2eb4db6a997900c4ab000e183fad00d683887390f161a29871e07"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
