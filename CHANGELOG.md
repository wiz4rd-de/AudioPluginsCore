# Changelog

## v1.0.0 (2026-12-20)

Erster Stand, aus AudioPluginsTemplate (`f8557a5`) herausgelöst:

- CMake: `add_template_plugin()`, `template_add_plugin_tests()`, Warnungen, Catch2/CTest/pluginval,
  Quell-Cache, JUCE-LV2-Patch, gepinnte Versionen (JUCE 8.0.15, Catch2 v3.16.1, pluginval v1.0.4).
- `tmpl/`: State-Versionierung, Echtzeit-Helfer.
- `tmpl_test/`: Offline-Renderer, Aliasing-Messung.
- Neu aus VTB3 (`develop`, PR #2): `ScriptedPlayHead` (Host-Transport per Skript),
  `OfflineRenderer::setPlayHead()`, `setBeforeBlockCallback()`, `reprepare()`,
  `getSamplesRendered()`, mit Tests.
