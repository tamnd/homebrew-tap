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
      url "https://github.com/tamnd/zan/releases/download/v0.7.0/zan-aarch64-apple-darwin.tar.gz"
      sha256 "f3718939399eb3053f89a2581942d9f7368da6669bf68f429004f9c99b81b4b7"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.7.0/zan-x86_64-apple-darwin.tar.gz"
      sha256 "956c163e33c05150807713537252082acbdaad4ca4ed2277469e071bf6b5c23a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.7.0/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8d343f506f2b7dfbe6eddfb5fabd5c75439740d61021274f2164f83a6ca280c1"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.7.0/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df6bb356e6bb3b0b3ceeb404f61489c2c882f377c5328ab68fa4aca487900943"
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
