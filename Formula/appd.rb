# Written by the release of appd 0.1.4: change framework/cli/release.mjs there.
class Appd < Formula
  desc "Framework for applications made of components, on workerd"
  homepage "https://github.com/nimbusxr/appd"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.4/appd_0.1.4_darwin_arm64.tar.gz"
      sha256 "60956393e95f73c249cf6a32266d9069e66ba4161059ed003722a74c2445999d"
    end
    on_intel do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.4/appd_0.1.4_darwin_amd64.tar.gz"
      sha256 "1842820f1cfefe960fd77868580bcc51d4a747848fbdbfb44c65f991a1d412b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.4/appd_0.1.4_linux_arm64.tar.gz"
      sha256 "423d361be44e226888cc7b53f6b8bef90cad41f4fa1fe9b238523276affa8799"
    end
    on_intel do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.4/appd_0.1.4_linux_amd64.tar.gz"
      sha256 "3a9a24b4a716cb136cd587f2dfaa21c9eda72612dd8d605f4ea592a1c740c803"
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
