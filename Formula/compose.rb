class Compose < Formula
  desc "Lightweight native Docker Compose clone for macOS"
  homepage "https://github.com/vikashvikram/compose"
  url "https://github.com/vikashvikram/compose/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "7ecc6776e9e95047ad7066cad0961d01682d0678146d90b1632dbbc101514c75"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on "container"

  def install
    # Compiles from source on install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "main.go"
  end

  test do
    assert_match "macOS Container Compose Tool", shell_output("#{bin}/compose --help")
  end

  def caveats
    <<~EOS
      This tool wraps macOS's native `container` tool, which has been installed as a dependency.
      To initialize and start the background container daemon, run:
        brew services start container
      Or start it on-demand with:
        container system start
    EOS
  end
end
