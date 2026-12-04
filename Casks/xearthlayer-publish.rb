# Rendered by scripts/homebrew/render-cask.sh from a stable release; do not edit
# the copy in the tap by hand: change pkg/homebrew/xearthlayer-publish.rb.tmpl instead.
cask "xearthlayer-publish" do
  version "0.5.1"
  sha256 "d5547d074c2a5f9675926a1f56e044d30cf17f7fdf8d2d7caaba03a2a29ea607"

  url "https://github.com/samsoir/xearthlayer/releases/download/v#{version}/xearthlayer-publish-v#{version}-arm64-macos.tar.gz"
  name "XEarthLayer Publisher"
  desc "Builds XEarthLayer scenery packages from Ortho4XP output"
  homepage "https://github.com/samsoir/xearthlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "xearthlayer-publish@prerelease"
  depends_on arch: :arm64
  depends_on macos: :monterey

  binary "xearthlayer-publish"

  caveats <<~EOS
    The publishing guide is in
      https://github.com/samsoir/xearthlayer/blob/main/docs/content-publishing.md
  EOS
end
