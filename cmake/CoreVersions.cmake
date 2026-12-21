# Pinned third-party versions for every plugin repository that uses AudioPluginsCore. This file is
# the single place where they are set; README.md lists them. Bump deliberately, tag a new core
# release and let the plugin repositories move to it.

# JUCE 9.0.x release tag (https://github.com/juce-framework/JUCE/releases)
set(TEMPLATE_JUCE_VERSION "9.0.7")

# Catch2 v3 release tag (https://github.com/catchorg/Catch2/releases)
set(TEMPLATE_CATCH2_VERSION "v3.16.1")

# clap-juce-extensions, only used with -DTEMPLATE_ENABLE_CLAP=ON
# (https://github.com/free-audio/clap-juce-extensions). Pinned to a commit on main: the latest tag
# (0.26.0) does not build against JUCE >= 8.0.13 (juce_audio_processors_headless). Upstream CI
# builds main against JUCE 7, 8 and 9 since 1a1f724. Switch back to a tag once one newer than
# 2026-12-14 exists.
set(TEMPLATE_CLAP_JUCE_EXTENSIONS_VERSION "cacbc07d54a86f35c2c4430ab37cdb57b6b746da")

# pluginval release (https://github.com/Tracktion/pluginval/releases) and the SHA-256 of
# each prebuilt zip, so a download is verified before it is executed.
set(TEMPLATE_PLUGINVAL_VERSION "v1.0.4")
set(TEMPLATE_PLUGINVAL_SHA256_Linux   "c01c49d8063965c4c2dea8324468336768f5c9139e0b1caebde14c2400b55352")
set(TEMPLATE_PLUGINVAL_SHA256_macOS   "3c4c533bda0c5059eea3ddaea752d757ee2025041f0f47e6bcb0e87f6082b29f")
set(TEMPLATE_PLUGINVAL_SHA256_Windows "c08e61ce3b96db41636f8ec7e76f4c7e2c13ebdac7fa1b5a1f52b4f32ec715ab")
