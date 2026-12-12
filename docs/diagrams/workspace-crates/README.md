# Cargo workspace crates and their dependencies

This dark overview uses [`Cargo.toml`](https://github.com/zachshallbetter/reflective-rust/blob/777309876b2ac65332957ec139bd63b8480143cc/Cargo.toml)
at `777309876b2ac65332957ec139bd63b8480143cc`.

Regenerate it from an isolated checkout with [Projections v0.5.0](https://github.com/githubnext/projections/releases/tag/v0.5.0).

```sh
sh docs/diagrams/workspace-crates/render.sh 777309876b2ac65332957ec139bd63b8480143cc
```

The overview shows the nine local crates and links between them. Labels omit the shared `reflective-rust-` prefix.

When the source graph changes, render the new revision and update the source link.
