# SkyCast Weather

A simple Flutter weather app that shows live current conditions, temperature,
humidity, and wind. Users can choose a city and refresh the weather.

The API key is kept in the ignored local file
`secrets/weather_api.json`; it is not included in tracked source files.
This folder currently contains the Flutter app source but no Android/iOS runner
directories; generate the target platform with Flutter tooling before launching
on a device.

## Run

In VS Code, select **SkyCast Weather** in **Run and Debug** and press **F5**.
The launch profile supplies the local API config automatically.

Or run from this folder:

```shell
flutter pub get
flutter run -d chrome --dart-define-from-file=secrets/weather_api.json
flutter test
```

The app's API key is compiled into the client and can be extracted from a
released app. Keep usage limits enabled in the OpenWeather account; production
apps should request weather through a backend instead.

The local API config is ignored by Git. If the key has been shared outside your
trusted workspace, rotate it in OpenWeather before using the app.
