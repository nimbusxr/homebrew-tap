# Written by the release of appd 0.1.1: change framework/cli/release.mjs there.
class Appd < Formula
  desc "Framework for applications made of components, on workerd"
  homepage "https://github.com/nimbusxr/appd"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.1/appd_0.1.1_darwin_arm64.tar.gz"
      sha256 "96645080768371f667fe89387fac54a039cc0deb0f6b03764c40627c181fa545"
    end
    on_intel do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.1/appd_0.1.1_darwin_amd64.tar.gz"
      sha256 "6557936ee60acaf14838c9dc32f967ee0dcedd7bc26d8377c7fe76674a121127"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.1/appd_0.1.1_linux_arm64.tar.gz"
      sha256 "c4abf67979764d208ff91ee715ade5a05e5c46d5da47e0375261cc9ea11e53c7"
    end
    on_intel do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.1/appd_0.1.1_linux_amd64.tar.gz"
      sha256 "228b37c0941cef9aee9a80aa023ff0afe8d87e01339010455bddd4c20b44c5b7"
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
