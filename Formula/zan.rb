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
      url "https://github.com/tamnd/zan/releases/download/v0.6.0/zan-aarch64-apple-darwin.tar.gz"
      sha256 "9d078611bdad19c1e0879f0ce70581ee72a190af05f68d585b730fa530d49d6f"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.6.0/zan-x86_64-apple-darwin.tar.gz"
      sha256 "a167a1cf46bf08a02abf68ab6882db1f2238a66deaad4913095619855af764cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.6.0/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "00fce0d869b3aa626e7d2662e027a7ae4f737603bcec79bf948d73dca26523fb"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.6.0/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "763af325edd7b0498ab12bb0b015498d27bb304c31c3d489bb3c610b5c6c6542"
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
