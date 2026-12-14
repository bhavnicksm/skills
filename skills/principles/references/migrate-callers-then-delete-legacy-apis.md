# Migrate Callers Then Delete Legacy APIs

When replacing an internal API (no external backward-compatibility contract), inventory callers, migrate them, and **delete the old API in the same wave**.

- Do not keep legacy paths or compatibility adapters alive just because internal callers still exist.
- Update tests to the new contract and delete tests that only pin old internals.
