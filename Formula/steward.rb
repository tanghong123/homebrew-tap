class Steward < Formula
  desc "Check a dev box against a plan's step headers"
  homepage "https://github.com/tanghong123/homebrew-tap"
  version "0.5.0"

  # Binary-only distribution: the source repository is private; prebuilt binaries ship as release assets on this
  # tap itself.
  on_macos do
    on_arm do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/steward-0.5.0/steward-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "e9e5758eda04362275e6a770f66d776c17c6c8d43436db196893a8bee9727212"
    end
    on_intel do
      url "https://github.com/tanghong123/homebrew-tap/releases/download/steward-0.5.0/steward-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "bd0b5b45a5dec58d88293c9391068192b42ec1953acf177ce4a6d0d166ef23a8"
    end
  end

  def install
    bin.install "steward"
  end

  test do
    assert_match "steward #{version}", shell_output("#{bin}/steward --version")
  end
end
