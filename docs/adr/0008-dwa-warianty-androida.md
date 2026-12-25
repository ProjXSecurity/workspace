# ADR 0008: dwa warianty Androida

**Status:** propozycja

**Kontekst.** Google Play [nie dopuszcza](https://support.google.com/googleplay/android-developer/answer/10208820) odczytu SMS i połączeń w kontroli rodzicielskiej. Aplikacja w sklepie [nie może też kierować](https://support.google.com/googleplay/android-developer/answer/9888380) do wersji, która łamie jego zasady.

**Decyzja.** Dwa warianty z osobnymi identyfikatorami: `play` bez SMS i połączeń oraz `direct` z pełnym zakresem, pobierany z naszej strony. Kod SMS i połączeń leży w osobnym module, którego w wariancie `play` nie ma. Wariant `play` nie wspomina o `direct`.

**Skutki.** Utrzymujemy dwa wydania i dwie ścieżki aktualizacji. Rodzic z wersją `direct` musi ręcznie odblokować ustawienia Androida. O różnicy informuje tylko strona internetowa.
