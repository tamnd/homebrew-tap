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
      url "https://github.com/tamnd/zan/releases/download/v0.3.0/zan-aarch64-apple-darwin.tar.gz"
      sha256 "3386d9118251ec56a7ab72006323f33f485ac263f1f7a51a5dde3ca92eb8161c"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.3.0/zan-x86_64-apple-darwin.tar.gz"
      sha256 "bb407694e5e5c19dc9b559d701a08714fcfb875d235b1c784f6a13a3e6e07a9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.3.0/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5f3e24152f5ee3ab4ab60ffeb64581eb1629f6ac3354243421dabd0c218e206"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.3.0/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "26ce15fc52a1dcde6ff901107f4105ea03e435b9c5208cc216bab5f6288e3933"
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
