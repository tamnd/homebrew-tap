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
      url "https://github.com/tamnd/zan/releases/download/v0.0.7/zan-aarch64-apple-darwin.tar.gz"
      sha256 "81dc5218ef10b9b8f50b5c0b40bea7aa39a7efdc29cde1ebddf86ea5c5c1653a"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.7/zan-x86_64-apple-darwin.tar.gz"
      sha256 "71170a079a9293ed3efa2f2afa2be02d5d8c8f35ff922d2b6909e9e439b7de2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.7/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b2dc092a4de6370ffcb32aee8094cf3acd66698cd2c83f74296e5ec01b089b90"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.7/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d00024de8135b7d67f1248687782d424e0f83f8ed41451c0292ba14b803c1380"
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
