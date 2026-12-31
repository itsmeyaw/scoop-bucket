# Scoop bucket for Mockaw

[Mockaw](https://github.com/itsmeyaw/mockaw) mocks HTTP APIs on your own computer.

**The first release is pending**, so these commands do not work yet.

```powershell
scoop bucket add mockaw https://github.com/itsmeyaw/scoop-bucket
scoop install mockaw/mockaw        # the desktop app, Windows 10 or later, x64
scoop install mockaw/mockaw-cli    # the mockaw command
```

## Installing this way skips the SmartScreen warning

Mockaw has no Windows certificate. For a download from a browser, Windows says so and asks before it
runs. Scoop does not mark its downloads, so **Mockaw starts without that question**. Windows 11 with
Smart App Control on still blocks it.

Scoop does compare every download with the SHA-256 checksum in this repository. That shows it is
the file we released, not that it is harmless.

## Update and remove

Quit Mockaw before you update it.

```powershell
scoop update mockaw mockaw-cli
scoop uninstall mockaw
```

`update.sh` writes both manifests. A workflow runs it once a day for the latest release.
