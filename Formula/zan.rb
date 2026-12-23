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
      url "https://github.com/tamnd/zan/releases/download/v0.0.9/zan-aarch64-apple-darwin.tar.gz"
      sha256 "4908cc5ab806737868de19c98ba9b7fb3abfd392051b646b63af949589e08f6e"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.9/zan-x86_64-apple-darwin.tar.gz"
      sha256 "b1347bb530a635498ef4ca9a2fa8fd1708dd94b512b1b0cfb35abad0ecd21ea2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.9/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "79a705cf3710d7375bda756b81ef151365121343a55e0913f1ecf968c1310afe"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.9/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f9d94e6fd04625b4aeb65ac8c661f8d17e67bb5e065c65a66b83695265674b91"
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
