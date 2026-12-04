# Rendered by scripts/homebrew/render-cask.sh from a stable release; do not edit
# the copy in the tap by hand: change pkg/homebrew/xearthlayer.rb.tmpl instead.
cask "xearthlayer" do
  version "0.5.1"
  sha256 "bb97ec2ba7ab7a9ded18bb1fd1c2bf816b9701d1e0fa66e10bc60714a1d7cb30"

  url "https://github.com/samsoir/xearthlayer/releases/download/v#{version}/xearthlayer-v#{version}-arm64-macos.tar.gz"
  name "XEarthLayer"
  desc "On-demand satellite imagery streaming for X-Plane"
  homepage "https://github.com/samsoir/xearthlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "xearthlayer@prerelease"
  depends_on arch: :arm64
  depends_on cask: "macfuse"
  depends_on macos: :sequoia

  binary "xearthlayer"

  zap trash: [
    "~/Library/Application Support/XEarthLayer",
    "~/Library/Caches/XEarthLayer",
    "~/Library/Logs/XEarthLayer",
  ]

  caveats <<~EOS
    macFUSE (5.3.3 or later, on macOS 15.4 or later) must be turned on once:
    System Settings > General > Login Items & Extensions > File System
    Extensions, switch on "macFUSE (local)". The steps are in
      https://github.com/samsoir/xearthlayer/blob/main/docs/macos.md
    Then run `xearthlayer setup`.
  EOS
end
