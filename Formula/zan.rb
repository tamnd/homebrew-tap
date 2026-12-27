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
      url "https://github.com/tamnd/zan/releases/download/v0.0.13/zan-aarch64-apple-darwin.tar.gz"
      sha256 "1d8f289b18f80f71e727b1e753898b45db8061d44bc82fb4ea6e9e34e010df1c"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.13/zan-x86_64-apple-darwin.tar.gz"
      sha256 "eb01f598f07b0ac3858e62d33174e7601280f5fe6da2888a7bbeb937498b1171"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.13/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2fd62efd93d215d48d1c64d358891e71c9004f7d2bb4fc2aac64ef08b1b71d98"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.13/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f6c170db54b677dd625f709629b479b24b06244cc97c16695daeb0240a72a867"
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
