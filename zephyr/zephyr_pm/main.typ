#import "@local/arkona:0.2.1": arkona, definition
#show: arkona.with(
  title: "System Power Management",
  authors: (
    (name: "Jan Kubów", affiliation: "Politechnika Wrocławska"),
  ),
  // Insert your abstract after the colon, wrapped in brackets.
  // Example: `abstract: [This is my abstract...]`
  date: datetime.today().display(),
)
#set cite(style: "chicago-author-date")
#show link: underline

= Wstęp
Jądro systemu wchodzi w stan bezczynności kiedy nie ma nic zaplanowane.
Włączając opcję `CONFIG_PM=y` pozwalamy jądrze wywołać podsystem zarządzania
energią, żeby przełączyć bezczynny system na jeden z wspieranych stanów
zasilania. Jądro mówi na jaki czas chce zawiesić system, wtedy podsystem *PM*
decyduje nad przejściem do najlepszego stanu zasilania dla aktualnej sytuacji i
konfiguracji polityki zarządzania zasilaniem.

Obowiązkiem aplikacji jest ustawienie zdarzenia budzącego system. Może być to
cokolwiek, zazwyczaj jest to jakiś moduł peryferalny SoCu, np. RTC (jak w
naszym przypadku), GPIO, counter, itd. Należy wziąć pod uwagę, że w zależności
od trybu zasilania nie wszystkie peryferale będą aktywne i niektóre źródła
budzenia nie będą dostępne w zależności od danego trybu.

#figure(image("assets/system_pm_diagram.svg", height: 60%), caption: [System PM])

#definition("Bezczynny wątek")[
  Wątek o najniższym priorytecie w całym systemie. Uruchamiany jest gdy system
  jest w stanie bezczynności. Gdy włączamy submoduł `CONFIG_PM` informuje nas o
  możliwości przejścia w stan niższego zasilania.
]

Bezczynny wątek blokuje przerwania przed wywołaniem `pm_system_suspend()` i
zachowuje własność nad oryginalnym kluczem architektury przerwania. Dopiero już
po wybudzeniu i powrocie z `pm_system_suspend`, przerwania są odblokowywane co
pozwala na bezproblemowy powrót do działania systemu bez różnych anomalii (jak
np. wywołanie przerwań, gdy system nei jest zasilany). Gwarantuje nam to, że
gdy jakiekolwiej przerwanie lub wątek aplikacji zacznie wykonywać swój kod po
przebudzeniu, cały sprzęt, sterowniki i zegar systemowy są już w stanie gotowym
do pracy.

= Tryby zasilania
Podsystem PM definiuje szereg stanów opisanych przez pobór energii oraz
kontekst powiązany z każdym z nich. Zbiór trybów zasilania opisany jest przez
`pm_state`. Ogólnie rzecz biorąc, niższe tryby (wyższy indeks w enumie) będą
oszczędzać więcej energii i mieć większe opóźnienia zbudzenia.

== Polityki zasilania
Podsystem PM wspiera następujące polityki zasilania:
- oparte na czasie bezczynności,
- zdefiniowane przez aplikację.

Manager polityki to komponent odpowiedzialny za wybór, w który tryb zasilania
powinien przejść system. Może on wybierać jedynie wśród trybów, które zostały
zdefiniowane dla urządzenia.

=== Czas bezczynności
Pod polityką czasu bezczynności, system będzie wchodzić w tryb zasilania
oferujące najwyższą możliwą oszczędność energii, gdzie suma minimalnego czasu
wartości bezczynności (rezydencji) oraz opóźnienie wynikające z wyjścia z
trybu, musi być mniejsze lub równe od zaplanowanego czasu bezczynności przez
jądro.

=== Aplikacja
Aplikacja definiuje polityki zasilania poprzez implementację funkcji
`pm_policy_next_state`. W tej polityce aplikacja jest wolna, żeby decydować, do
którego trybu zasilania ma przejść system w zależności od pozostałego czasu do
kolejnej zaplanowanej operacji.

== Polityki i tryby zasilania
Podsystem PM pozwala także na konfigurację Managera Polityk, żeby blokować
system od przejścia w poszczególne stany. Może być to używane przez urządzenia,
w sytuacji gdy wykonują one działania w tle (jak np. LoRa u nas). Przydatne funkcje:
-`pm_policy_state_lock_get`
-`pm_policy_state_lock_put`


// Add bibliography and create Bibiliography section
#bibliography("bibliography.bib")


