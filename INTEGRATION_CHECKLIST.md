# Integration checklist

## Phase 1 — establish upstream base
- [ ] Fork `appdevforall/CodeOnTheGo`
- [ ] Checkout `e4530964e425c81a6fd1ec251bc4df206b9efeab`
- [ ] Record all submodules and bundled dependency licenses
- [ ] Build upstream unchanged first

## Phase 2 — PoraBuilder identity
- [ ] Add PoraBuilder application label and icon
- [ ] Choose a unique application ID after checking signing/update implications
- [ ] Keep About > Open-source licenses and attribution
- [ ] Keep GPL-3.0 source distribution workflow

## Phase 3 — RAM-aware Build profile
- [ ] Add RAM profile selector: Auto / 4 GB / 6 GB / 8 GB / 12 GB+
- [ ] For 8 GB, apply `profiles/ram-8gb/gradle.properties` to generated projects
- [ ] Detect low available memory before starting Gradle
- [ ] Run one build at a time
- [ ] Stop build gracefully on thermal or memory pressure
- [ ] Keep per-project Gradle/AGP compatibility; do not force a universal toolchain version

## Phase 4 — device validation
- [ ] ARM64 device test
- [ ] Small Kotlin/Java project
- [ ] Jetpack Compose project
- [ ] XML/resources project
- [ ] Offline rebuild after dependencies are cached
- [ ] Verify APK install/export
- [ ] Measure peak memory, build duration, and thermal throttling
