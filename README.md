# repo-example-tfvars-gcp

A [Terramate](https://terramate.io/) and [OpenTofu](https://opentofu.org/) repository that runs
[shipmate](https://github.com/ship-iac/shipmate) on Google Cloud: a `gcs` backend and GitHub's
OIDC token through Workload Identity Federation, with no key and no Google Cloud action in the
workflow. The setup is described in shipmate's
[`docs/gcp.md`](https://github.com/ship-iac/shipmate/blob/main/docs/gcp.md).

The layout is `tf_vars`: each stack directory runs once per environment, and the environment's
`vars` in [`.github/shipmate-config.yml`](.github/shipmate-config.yml) tell the runs apart.

| Stack | After | Environments | Manages |
| --- | --- | --- | --- |
| `stacks/dns` | | `dev`, `stage` | one `random_pet`, one object in a sandbox bucket |
| `stacks/platform` | `dns` | `dev`, `stage` | the same |
| `stacks/app` | `platform` | `dev`, `stage` | the same |

`stage` applies after `dev`. State is at `<env>/stacks/<stack>/` in a bucket of its own,
objects are at `repo-example-tfvars-gcp/<env>/stacks/<stack>.txt` in a sandbox bucket.

## Do not copy these

- **The engine reference `@main`.** This repository runs the engine's current `main`, so that a
  change meets Google Cloud before a release. A repository with credentials that matter pins a
  release by commit SHA, as
  [`docs/getting-started.md`](https://github.com/ship-iac/shipmate/blob/main/docs/getting-started.md)
  shows. `shipmate doctor` warns about the branch reference on every plan.
- **One pair of service accounts for both environments.** Nothing separates `dev` from `stage`
  here. Give each environment an identity of its own where one must not reach the other.

## Change a stack

Edit `stacks/root.tm.hcl` or a stack's `stack.tm.hcl`, never a generated `_*.tf` file, then:

```bash
terramate fmt
terramate generate
```

Raising `global.version` changes every stack in both environments.

## Run one stack by hand

It needs Google credentials that can read the state bucket and the sandbox bucket, such as
`gcloud auth application-default login`, and a stack that already has state:

```bash
cd stacks/dns
export TF_VAR_env=dev
tofu init -input=false
tofu plan -input=false -lock=false
```

## License

Apache License 2.0, see [LICENSE](LICENSE). Not affiliated with Google, Terramate, HashiCorp or
the OpenTofu project.
