<!-- SPDX-License-Identifier: CC0-1.0 -->

# Contributing Guidelines

The maintainers of `ghasum` welcome contributions and corrections. This includes
improvements to the documentation or code base, tests, bug fixes, and
implementations of new features. We recommend you open an issue before making
any substantial changes so you can be sure your work won't be rejected. But for
small changes, such as fixing a typo, you can open a Pull Request directly.

If you decide to make a contribution, please use the following workflow:

- Fork the repository.
- Create a new branch from the latest `main`.
- Make your changes on the new branch.
- Commit to the new branch and push the commit(s).
- Open a Pull Request against `main`.

## Prerequisites

To be able to contribute you need the following tooling:

- [git];
- [Go] v1.27.0 or later;
- (Recommended) a code editor with [EditorConfig] support;

## Tasks

This project uses a custom Go-based task runner to run common tasks. To get
started run:

```shell
go run tasks.go
```

We recommend configuring the following command alias:

```shell
alias gask='go run tasks.go'
```

## AI Use Policy

This project accepts contributions made with the *help* of AI, but not by AI.
The decision whether this is the case is at the discretion of the maintainers.

All contributions made with the help of AI should include an `Assisted-by` tag
at the end of the commit message. For example:

```text
Assisted-by: Claude Sonnet 4.6
```

The tag's value should include at least the model version and may include an
agent name in parentheses.

An AI tool *must* not be the commit author or listed in a `Co-authored-by` tag.

[editorconfig]: https://editorconfig.org/
[git]: https://git-scm.com/
[go]: https://go.dev/
