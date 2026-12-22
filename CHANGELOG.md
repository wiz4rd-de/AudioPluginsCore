# Changelog

## v2.0.0 (2026-12-21)

Wechsel auf JUCE 9. Major-Version, weil JUCE 9 API-Brüche mitbringt, die Plugin-Code betreffen
können (siehe [`BREAKING_CHANGES.md`](https://github.com/juce-framework/JUCE/blob/9.0.7/BREAKING_CHANGES.md)
in JUCE).

- JUCE 8.0.15 → **9.0.7**.
- JUCE-LV2-Patch entfernt: JUCE 9 behandelt unverbundene optionale Ports selbst.
- clap-juce-extensions `1a1f724` → `cacbc07` (main, 2026-12-14; testet gegen JUCE 9, markiert den
  Bypass-Parameter als `CLAP_PARAM_IS_BYPASS`).
- Linux braucht für JUCE 9 zusätzlich `libxi-dev` (und `libegl-dev` für `juce_opengl`); die
  Liste steht in `scripts/install-deps.sh` des Templates.

## v1.0.0 (2026-12-20)

Erster Stand, aus AudioPluginsTemplate (`f8557a5`) herausgelöst:

- CMake: `add_template_plugin()`, `template_add_plugin_tests()`, Warnungen, Catch2/CTest/pluginval,
  Quell-Cache, JUCE-LV2-Patch, gepinnte Versionen (JUCE 8.0.15, Catch2 v3.16.1, pluginval v1.0.4).
- `tmpl/`: State-Versionierung, Echtzeit-Helfer.
- `tmpl_test/`: Offline-Renderer, Aliasing-Messung.
- Neu aus VTB3 (`develop`, PR #2): `ScriptedPlayHead` (Host-Transport per Skript),
  `OfflineRenderer::setPlayHead()`, `setBeforeBlockCallback()`, `reprepare()`,
  `getSamplesRendered()`, mit Tests.
