# Multiplatform BLE App

Testowa aplikacja Flutter na Androida, iOS i Windows. Docelowo ma łączyć się z urządzeniami Bluetooth LE.

## Kompilacja na GitHubie

- Każdy push do `main` buduje wersję na Androida i Windows.
- iOS buduje się tylko ręcznie: **Actions → Build → Run workflow**.
- Gotowe pliki są na dole strony danego uruchomienia, w sekcji **Artifacts**.

Foldery `android/`, `ios/` i `windows/` tworzy na razie workflow (`flutter create`).
Przed dodaniem Bluetooth trzeba je dodać do repozytorium, bo tam wpisuje się uprawnienia.

## Instalacja

- **Android:** rozpakuj `android-apk` i zainstaluj plik APK. Klucz testowy może być inny w każdym buildzie, więc przed aktualizacją może być konieczne odinstalowanie starej wersji.
- **Windows:** rozpakuj cały `windows-x64` i uruchom `multiplatform_ble_app.exe`. Sam plik exe nie wystarczy.
- **iOS:** `app-unsigned.ipa` nie jest podpisany. Przed instalacją na iPhonie trzeba go podpisać kontem Apple.
