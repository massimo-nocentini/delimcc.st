I am a compaction-safe raw `StackPage` multi-shot template produced by `DelimccVM` (`primitiveSnapshotAndResumeSlice` / `primitiveCaptureCallCCRawSlice`).

`pair` holds `{ oopsArray . metaBytes }`, where every `Oop` slot across the slice's frames lives in `oopsArray` (traced and updated automatically by Spur scavenging and compaction) and per-frame structural descriptors (`flags32`, `numArgs`, `numBelow`, `ipOffset`) live as pure integers in `metaBytes`.

`PartialContinuation>>#value:` resumes me directly onto fresh `StackPage`s via `primitiveResumeRawSlice` without allocating intermediate heap `Context`s. When my contexts are inspected (`#frames`, `#instantiate`, `PartialContinuation>>#stack` or `#context`), I lazily decode `(oopsArray, metaBytes)` into an ordinary `DelimccSliceTemplate` in `cachedTemplate`.
