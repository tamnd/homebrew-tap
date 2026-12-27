class Zan < Formula
  desc "Install Lean 4, manage its versions and get Mathlib ready to use"
  homepage "https://zan.tamnd.com"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.2.0/zan-aarch64-apple-darwin.tar.gz"
      sha256 "fd4198c2a763a535403a7c978e867aa7c97bda8cf31e0f7ac53f3e09f347c898"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.2.0/zan-x86_64-apple-darwin.tar.gz"
      sha256 "55a475ebf8b79c743eb502bc3395e0d3b69157a449b02f0d3abbe694b5c9611e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.2.0/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "96d06a0d0bafc67f8abcfe1935969520d70f79698e55aeeb5c3a0740ad70ecf8"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.2.0/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6660f20178f1259e338f2f46d95b3f42a77a82116c6f8baaaef0bf006d1de053"
    end
  end

  conflicts_with "elan-init", because: "both install `lean` and `lake` executables"

  # zan picks its role from the name it runs under.
  PROXIES = %w[zanx lean lake leanc leanmake leanchecker lean-beam lean-beam-mcp].freeze

  def install
    bin.install "zan"
    PROXIES.each { |name| (bin/name).make_link(bin/"zan") }
    generate_completions_from_executable(bin/"zan", "generate-shell-completion")
  end

  def caveats
    <<~EOS
      To start: zan new hello
      To update zan: brew upgrade zan
    EOS
  end

  test do
    assert_match "zan #{version}", shell_output("#{bin}/zan --version")
  end
end
