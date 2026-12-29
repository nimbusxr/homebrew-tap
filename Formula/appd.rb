# Written by the release of appd 0.1.0: change framework/cli/release.mjs there.
class Appd < Formula
  desc "Framework for applications made of components, on workerd"
  homepage "https://github.com/nimbusxr/appd"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.0/appd_0.1.0_darwin_arm64.tar.gz"
      sha256 "73f7181203f448db425cba0fe1cec0673179a89bbb7b78c63507e9ab327b2fc8"
    end
    on_intel do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.0/appd_0.1.0_darwin_amd64.tar.gz"
      sha256 "73236b81c675df33094ae63f701118b274669ff83b9b06ab4ec410f2689dd15c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.0/appd_0.1.0_linux_arm64.tar.gz"
      sha256 "44f2379f8226afbc3f2e9a782b0e4d74a58e84dab0ca629fb1a48c0b69c5ab27"
    end
    on_intel do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.0/appd_0.1.0_linux_amd64.tar.gz"
      sha256 "d8d5cd79f4381dd362538bcbfb8d168db768b9ff6750ae6a2715507032a51253"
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
