# Rust toolchain via Homebrew-managed rustup.
#
# Homebrew installs `rustup` keg-only, so its shims (cargo, rustc, rustfmt,
# clippy, ...) live under $(brew --prefix rustup)/bin and are NOT symlinked
# into /opt/homebrew/bin. We put that dir on PATH so the rustup-managed
# toolchain is used. Toolchains themselves are updated with `rustup update`;
# rustup itself is upgraded with `brew upgrade rustup`.
#
# ~/.cargo/bin stays on PATH (added below) for binaries from `cargo install`.
if test "$(uname)" = "Darwin"; then
    if test -d "/opt/homebrew/opt/rustup/bin"; then
        export PATH="/opt/homebrew/opt/rustup/bin:$PATH"
    fi
fi

if test -d "$HOME/.cargo/bin"; then
    export PATH="$HOME/.cargo/bin:$PATH"
fi
