import 'package:material_ui/material_ui.dart';

import 'app/travel_app.dart';
import 'features/places/data/place_api.dart';

void main() => runApp(TravelApp(api: PlaceApi()));
