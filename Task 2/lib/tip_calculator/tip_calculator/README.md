# Tip Calculator (Flutter)

## Run it in VS Code
1. Install Flutter and the VS Code "Flutter" extension.
2. Open this `tip_calculator` folder in VS Code.
3. In the terminal:

       flutter create .
       flutter pub get
       flutter run

`flutter create .` adds the android, ios and web folders. It keeps the code here.
To run in a browser, use `flutter run -d chrome`.

## Check it
    flutter analyze
    flutter test

## Where each requirement is (lib/main.dart)
- Bill amount: `TextField`
- Tip percentage: `Slider` (0 to 30%)
- Split: plus and minus buttons, 1 to 50 people
- Live results: `setState` in each input handler

The calculation is in `lib/tip_math.dart`. Change `currency` in `main.dart` for another symbol.
