# AudioPluginsCore

Gemeinsamer Teil aller Plugin-Repos, die aus
[AudioPluginsTemplate](https://github.com/wiz4rd-de/AudioPluginsTemplate) entstehen (JUCE 8, CMake,
C++20). Ein Plugin-Repo bindet ihn über einen Versions-Tag ein. Ein Update heißt: Tag in
`cmake/Versions.cmake` des Plugin-Repos ändern.

## Inhalt

```
cmake/
  TemplateCore.cmake      Einstiegspunkt: Optionen, Compiler-Einstellungen, Abhängigkeiten, Bibliotheken
  CoreVersions.cmake      gepinnte Versionen von JUCE, Catch2, pluginval, clap-juce-extensions
  Dependencies.cmake      template_fetch_git(): FetchContent mit Quell-Cache außerhalb von build/
  AddTemplatePlugin.cmake add_template_plugin(), template_add_plugin_tests()
  CompilerWarnings.cmake  Warnungen als Fehler, nur für eigenen Code
  Testing.cmake           Catch2, CTest, pluginval
  ApplyPatches.cmake      wendet patches/ an
  patches/                Patches für Abhängigkeiten (mit Begründung)
include/tmpl/             Header-Bibliothek: State-Versionierung, Echtzeit-Helfer (template::shared)
harness/                  Test-Harness (template::test_harness): Offline-Renderer mit Host-Playhead-
                          Skript, Aliasing-Messung, Catch2-main
tests/                    Tests für include/ und harness/ (TemplateSharedTests)
VERSION                   Version dieses Standes
```

Nicht hier, sondern im Template (und per Template-Synchronisation in den Plugin-Repos): Docker-Image,
`scripts/`, CMake-Presets, CI-Workflows, `PackagePlugins.cmake`, Doku für Plugin-Autoren.

## Einbinden

Im Plugin-Repo (so macht es das Template):

```cmake
# cmake/Versions.cmake
set(TEMPLATE_CORE_REPOSITORY "https://github.com/wiz4rd-de/AudioPluginsCore.git")
set(TEMPLATE_CORE_VERSION "v1.0.0")

# CMakeLists.txt, nach project() und den Hersteller-Daten
include(cmake/Versions.cmake)
include(cmake/FetchCore.cmake)                        # setzt TEMPLATE_CORE_DIR
include("${TEMPLATE_CORE_DIR}/cmake/TemplateCore.cmake")
add_subdirectory(plugins)
```

`TemplateCore.cmake` wird per `include()` geladen, nicht per `add_subdirectory()`, damit seine
Variablen im Plugin-Repo sichtbar sind.

## Am Core arbeiten

Eigene Tests:

```bash
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build && ctest --test-dir build
```

Ein Plugin-Repo gegen einen lokalen Checkout bauen statt gegen den Tag:

```bash
cmake --preset linux-debug -DTEMPLATE_CORE_SOURCE_DIR=/pfad/zu/AudioPluginsCore
# oder mit Docker: Checkout nach <plugin-repo>/.core/ legen, dann
TEMPLATE_CORE_SOURCE_DIR=$PWD/.core scripts/docker-build.sh
```

Die CI baut bei jedem Push die eigenen Tests (Release und ASan/UBSan) und das komplette Template
mit beiden Beispiel-Plugins, Unit-, Aliasing- und pluginval-Tests gegen diesen Stand.

## Release

1. `VERSION` erhöhen (SemVer: Patch für Fixes, Minor für neue Funktionen, Major wenn Plugin-Repos
   etwas anpassen müssen) und einen Eintrag in `CHANGELOG.md` schreiben.
2. Nach `main` mergen. Sind die Core-Tests grün, legt die CI den Tag `v<VERSION>` an (Job „Tag“),
   falls es ihn noch nicht gibt.
3. Im Template `TEMPLATE_CORE_VERSION` anheben. Die Plugin-Repos bekommen das mit dem nächsten
   Template-Sync-PR, oder man ändert den Tag dort direkt.

Tags nie verschieben: Plugin-Repos cachen den Checkout unter dem Tag-Namen in `.cache/deps/`.

## Lizenz

Wie im Template noch offen (siehe dessen README, Abschnitt „Lizenz: offene Frage“). Die Datei
`LICENSE` ist aus dem Template übernommen und keine Entscheidung.
