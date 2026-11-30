class AgentMonitorFleet < Formula
  desc "Several machines' agent-monitor pages behind one loopback page"
  homepage "https://github.com/tanghong123/claude-replay"
  version "1.585.0"
  license "MIT"
  head "https://github.com/tanghong123/claude-replay.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-monitor-fleet-aarch64-apple-darwin.tar.gz"
      sha256 "e0059b0c657bfacd146e1f530cbb19d9e553dd18c148fd298643b5546fc17dd8"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-monitor-fleet-x86_64-apple-darwin.tar.gz"
      sha256 "009a974e7cded424b5776d08617ebdb486f40ac2ffd68efe626b757ee0b8738d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-monitor-fleet-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3e210e1245cd1ace87f6820ec324401e5548c66433c518d93f14948b8a1d4237"
    end
    on_intel do
      url "https://github.com/tanghong123/claude-replay/releases/download/v1.585.0/agent-monitor-fleet-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8da1addf2626ebe5663099d1e860d90eccb03ebbe79fec7f6ed2b82383b5ccf6"
    end
  end

  def install
    bin.install "agent-monitor-fleet"
  end

  test do
    assert_match "agent-monitor-fleet #{version}", shell_output("#{bin}/agent-monitor-fleet --version")
  end
end
