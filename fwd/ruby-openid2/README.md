# 🪪 ruby-openid2 (wrapper)

`ruby-openid2` was a fork of [`ruby-openid`](https://github.com/ruby-openid/ruby-openid).
The fork has been merged back, and `ruby-openid` is the canonical gem again.

From 3.2.0 on, this gem contains no code. It depends on `ruby-openid` and keeps
`require "ruby-openid2"` working.

## Switch to ruby-openid

```console
bundle remove ruby-openid2 && bundle add ruby-openid
```

No code changes are needed: the namespace (`OpenID`) and require paths are the same.

## License

Same as `ruby-openid`: [Ruby](Ruby.md) or [Apache Software License 2.0](Apache%20Software%20License%202.0.md).
