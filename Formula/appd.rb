# Written by the release of appd 0.1.2: change framework/cli/release.mjs there.
class Appd < Formula
  desc "Framework for applications made of components, on workerd"
  homepage "https://github.com/nimbusxr/appd"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.2/appd_0.1.2_darwin_arm64.tar.gz"
      sha256 "5076bd754af5d09f71f41b213d93084e116c7947ffe3dafa4fe5ce299ce6e8f6"
    end
    on_intel do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.2/appd_0.1.2_darwin_amd64.tar.gz"
      sha256 "a630ac2e4d30365f3d6649a4e0dc9dafd441993e5ee276cf1d6fc378982709e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.2/appd_0.1.2_linux_arm64.tar.gz"
      sha256 "30abd239d207661be38f03f89703d4cb07a48046845a1305c23c83e6fdd32d38"
    end
    on_intel do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.2/appd_0.1.2_linux_amd64.tar.gz"
      sha256 "cea9e4865cee87fd8f7889b69a2103fcd864ff21d39867f8e6fa8f84c16ebac4"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"appd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/appd --version")
  end
end
