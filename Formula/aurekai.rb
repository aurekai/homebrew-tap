class Aurekai < Formula
  desc "Operating fabric for intelligent work"
  homepage "https://github.com/aurekai/aurekai"
  url "https://registry.npmjs.org/@aurekai/runtime/-/runtime-0.8.0-alpha.2.tgz"
  sha256 "1bc6ba74a35da42a9a19573d085acf126b9f68e7c42383643e64179a7e95a6c6"
  license "Apache-2.0"
  version "0.8.0-alpha.2"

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