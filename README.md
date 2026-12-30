# CCSave2

Experimental executor-side export controller for **authorized** Roblox place archiving.

## Status

**Early prototype, not a verified whole-map saver.** The initial UI invokes an existing compatible `saveinstance` implementation. It does not include its own serializer, decompiler, terrain voxel encoder, or file writer. It does not download unreviewed scripts.

### How to use

Load `src/Main.luau` in an executor after installing a trusted, compatible `saveinstance` function. The script expects either a global `saveinstance` or `getgenv().saveinstance`. Compatibility varies by executor and exporter; the `SaveTerrain` option may not be supported by every implementation.

### Completeness warning

A client can only export objects and terrain data it can access. `RequestStreamAroundAsync` requests content near a position, **not the whole world**. Server-only objects, non-replicated scripts and distant unloaded regions may be missing. Never interpret a successful exporter return as proof of a complete map.

### Roadmap

- Pluggable exporter interface with capability detection
- Streaming coverage checklist and region-by-region progress
- Terrain/union/mesh regression test fixtures
- Output verification and missing-content manifest
- Cancel support and more accessible UI

Use only for content you own or have permission to archive. Respect upstream licenses and credits if integrating third-party code.
