cask "kwire" do
  version "2.7.1"
  sha256 "4e648422f7b10b8ba05affec04610c8e3884f51fa8ef7b1fd47e5be1c516a6ce"

  # Copied from kwire's (private) release to this public tap's Releases, as Crux's are.
  url "https://github.com/tanghong123/homebrew-tap/releases/download/kwire-#{version}/Kwire_universal.app.tar.gz"
  name "Kwire"
  desc "Desktop app for downloading reading lists from Library Genesis"
  homepage "https://github.com/tanghong123/kwire"

  depends_on macos: :big_sur

  app "Kwire.app"

  zap trash: [
    "~/Library/Application Support/Kwire",
    "~/Library/Application Support/kwire-tui",
  ]
end
