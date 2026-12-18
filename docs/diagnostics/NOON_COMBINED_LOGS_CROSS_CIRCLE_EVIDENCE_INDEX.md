# NOON Combined Logs — Cross-Circle Evidence Index

Date recorded: 2026-12-18

## Purpose and scope

This index preserves evidence from the 16-section combined log that is outside the scope of Circle 1 (ImageProvider/ImageStream/ImageCache lifecycle through ImageInfo delivery to the Image widget). It is an evidence-routing aid for later circles, not a conclusion that any later-circle phase is complete.

The 16 sections must not be treated as one continuous session. Preserve their original section boundaries, timestamps, process IDs, and test conditions. Do not deduplicate across distinct PIDs or runs without proving they are copies of the same capture.

## Original source identity

- Uploaded source: `noon-combined-logs.txt`
- Approximate size: 61 MiB (about 63 MB)
- SHA-256: `b91bb0341d295aec85fba8d014e6118e0fb13cafb0d5a0e3197c3829718d323f`
- Sections: 16
- Approximate line count: 406,971

The original uploaded file remains the authoritative raw source. This repository document does not replace or reproduce the raw log.

## Evidence reserved for other circles

### Rendering / paint / rasterization

Source section:
- `image-paint-trace.txt` — 12-14 December, PID 12786.

Observed event families include:
- widget mounted/build
- render attached
- frame pending
- render-paint
- route/paint probes

These events concern the rendering path after the image widget receives its frame. They are outside Circle 1's boundary and should be assessed in the rendering/paint circle. Do not use them to claim that ImageProvider resolution, cache lookup, or ImageInfo delivery succeeded unless a separate Circle 1 event establishes that fact.

Additional rendering timing:
- `image-lifecycle.txt` — 12-14 December, PID 26107; includes raster timing events.
- `noon-picker-trace.txt` — includes `raster-timing-after-image-frame` for the exam template.

Keep these as separate captures. Raster timing is not evidence of ImageProvider decode internals or final display.

### Decoder / Codec / image-data internals

Circle 1 logs do not provide sufficient internal evidence for AssetBundle byte loading, decoder execution, Codec frame production internals, or `instantiateImageCodec` on the ImageProvider path.

The `ARTWORK_EDGE_CODEC_COMPLETE` event family seen in some broad Logcat captures belongs to the separate Home artwork edge-color extraction path. It must not be treated as proof of the ImageProvider's decode/codec path.

Preserve the following captures for decoder/codec analysis, with the path distinction above:
- `noon-image-diagnostics-2044.txt` — 12-16 December, PID 23914.
- `noon-image-diagnostics-2042.txt` — 12-16 December, PID 4865.
- Broad Logcat sections listed below, after filtering to the NOON process and relevant tags.

### Android lifecycle, route, and system-pressure context

These event families may support a later app-lifecycle/system interaction analysis. They must be correlated to the exact run and PID before drawing conclusions:
- `APP_LIFECYCLE` transitions (including hidden/inactive/resumed where present).
- Route push/animation and route snapshot probes.
- `TickerEnabled` / paused state where recorded.
- Android `memory-pressure notification` messages in `noon-test-1.txt` and `noon-test-2.txt`.

A memory-pressure notification alone does not prove that ImageCache evicted a particular entry or caused the observed image delay.

Relevant source sections:
- `route-snapshot-C-logs.txt` — 12-15 December; PIDs 6696 and 10589.
- `route-snapshot-C-all-probe.txt` — 12-15 December; same two PIDs, separate section.
- `noon-route-session.txt` — broad Logcat capture.
- `noon-route-problem-C.txt` — broad Logcat capture.
- `noon-image-diagnostics-2032.txt` — broad Logcat capture.
- `noon_diagnostic_C.txt`
- `noon_diagnostic_D.txt`
- `noon-test-1.txt`
- `noon_diagnostic_C2.txt`
- `noon-test-2.txt`

Broad Logcat sections contain unrelated Android/system noise. Filter by package, PID, and tag; do not attribute every system line to NOON.

### Captures requiring careful session separation

- `image-lifecycle.txt`: PID 26107.
- `image-paint-trace.txt`: PID 12786.
- `noon-image-diagnostics-2042.txt`: PID 4865.
- `noon-image-diagnostics-2044.txt`: PID 23914.
- `route-snapshot-C-logs.txt` and `route-snapshot-C-all-probe.txt`: PIDs 6696 and 10589.
- `noon-background-trace.txt` and `noon-picker-trace.txt`: PID 16877 and a continuous monotonic counter was observed across the two sections; retain as two named source sections unless the test-session relationship is independently confirmed.

The 2042 and 2044 files are distinct runs. Do not combine their event sequences into one timeline.

## Circle 1 boundary reminder

Circle 1 may use lifecycle/route context only where it directly explains ImageState dependency changes, Provider/key changes, stream rebinding, cache state, listener attachment, or ImageInfo delivery. Paint and raster events remain outside Circle 1.

No later-circle conclusion or Circle 1 phase closure is implied by this index.
