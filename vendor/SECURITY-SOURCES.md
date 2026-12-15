# Rust dependency provenance

The workspace uses these local sources to test migration to curve25519-dalek 5.1.0.

- clatter 3.0.0 (MIT), [upstream revision](https://github.com/jmlepisto/clatter/tree/9a8d15c4f80d5911ca0403aa22e0de99ea59df08). The codeload archive SHA-256 is `b51f331cf380269293f6b5d828b528703d6d4cc0b48d65d931b10e0f2f3ed620`. The library subset omits the nested workspace and external test infrastructure.
- crypto_box 0.9.1 (MIT or Apache-2.0), [crate archive](https://static.crates.io/crates/crypto_box/crypto_box-0.9.1.crate). SHA-256 is `16182b4f39a82ec8a6851155cc4c0cda3065bb1db33651726a29e1951de0f009`. The manifest selects curve25519-dalek 5.1.0 in place of 4.

Archive hashes refer to the original downloads. Local formatting follows the repository style. Review compatibility and upstream updates before release.
