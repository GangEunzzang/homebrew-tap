cask "threadline@beta" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "a6423db15484c4828eb69372e59cbee5d4e7ce7cd7786f0d5d01bde573a9bd7a",
         intel: "ce0aad033f6064c149218f2e3f3c882a0f30bd944fb9641ba131648bcbf207c2"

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
