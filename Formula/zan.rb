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
      url "https://github.com/tamnd/zan/releases/download/v0.0.6/zan-aarch64-apple-darwin.tar.gz"
      sha256 "8a03da8a0980402773ae5d8f7158b777896f6262c2b4ea8dc0c68d67f96151d0"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.6/zan-x86_64-apple-darwin.tar.gz"
      sha256 "daaeacecf6a1c31a3a9182f341249016208ea72e4593faae4bfe55fd9794fb8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.6/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ae9faa6c91845777efa1f142234d126f8a7b81a6e19961ec4f83c2c652aef193"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.6/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "057fd95cae07a83ebd1a6439a5311032123e7d1861e9639dec3e11643587d0ac"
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
