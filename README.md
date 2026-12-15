# log

Pure-Crush structured logger (needs only io.print, to write log lines): levels, automatic secret redaction, text / JSON / crush-diagnostics NDJSON output.

## Use

Add it to your `capsule.toml`:

```toml
[[dependencies]]
name = "log"
git  = "https://github.com/nixpt/log-crush"
tag  = "v0.1.1"
```

then `import log` in your program. `log_emit` and the level helpers print each line, so
the program needs the `io.print` capability (`--cap io.print`); `log_format` alone does not print.

## Tests

The tests are in `tests/`; run them with `crush run` (see the files there).

Part of the Crush capsule libraries, listed in the [capsules](https://github.com/nixpt/capsules) index.

## License

Licensed under either of [MIT](LICENSE-MIT) or [Apache License 2.0](LICENSE-APACHE) at
your option.
