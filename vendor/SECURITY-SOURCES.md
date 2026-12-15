# Rust dependency provenance

The workspace uses these local sources to test migration to curve25519-dalek 5.1.0.

- clatter 3.0.0 (MIT), [upstream revision](https://github.com/jmlepisto/clatter/tree/9a8d15c4f80d5911ca0403aa22e0de99ea59df08). The codeload archive SHA-256 is `b51f331cf380269293f6b5d828b528703d6d4cc0b48d65d931b10e0f2f3ed620`. The library subset omits the nested workspace and external test infrastructure.
- crypto_box 0.9.1 (MIT or Apache-2.0), [crate archive](https://static.crates.io/crates/crypto_box/crypto_box-0.9.1.crate). SHA-256 is `16182b4f39a82ec8a6851155cc4c0cda3065bb1db33651726a29e1951de0f009`. The manifest selects curve25519-dalek 5.1.0 in place of 4.

Archive hashes refer to the original downloads. Local formatting follows the repository style. Review compatibility and upstream updates before release.

## Additional Cargo patches

Original crates.io archive SHA-256 values follow. Licenses are included in each directory.

- keyring 3.6.3 (`eebcc3aff044e5944a8fbaf69eb277d11986064cba30c468730e8b9909fb551c`) uses secret-service and zbus 6 with the corresponding default runtime feature. No storage logic changed.
- i18n-config 0.4.8 (`3e06b90c8a0d252e203c94344b21e35a30f3a3a85dc7db5af8f8df9f3e0c63ef`) uses toml 0.9 for deserialization and explicit Crate lifetimes.

Retire patches when compatible upstream versions provide these migrations. Verify desktop keyring integration in an isolated session before deployment.
