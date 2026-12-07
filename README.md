# HCL for Orca

Syntax highlighting for Terraform and OpenTofu® files in [Orca](https://orca.dev), and for every other HCL file.

Orca shows `.tofu` files as plain text. This plugin colours them, along with `.tf`, `.tfvars`, test files, lock files and CLI config, using the TextMate grammars HashiCorp publishes in [hashicorp/syntax](https://github.com/hashicorp/syntax).

[Open in Orca](https://orca.dev/plugins/jxd-ltd.hcl?catalog=community)

![An OpenTofu file in Orca with the terraform, required_providers and encryption blocks highlighted](images/screenshot-encryption.png)

## What it highlights

| Files | Grammar |
| --- | --- |
| `.tf`, `.tofu`, `.tfvars`, `.tfbackend` | Terraform |
| `.hcl`, which covers `.terraform.lock.hcl`, `.tftest.hcl`, `.tofutest.hcl`, `.tfmock.hcl`, `.tfquery.hcl`, Packer's `.pkr.hcl` and Terragrunt's `terragrunt.hcl` | HCL |
| `.terraformrc`, `terraform.rc`, `.tofurc`, `tofu.rc` | HCL |

Blocks, strings, interpolation, heredocs, template directives, `for` expressions and comments all get their own colours. JSON files such as `.tf.json`, `.tofu.json` and `.tfstate` stay with Orca's JSON support.

## Install

Use the [Open in Orca](https://orca.dev/plugins/jxd-ltd.hcl?catalog=community) link, or run:

```sh
orca plugin install jxd-ltd.hcl --catalog community
```

The plugin is content only. It runs no code, so Orca installs it without asking for any access. It needs Orca 1.4.246 or later.

## Credits

The grammars are `terraform.tmGrammar.json` and `hcl.tmGrammar.json` from [hashicorp/syntax](https://github.com/hashicorp/syntax), unchanged. The language configuration comes from [hashicorp/vscode-terraform](https://github.com/hashicorp/vscode-terraform). We trimmed it to the settings Orca reads, wrote its pairs in the form Orca expects, and dropped auto-closing for `'`, because HCL has no single-quoted strings. HashiCorp's licence files are in [`syntaxes/`](syntaxes).

Every Monday a workflow compares the grammars with hashicorp/syntax. When they change, it pushes the new files to a branch and opens an issue.

## Licence

[MPL-2.0](LICENSE), the same licence as HashiCorp's grammars.

Terraform is a trademark of HashiCorp, Inc. OpenTofu® is a registered trademark of LF Projects, LLC. This plugin is not made or endorsed by either.

Made by [JXD](https://jxd.dev/tools/orca-hcl/), a London software consultancy.
