# Farga Development Suite

Shared infrastructure for independent desktop tools by Farga Studios.

[![Build](https://github.com/Farga-Studios/DevelopmentSuite/actions/workflows/build.yml/badge.svg)](https://github.com/Farga-Studios/DevelopmentSuite/actions/workflows/build.yml)

## Components

| Component | Purpose | Status |
| --- | --- | --- |
| Suite.Updater | Signed update metadata, verified downloads, installer handoff and recovery | 0.3.0 · published on NuGet.org |
| Suite.Core | Cross-tool contracts | Planned |
| Suite.UI | Shared design principles | Design System 1.0 |
| Suite.Localization | Language resources | Design contract |
| Suite.Settings | Local preferences | Design contract |
| Suite.Diagnostics | Logging and diagnostics | Planned |

SpriteLab 0.7.0 and MarkdownLab 1.8.0 use Suite.Updater 0.3.0 from NuGet.org. The owner accepted both applications on Windows and approved [Design System 1.0](docs/DESIGN-SYSTEM.md). Public stable-channel validation follows release publication. [Acceptance record and publication procedure](docs/D7-PUBLICACION.md).

## Development

Use the .NET 10 SDK with the .NET 8 and .NET 10 runtimes.

```powershell
dotnet test tests/Suite.Updater.Tests -c Release -f net8.0
dotnet test tests/Suite.Updater.Tests -c Release -f net10.0
dotnet pack src/Suite.Updater -c Release -o packages
```

See [Architecture](docs/ARCHITECTURE.md), [Distribution](docs/DISTRIBUTION.md) and [Package integration](docs/PACKAGES.md).

## License

Original project code: [MIT](LICENSE). Third-party components retain their licenses. Repository publication remains subject to review; no trademark rights are granted.

## Design System 1.0

Visual acceptance passed 15/15 and final acceptance passed 6/6. Windows installation, cancellation and rollback passed for both applications. [Release notes in English and Spanish](docs/RELEASE-design-system-1.0.md).

El propietario aprobó ambas versiones tras comprobar conservación de documentos, proyectos y preferencias. [Resultados D7 y procedimiento de publicación](docs/D7-PUBLICACION.md).
