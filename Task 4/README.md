# Unit Converter with Navigation

## Run
Open this folder in VS Code (with the Flutter extension), then in the terminal:

    flutter create . --project-name unit_converter
    flutter pub get
    flutter test
    flutter run -d chrome

`flutter create` adds the platform folders (android, web, ...) and keeps the existing code.

## Files
- lib/main.dart: app start and theme
- lib/home_screen.dart: menu, Navigator.push
- lib/converter_screen.dart: shared screen, dropdowns, Navigator.pop
- lib/conversions.dart: units and conversion functions
- test/: unit tests and a navigation test
