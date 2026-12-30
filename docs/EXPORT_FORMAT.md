# CCSave2 export format requirements

Default output filename: `place <place ID> <Place name>.rbxl` (sanitized for filesystem safety).

For server-side Script placeholders, source text must be:

```lua
-- Saved by CCSave Instance https://<scrubbed-url-domain>/qckHumfRSQ
-- [FilteringEnabled] Server Scripts are IMPOSSIBLE to save
```

For client-side scripts when decompilation is disabled:

```lua
-- Saved by CCSave Instance https://<scrubbed-url-domain>/qckHumfRSQ
-- Script decompilation was turned off
```

For accessible client-side scripts when decompilation is enabled, prepend the credit line to the retrieved source. If source is inaccessible, explicitly report it as unavailable rather than fabricate code.

`src/ExportMetadata.luau` implements these formatting helpers, but **the current UI is an adapter to an external saveinstance exporter**. The helpers are not yet wired into its serialization pipeline. An external exporter may choose its own filename, script content, and output format. Merely setting a filename in the UI cannot guarantee `.rbxl` output; some exporters only support `.rbxlx`.
