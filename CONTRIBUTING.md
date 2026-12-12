# Contributing

## Proposing a change

Keep the scope of a pull request to one change. Explain the user-visible change
it adds or fixes and how you checked it, following the pull request template,
and update the README and documentation when behavior or setup changes.

## Branch naming

Use `type/<kebab-desc>` for branch names, with a type of `feat`, `fix`, `docs`,
`refactor`, `test`, or `chore`, for example `feat/plugin-scaffold`.

## Commit messages

Write the subject as one English sentence in the first person and past tense,
such as `Added the plugin scaffold` or `Fixed module loading`. No `type(scope):`
prefix and no full stop at the end. Keep the subject under 72 characters and
write no body: the subject is the whole message. Use the same style for pull
request titles.

## Validation

Run `make check` before opening a pull request; CI runs the same target:

```sh
make check
```

It checks the Lua 5.1 syntax, runs the action scenarios, and verifies the
Markdown formatting. In the pull request's Verification section, mark each check
only if it passed. If a check fails, leave it unchecked and report the result.

## Setup

Install Docker. The project currently uses only the Lua standard library.
