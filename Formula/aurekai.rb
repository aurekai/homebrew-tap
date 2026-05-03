class Aurekai < Formula
  desc "Operating fabric for intelligent work"
  homepage "https://github.com/aurekai/aurekai"
  url "https://registry.npmjs.org/@aurekai/runtime/-/runtime-0.8.0-alpha.1.tgz"
  sha256 "5dcf11dcef79fea6c40eff76e493a68af7f7dec1be057d3c70b4100dc6c41bbf"
  license "MIT"
  version "0.8.0-alpha.1"

  depends_on "node"

  def install
    libexec.install Dir["package/*"]
    bin.install_symlink libexec/"bin/akai.mjs" => "akai"
    bin.install_symlink libexec/"bin/akai.mjs" => "aurekai"
  end

  test do
    assert_match "Aurekai CLI", shell_output("#{bin}/akai --help")
  end
end