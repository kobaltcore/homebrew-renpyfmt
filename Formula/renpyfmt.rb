class Renpyfmt < Formula
  desc "An opinionated source code formatter for Ren'Py script."
  homepage "https://github.com/kobaltcore/renpyfmt"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.1.1/renpyfmt-aarch64-apple-darwin.tar.xz"
      sha256 "0c2b3a0f5eacc67407979a6b6a1eafa7988797dfcea4809617ef1b7349a43d66"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.1.1/renpyfmt-x86_64-apple-darwin.tar.xz"
      sha256 "6701f81be34ebed08293181c252800c8f6f8da498e2f7a33bd0f46a2790df28f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.1.1/renpyfmt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0398ee76319d6a0bd68d2b9533a4933a8ad1ca26c486dd991916931d17cfb361"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.1.1/renpyfmt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6960ba140e314dd81c32053ac005e1b0071cc0bfff7c76873b2be8b8b386557e"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    bin.install "renpyfmt" if OS.mac? && Hardware::CPU.arm?
    bin.install "renpyfmt" if OS.mac? && Hardware::CPU.intel?
    bin.install "renpyfmt" if OS.linux? && Hardware::CPU.arm?
    bin.install "renpyfmt" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
