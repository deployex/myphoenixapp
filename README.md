# Myphoenixapp

> Elixir application that can be smoothly hot-upgraded with [DeployEx][dye].

To start your Phoenix server:

  * Run `mix setup` to install and setup dependencies
  * Start Phoenix endpoint with `mix phx.server` or inside IEx with `iex -S mix phx.server`

Now you can visit [`localhost:4000`](http://localhost:4000) from your browser.

Ready to run in production? Please [check our deployment guides](https://hexdocs.pm/phoenix/deployment.html).

## Signed releases

`.github/workflows/release.yml` and `scripts/sign_release.sh` are a worked example of
[signing a monitored-app release for DeployEx][signing-guide]: on a tag push, it builds the
release, writes `current.json` with the tarball's sha256 as `checksum`, signs it with this
app's own Ed25519 key (the `RELEASE_SIGNING_KEY` repository secret), and publishes the
tarball, `current.json` and `current.json.sig` as a GitHub Release.

To try the same signing step locally, against a throwaway key:

```bash
openssl genpkey -algorithm Ed25519 -out /tmp/test-key.pem
MIX_ENV=prod mix release
scripts/sign_release.sh 0.6.1 _build/prod/myphoenixapp-0.6.1.tar.gz /tmp/test-key.pem /tmp/signed
cat /tmp/signed/current.json
```

Pointing a real DeployEx at this application with `release_public_key` set in `deployex.yaml`
needs the matching public key, derived from the same private key `RELEASE_SIGNING_KEY` holds:

```bash
openssl pkey -in release-signing-key.pem -pubout -outform DER -out release-signing-key.der
tail -c 32 release-signing-key.der | base64
```

[signing-guide]: https://github.com/deployex/deployex/blob/main/guides/docs/yaml/README.md#signing-monitored-app-releases

## Learn more

  * Official website: https://www.phoenixframework.org/
  * Guides: https://hexdocs.pm/phoenix/overview.html
  * Docs: https://hexdocs.pm/phoenix
  * Forum: https://elixirforum.com/c/phoenix-forum
  * Source: https://github.com/phoenixframework/phoenix

[dye]: https://github.com/deployex/deployex
