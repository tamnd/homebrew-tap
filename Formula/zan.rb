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
      url "https://github.com/tamnd/zan/releases/download/v0.0.10/zan-aarch64-apple-darwin.tar.gz"
      sha256 "bd4b6467ad446f12fbf3732835cd6b0e53c5b9f2aba6c6a7d703ec8871da6b16"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.10/zan-x86_64-apple-darwin.tar.gz"
      sha256 "1d66772fed8860796936ec4a48d7a2716fe694f6f8367488bb84d6dcfbc771ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.10/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "076d9eec0154bc304e6446688cf686cc502f91f528e3607ebecba926551f5fc1"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.10/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "52608ad047acd32b9a451f8f786e849967522ce9d25b6f0a0d09692fe580f491"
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
