# README and script headers inside exported places

Open an exported place in Roblox Studio, then run `studio/PostprocessExport.luau` from the **Studio Command Bar** and save the place again. This creates a disabled root-level `Script` named `README` and inserts headers into accessible script sources.

This is **not yet automatic in the executor export**. It is a separate Studio post-processing step. The script does not pretend to know how long an earlier decompilation took: it uses `unavailable` for timing. It preserves nonempty server Script source instead of overwriting it. Empty server Script sources receive the FilteringEnabled warning. Existing CCSave headers are not duplicated.

Roblox Explorer ordering is controlled by Studio, so the README may not display exactly between MaterialService and ReplicatedFirst. This process does not fix missing streamed map regions or frozen exports.
