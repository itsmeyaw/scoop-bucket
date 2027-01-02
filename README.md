# Scoop bucket by itsmeyaw

My apps and commands for [Scoop](https://scoop.sh). Add the bucket once:

```powershell
scoop bucket add itsmeyaw https://github.com/itsmeyaw/scoop-bucket
```

| | What it does | System | Install |
|---|---|---|---|
| [Mockaw](#mockaw) | Mocks HTTP APIs on your own computer | Windows 10 or later, x64 | `scoop install itsmeyaw/mockaw` |
| [`mockaw` command](#mockaw) | The same, in the terminal | Windows 10 or later, x64 | `scoop install itsmeyaw/mockaw-cli` |

Scoop compares every download with the SHA-256 checksum in this repository. That shows it is the
file that was released, not that it is harmless.

## Mockaw

[Mockaw on GitHub](https://github.com/itsmeyaw/mockaw). **The first release is pending**, so its
commands do not work yet.

**Installing it this way skips the SmartScreen warning.** Mockaw has no Windows certificate. For a
download from a browser, Windows says so and asks before it runs. Scoop does not mark its downloads,
so Mockaw starts without that question. Windows 11 with Smart App Control on still blocks it.

Quit Mockaw before you update it.

```powershell
scoop update mockaw mockaw-cli
scoop uninstall mockaw
```

## Add an app

Put a script `update/<app>.sh` here that writes the app's files in `bucket/` for its latest release and
prints the version, and add the app to this page. A workflow runs every script once a day.
