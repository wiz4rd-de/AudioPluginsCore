# Patches for third-party dependencies

Applied automatically by `template_fetch_git(... PATCHES ...)` right after cloning. The checkout in
`.cache/deps/` carries a hash of the patches in its name, so editing a patch gives a fresh checkout.

Keep this list short and drop a patch as soon as the pinned upstream version contains the fix.

| Patch | Dependency | Why |
|---|---|---|
| _(none)_ | | |

## Dropped

- `juce-lv2-optional-ports.patch` (JUCE 8.0.15, removed in core v2.0.0): JUCE declared the audio
  ports of non-main buses as `lv2:connectionOptional` but read them without a null check, so a host
  that left a sidechain port unconnected (pluginval's LV2 host does) crashed the plugin. JUCE 9
  fixed this upstream: `juce_audio_plugin_client_LV2.cpp` clears unconnected inputs and skips
  unconnected outputs.

Patch files must keep the line endings of the files they patch (JUCE uses CRLF); `.gitattributes`
keeps git from converting `*.patch`.
