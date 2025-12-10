Health Tracker Flutter App

Quick run instructions:

1. Create a new Flutter project or use this folder.
2. Ensure Flutter SDK is installed and configured.
3. From project root run:
   flutter pub get
4. Run the app:
   flutter run

Notes:
- This implementation uses manual map serialization to store objects in Hive boxes so you don't need code generation.
- If you want encryption for Hive, use `Hive.openBox(encryptedBox, encryptionCipher: ... )` with `HiveAesCipher`.
