class Renpyfmt < Formula
  desc "An opinionated source code formatter for Ren'Py script."
  homepage "https://github.com/kobaltcore/renpyfmt"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.2.0/renpyfmt-aarch64-apple-darwin.tar.xz"
      sha256 "a90a6ead55d6cd155c0bdc2059220f7ecef2263074f3dab309b810376eb5aa62"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.2.0/renpyfmt-x86_64-apple-darwin.tar.xz"
      sha256 "ce8ceb01e048919bedf688ba14c9a54f393b3bfd9729c8e0fc59cffba4491522"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.2.0/renpyfmt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c671d06bb24bc0167903ba4d145a2dcfaa23bee48d4d1631a23073c93a83e49a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renpyfmt/releases/download/v0.2.0/renpyfmt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "72347d1c74c032fc74d58ae5a7345f2fc356692b5c57eaa2e481394bdc828e49"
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
