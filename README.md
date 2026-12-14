# AI Usage Meter installer

Installer and automatic updates for [AI Usage Meter](https://github.com/pmillsaps/ai-usage-meter), a Windows tray app that shows Claude Code, Codex and other AI usage limits. The app's source code is in that repository; this one packages it with [Velopack](https://velopack.io).

## Install

1. Download **AIUsageMeter-win-Setup.exe** from the [latest release](https://github.com/pmillsaps/ai-usage-meter-installer/releases/latest).
2. Run it. It installs for your user only, needs no admin rights and no separate .NET install, and starts the app.

The installer isn't code-signed yet, so Windows SmartScreen may warn about an unknown publisher. Choose **More info > Run anyway** if you trust this repository.

To start it with Windows, right-click the usage strip and choose **Start with Windows**. To uninstall, use Windows Settings > Apps. Your settings stay in `%USERPROFILE%\.ai-usage-meter`.

## Updates

The installed app checks this repository's releases shortly after it starts and then every 6 hours. When there is a new version, it asks first: a Windows notification and an **Install** button in its panel. Nothing is downloaded until you choose to install. You can also choose **Check for updates** in the right-click menu.

To update without being asked, right-click the strip and choose **Updates > Install without asking**, or use **Settings > General**. The app then downloads new versions in the background and restarts into them when none of its windows are open.

## Publish a new version

1. Push the changes to `pmillsaps/ai-usage-meter`.
2. Here, open **Actions > Release > Run workflow** and enter a higher version number. Or:

```powershell
gh workflow run release.yml --repo pmillsaps/ai-usage-meter-installer -f version=1.2.0
```

The workflow runs the tests, builds the installer and a small delta update, and publishes the release. Installed copies pick it up by themselves.

To build locally without publishing:

```powershell
./build.ps1 -Version 1.2.0 -Source ..\AU_Usage_Meter
```

## License

[MIT](LICENSE)
