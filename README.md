# Myphoenixapp

> Elixir application that can be smoothly hot-upgraded with [DeployEx][dye].

To start your Phoenix server:

  * Run `mix setup` to install and setup dependencies
  * Start Phoenix endpoint with `mix phx.server` or inside IEx with `iex -S mix phx.server`

Now you can visit [`localhost:4000`](http://localhost:4000) from your browser.

Ready to run in production? Please [check our deployment guides](https://hexdocs.pm/phoenix/deployment.html).

## Signed releases

`.github/workflows/release.yml` is a worked example of
[signing a monitored-app release for DeployEx][signing-guide]: on a tag push, it builds the
release and uses [`deployex/sign-release`][sign-release] to write `current.json` with the
tarball's sha256 as `checksum`, sign it with this app's own Ed25519 key (the
`RELEASE_SIGNING_KEY` repository secret), and publish the tarball, `current.json` and
`current.json.sig` as a GitHub Release.

Pointing a real DeployEx at this application needs the matching public key, derived from the
same private key `RELEASE_SIGNING_KEY` holds, set as `release_public_key` for `myphoenixapp` in
`deployex.yaml`:

```
hDYBVxyKKS+5jG479kFhgMUfiCue41GW1enhkj826O8=
```

A new key pair is generated, and the public half derived from it, with:

```bash
openssl genpkey -algorithm Ed25519 -out release-signing-key.pem
gh secret set RELEASE_SIGNING_KEY --repo deployex/myphoenixapp < release-signing-key.pem

openssl pkey -in release-signing-key.pem -pubout -outform DER -out release-signing-key.der
tail -c 32 release-signing-key.der | base64
```

[signing-guide]: https://github.com/deployex/deployex/blob/main/guides/docs/yaml/README.md#signing-monitored-app-releases
[sign-release]: https://github.com/deployex/sign-release

## Learn more

  * Official website: https://www.phoenixframework.org/
  * Guides: https://hexdocs.pm/phoenix/overview.html
  * Docs: https://hexdocs.pm/phoenix
  * Forum: https://elixirforum.com/c/phoenix-forum
  * Source: https://github.com/phoenixframework/phoenix

[dye]: https://github.com/deployex/deployex
