# Custom Framing Area (0.5.11-custom)

This source tree is based on the upstream Cam Subject Tracker v0.5.10 release.

## Feature

The Tracking panel now has **Custom framing area** controls. Select Area enables a drag-selection overlay on the live preview; Reset restores the full camera frame. The selection is used as the maximum wide framing boundary. Tracking can still pan and zoom inward, but the crop is constrained to the selected boundary. The crop is rendered at 16:9 to avoid letterboxing caused by the custom crop. The selection is stored in the existing per-camera input settings and in the worker control file.

## Build status

This package has not been compiled or installer-tested in this environment. The upstream project explicitly requires Windows x64, MSVC, and its pinned Qt 6.5.3 toolchain; this environment is Linux and does not have that toolchain. Do not treat this ZIP as an installer.

## Build on Windows

Use a Windows x64 MSVC Developer PowerShell with the prerequisites described in README.md. Then run:

```powershell
./scripts/bootstrap.ps1
./build.cmd
./scripts/package.ps1
./tests/installer-lifecycle.ps1
```

The resulting MSI is expected at `out/Cam Subject Tracker Setup.msi`. The repository's existing `.github/workflows/windows-build.yml` can also build the MSI on GitHub Actions when this source is pushed to a repository and the workflow is run manually.

## Safety

Keep the official v0.5.10 installer available as a rollback option. Install this custom build only after the Windows build and installer lifecycle checks pass.
