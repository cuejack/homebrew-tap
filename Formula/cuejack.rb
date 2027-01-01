class Cuejack < Formula
  desc "Lets one coding agent give work to another"
  homepage "https://github.com/cuejack/cuejack"
  version "27.101.1-beta"
  license "Apache-2.0"

  depends_on :linux

  if Hardware::CPU.arm?
    url "https://github.com/cuejack/cuejack/releases/download/v#{version}/cuejack-#{version}-linux-arm64.tar.gz"
    sha256 "3488f6a7f8bc1f125dd1e46978a38ceae40c7919a10803f24086f27afb5e6be6"
  else
    url "https://github.com/cuejack/cuejack/releases/download/v#{version}/cuejack-#{version}-linux-amd64.tar.gz"
    sha256 "2399f2b2bd750ffcaa17896176192726021e80465477ad4bf39bf86b4829315b"
  end

  def install
    bin.install "cuejack"
    prefix.install "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      After the installation, run:
        cuejack setup
      After brew uninstall, a running Cuejack service takes out its plugins and
      itself in about 2 minutes. If it does not run, run this first:
        cuejack setup --remove
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/cuejack --version").strip
  end
end
