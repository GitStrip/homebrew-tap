cask "gitstrip" do
  version "2.5.11"
  sha256 "33e09549d59c6781981ef420aa8695ef2d45c12d40859e051d6d4ab713755859"

  url "https://github.com/GitStrip/gitstrip/releases/download/v#{version}/GitStrip-#{version}.dmg"
  name "GitStrip"
  desc "Checks coding tests and repositories for git hooks and code that runs by itself"
  homepage "https://gitstrip.github.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "GitStrip.app"
  binary "#{appdir}/GitStrip.app/Contents/MacOS/gitstrip-scan"

  # Evidence records and held files live in Application Support: --zap deletes them too.
  zap trash: [
    "~/Library/Application Support/GitStrip",
    "~/Library/Caches/com.district5.gitstrip",
    "~/Library/HTTPStorages/com.district5.gitstrip",
    "~/Library/Preferences/com.district5.gitstrip.plist",
  ]
end
