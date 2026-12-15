# UTM Coordinate Converter API - Dart/Flutter Client

UTM Coordinate Converter provides bidirectional conversion between UTM (Universal Transverse Mercator) coordinates and latitude/longitude using WGS84 datum.

[![pub package](https://img.shields.io/pub/v/apiverve_utmconverter.svg)](https://pub.dev/packages/apiverve_utmconverter)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [UTM Coordinate Converter API](https://apiverve.com/marketplace/utmconverter?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_utmconverter: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_utmconverter/apiverve_utmconverter.dart';

void main() async {
  final client = UtmconverterClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'direction': 'to_utm',
      'latitude': 40.7128,
      'longitude': -74.006
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "conversion": "lat/lon to UTM",
    "input": {
      "latitude": 40.7128,
      "longitude": -74.006
    },
    "output": {
      "zone": 18,
      "hemisphere": "N",
      "easting": 583959.37,
      "northing": 4507351,
      "band": "T"
    },
    "formatted": "18N 583959E 4507351N",
    "formattedWithBand": "18T 583959E 4507351N",
    "datum": "WGS84"
  }
}
```

## API Reference

- **API Home:** [UTM Coordinate Converter API](https://apiverve.com/marketplace/utmconverter?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/utmconverter](https://docs.apiverve.com/ref/utmconverter?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
