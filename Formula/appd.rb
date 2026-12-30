# Written by the release of appd 0.1.3: change framework/cli/release.mjs there.
class Appd < Formula
  desc "Framework for applications made of components, on workerd"
  homepage "https://github.com/nimbusxr/appd"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.3/appd_0.1.3_darwin_arm64.tar.gz"
      sha256 "a9cf6fba851a8696ad6e240bee092d44cdb29bc7681707bfece40261c5b4b486"
    end
    on_intel do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.3/appd_0.1.3_darwin_amd64.tar.gz"
      sha256 "e77103251725add58d62d6dc33381ba419ede7cb7450fbde70d166a0a6c0c156"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.3/appd_0.1.3_linux_arm64.tar.gz"
      sha256 "9642366139e585049d8d09eba094865d2ee884640daec80d93780c879cc292a9"
    end
    on_intel do
      url "https://github.com/nimbusxr/appd/releases/download/v0.1.3/appd_0.1.3_linux_amd64.tar.gz"
      sha256 "180be180373b317df2ed7fed51216c6fcf27a7b5d39c47a089b645f6da4a750f"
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
