cask "gitstrip" do
  version "2.4.0"
  sha256 "b6dcdb2f3e3aaec6aeebac6c4927dd2b9e35175c8ddc9bd1d0159213410af869"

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
