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
release and uses [`deployex/current-json`][current-json] to write `current.json`, sign it
with this app's own Ed25519 key (the `RELEASE_SIGNING_KEY` repository secret), and publish
the tarball, `current.json` and `current.json.sig` as a GitHub Release.

What is signed says which release it is, where it belongs and when it was signed:

```json
{
  "app": "myphoenixapp",
  "env": "local",
  "version": "0.6.4",
  "checksum": "<the sha256 of the tarball>",
  "signed_at": 1796000000,
  "pre_commands": [],
  "hot_upgrade_config_change": true
}
```

`hot_upgrade_config_change` is set on every release, not conditionally: this app keeps
`cache_static_manifest` (`mix assets.deploy` runs `phx.digest`), and that manifest is cached
in memory - a hot upgrade never reloads it on its own. See "Phoenix applications" in
[DeployEx's hot-upgrades guide][hot-upgrades-guide].

DeployEx refuses it unless `app` is the name of this application in its `deployex.yaml`,
`env` is its `account_name`, the tarball it downloads has that `checksum`, and `signed_at`
is not older than the release it deployed last. The workflow sets the first two as
`DEPLOYEX_APP` and `DEPLOYEX_ENV`: change `DEPLOYEX_ENV` to the `account_name` of the
DeployEx that deploys the release. It also runs one release at a time, since releases have
to be signed in the order they are published.

Pointing a real DeployEx at this application needs the public half of the key
`RELEASE_SIGNING_KEY` holds, as `release_public_key` in `deployex.yaml`. The current key's
public half is:

```
hDYBVxyKKS+5jG479kFhgMUfiCue41GW1enhkj826O8=
```

A new key pair is generated, and `RELEASE_SIGNING_KEY` replaced, with:

```bash
openssl genpkey -algorithm Ed25519 -out release-signing-key.pem
gh secret set RELEASE_SIGNING_KEY --repo deployex/myphoenixapp < release-signing-key.pem
```

`release_public_key` takes the PEM as it is, or the 32 bytes of the key in base64,
derived from it with:

```bash
openssl pkey -in release-signing-key.pem -pubout
openssl pkey -in release-signing-key.pem -pubout -outform DER | tail -c 32 | base64
```

[signing-guide]: https://github.com/deployex/deployex/blob/main/guides/docs/yaml/README.md#signing-monitored-app-releases
[current-json]: https://github.com/deployex/current-json
[hot-upgrades-guide]: https://github.com/deployex/deployex/blob/main/guides/docs/hot-upgrades/README.md#phoenix-applications

## Learn more

  * Official website: https://www.phoenixframework.org/
  * Guides: https://hexdocs.pm/phoenix/overview.html
  * Docs: https://hexdocs.pm/phoenix
  * Forum: https://elixirforum.com/c/phoenix-forum
  * Source: https://github.com/phoenixframework/phoenix

[dye]: https://github.com/deployex/deployex
