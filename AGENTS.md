# Working on this DartNative app

This is a DartNative app. DartNative is written in Dart and looks like
Flutter, but it is not Flutter: widgets become the platform's own views, and
there is no `package:flutter`.

## Where the API is

Read the API before you write code. Don't assume that a Flutter class, field
or package exists here.

- **The framework.** Open `.dart_tool/package_config.json` and find the
  package named `dartnative`. Its `rootUri` is the folder on this computer.
  It is outside this project, so your tool may ask for permission to read it:
  ask for it instead of guessing the API. Most widgets are in
  `lib/src/widgets/`; `App`, `Navigator`, `ThemeData`, `Color`, `TextStyle`
  and the like are in the files of `lib/src/` itself. The files have every
  class, field and doc comment. The method bodies only throw
  `UnimplementedError`: that is expected, the real code ships compiled.
- **The plugins.** DartNative's own, such as `dartnative_share`, are each in
  `.dart_tool/dn_plugins/<name>/lib/` once the app uses them. The folder is
  hidden, so include hidden files when you search. Every other package is
  where `.dart_tool/package_config.json` says, as for the framework.
- **If `.dart_tool` is missing,** run `dn pub get` first.
- **The guides:** https://dartnative.com/docs. The widget reference says what
  to use when a Flutter widget has no equivalent:
  https://dartnative.com/docs/widgets/reference

## Rules

- Import widgets from `package:dartnative/dartnative.dart`, never from
  `package:flutter`.
- Use `dn` where you would use `flutter` or `dart`: `dn pub get`, `dn run`,
  `dn test`, `dn analyze`, `dn build`, and `dn pub run` for a package's own
  command. `dart pub get` and `flutter pub get` can't find the DartNative
  packages. `dart format` and `dart fix` have no `dn` form: use them as they
  are.
- Look for a plugin on https://dartpub.dev first, and add it with
  `dn pub add <package>`. A package from pub.dev works when it is pure Dart;
  one that needs Flutter doesn't. `dn pub add` then prints that the package
  "will not work with DartNative": take it out again with
  `dn pub remove <package>` and look for another.
- Tests run on this computer with `dn test`. Test screens with
  `package:dartnative/testing.dart`, not `flutter_test`:
  https://dartnative.com/docs/guides/testing
- Never edit files in `.dart_tool` or in the SDK.
- Run `dn analyze` before you say that a change is done.
