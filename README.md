# CCSave2

CCSave2 is a work-in-progress Roblox map export project.

## Important: whole-map coverage

A client-side executor cannot guarantee a complete map when Roblox StreamingEnabled leaves regions unloaded or the server does not replicate objects. The exporter must report incomplete or unverifiable coverage rather than claiming a successful full-map save.

## Planned modules

- Instance inventory and serializer
- Terrain capture
- Streaming diagnostics
- Export validation and logs
- Settings and progress UI

The project is not yet a working exporter. Upstream project code must be reviewed for license compliance before reuse.
