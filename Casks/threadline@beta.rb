cask "threadline@beta" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "193f748fcd340880849aae5209447196cb21175c5d1fc5f06cadab0631acda77",
         intel: "2282ee140673a5273260f8bab7182ec4340742d0f0792ec7af41cbc8ea4e9754"

  url "https://github.com/GangEunzzang/threadline/releases/download/v#{version}/Threadline_#{version}_#{arch}.dmg"
  name "Threadline Beta"
  desc "Trace each feature from spec to shipped code with AI coding agents"
  homepage "https://github.com/GangEunzzang/threadline"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:[.-][\w.]+)?)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "threadline"
  depends_on macos: :monterey

  app "Threadline.app"

  zap trash: [
    "~/Library/Application Support/dev.threadline",
    "~/Library/Application Support/dev.threadline.app",
    "~/Library/Caches/dev.threadline.app",
    "~/Library/WebKit/dev.threadline.app",
  ]
end
