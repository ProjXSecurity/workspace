# Agent Android

Kotlin, nie Flutter. Ten sam kod w dwóch wariantach budowania.

| Wariant | Dystrybucja | Różnica |
|---|---|---|
| `play` | Google Play | bez SMS i połączeń |
| `direct` | nasza strona | pełny zakres |

## Dlaczego dwa warianty
- Google Play ogranicza SMS i rejestr połączeń w zasadzie do domyślnych aplikacji SMS, telefonu i asystenta. Kontroli rodzicielskiej nie znaleźliśmy na liście wyjątków. Nie wolno też pozyskiwać tych danych okrężną drogą, na przykład przez ułatwienia dostępu.
  https://support.google.com/googleplay/android-developer/answer/10208820
- Dostęp do kontaktów ma osobną politykę. Google podaje w niej jako przykład aplikację kontroli rodzicielskiej pokazującą historię połączeń, ale wymagana jest deklaracja, obowiązkowa od 27 stycznia 2027.
  https://support.google.com/googleplay/android-developer/answer/16935362
- Wersja spoza sklepu też wymaga zweryfikowanego dewelopera. Weryfikacja wchodzi na świecie w 2027.
  https://support.google.com/android-developer-console/answer/16561738
- Aplikacja w Google Play nie może kierować do wersji ze strony, która łamie zasady sklepu.
  https://support.google.com/googleplay/android-developer/answer/9888380
- Play Protect sprawdza także aplikacje spoza sklepu, więc widoczność i powiadomienie obowiązują w obu wariantach.

## Mechanizmy
| Funkcja | API | Uwagi |
|---|---|---|
| Czas aplikacji | UsageStatsManager | rodzic nadaje dostęp ręcznie |
| Blokada | AccessibilityService i ekran blokady | wymaga deklaracji w Play |
| Filtr DNS | VpnService, lokalnie | wymaga deklaracji; jeden VPN naraz |
| Bezpieczne wyszukiwanie | odpowiedzi DNS dla Google i YouTube | obejście: własny DNS w przeglądarce |
| Lokalizacja | Fused Location, usługa pierwszoplanowa | osobna zgoda na działanie w tle |
| Zrzuty | takeScreenshot w AccessibilityService lub MediaProjection | MediaProjection prosi o zgodę przy każdej sesji; FLAG_SECURE daje czarny obraz |
| YouTube | odczyt tytułu i kanału z ekranu | kruche, psuje się po aktualizacjach |
| Zgoda na nowe aplikacje | wykrycie instalacji, blokada do decyzji | nie zatrzymuje samej instalacji |
| Połączenia, SMS | CallLog, SMS | tylko `direct` |

## Ograniczenia, których nie obchodzimy
- Android 17 z włączoną Ochroną zaawansowaną [odbiera ułatwienia dostępu](https://www.androidauthority.com/android-17-beta-2-advanced-protection-mode-accessibility-apps-3648860) aplikacjom monitorującym. Blokada wtedy nie działa, a rodzic dostaje informację.
- W wersji spoza sklepu rodzic musi ręcznie [odblokować ustawienia z ograniczeniami](https://support.google.com/android/answer/12623953). Instrukcja musi to pokazać krok po kroku.
- Okna z FLAG_SECURE zostają puste na zrzutach.

## Wymagania Google do spełnienia
- `isMonitoringTool` z wartością `child_monitoring` w manifeście każdej wersji
- stałe powiadomienie i rozpoznawalna ikona
- osobny ekran wyjaśniający użycie ułatwień dostępu oraz nagranie do deklaracji
- opis w sklepie bez słów o szpiegowaniu i ukrywaniu

Źródła: https://support.google.com/googleplay/android-developer/answer/12955211 oraz https://support.google.com/googleplay/android-developer/answer/10964491
Zasady się zmieniają. Sprawdź je ponownie przed każdym zgłoszeniem.

## Obejścia do obsłużenia
Wyłączenie ułatwień dostępu, usunięcie aplikacji, tryb awaryjny, zmiana daty, drugi użytkownik, inny VPN, prywatny DNS, klon aplikacji. Zasada: nie zawsze da się zablokować, ale rodzic zawsze ma dostać informację.

## Test prototypu
Pixel, Samsung, Xiaomi, 7 dni bez dotykania ustawień. Sukces: agent wraca po restarcie, blokada pojawia się do 2 sekund, brak luki dłuższej niż 15 minut, bateria do 5% dziennie.
