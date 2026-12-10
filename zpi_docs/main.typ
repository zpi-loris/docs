#import "@local/zpi_docs:0.1.1": zpi_docs
#import "@preview/merman:0.7.0": mermaid, mermaid-figure, mermaid-profile
#show: zpi_docs.with(
  title: "Bezprzewodowy system IoT do monitoringu parametrów środowiskowych i nadzoru upraw rolniczych bazujących na technologii LoRa ",
  authors: (
    "Wojciech Burda",
    "Tomasz Gadziński",
    "Jan Kubów",
    "Karol Wołkowski",
  ),
  keywords: (
    "rolnictwo",
    "automatyzacja",
    "Internet rzeczy",
    "energooszczędność",
  ),
  mentor: "dr inż. Piotr Jóźwiak",
  year: 2026,
)
#set cite(style: "gb-7714-2015-numeric")
#show link: underline

#let diagrams = mermaid-profile(
  typography: (size: 18pt),
  figure: (supplement: [Diagram]),
  site-config: (layout: "shoal"),
)

#let distance_km = 10;

#pdf.attach(
  "assets/api-spec.html",
  mime-type: "text/html",
  description: "Interaktywna specyfikacja API",
)

= Wykaz symboli, oznaczeń i akronimów
#table(
  columns: (auto, auto),
  inset: 5pt,
  align: (left, left),
  [*Akronim*], [*Definicja*],
  [*Framework*],
  [szkielet programistyczny do budowy aplikacji, definiujący
    jej strukturę oraz reguły działania],

  [*CLI*], [z ang. _Command Line Interface_ -- interfejs wiersza poleceń],
  [*RTOS*], [z ang. _Real Time Operating System_ -- system operacyjny czasu rzeczywistego],
  [*API*],
  [Interfejs programistyczny udostępniany przez aplikację do
    integracji z innymi aplikacjami poprzez ustandaryzowany zestaw funkcji],

  [*REST*],
  [Architektura API (_RESTful_ API) wykorzystująca jednorodną,
    bezstanową komunikację przy zachowaniu niezależności klienta od serwera.],

  [*Endpoint*],
  [Adres URL na którym API otrzymuje zapytania. Najczęściej
    przedstawiany bez prefixu składającego się z protokołu, domeny i portu],

  [*ORM*],
  [Mapowanie obiektowo relacyjne (od ang. Object-Relational Mapping),
    najczęściej rozumiany w kontekście narzędzia ORM wykorzystywanego w
    implementacjach integrujących bazę danych],

  [*IPC*],
  [Komunikacja między procesami (od ang. Inter-process communication).
    Modele wymiany informacji pomiędzy pomiędzy procesami w systemie operacyjnym],
)

= Cel i zakres przedsięwzięcia
Celem przedsięwzięcia jest wytworzenie energooszczędnego systemu zdalnej
rozproszonej automatyki wielkoobszarowej. Głównym obszarem jego zastosowań jest
szeroko rozumiany agrobiznes.

Kluczowym elementem końcowego produktu jest umożliwienie użytkownikom
monitorowania odczytów z urządzeń końcowych oraz automatyzacji ich pracy za
pomocą zintegrowanych z nimi elementów wykonawczych. System musi również pozwalać
urządzeniom końcowym na niezawodną i długą pracę, niezależnie od dostępu do
infrastruktury sieciowej oraz energetycznej.

Zakres przedsięwzięcia obejmuje wytworzenie kompletnego systemu, na który
składają się:
- prototypy przykładowych urządzeń końcowych,
- framework do wytwarzania oprogramowania wbudowanego urządzeń końcowych,
- prototyp bramki,
- oprogramowanie serwerowe odpowiedzialne za zbieranie oraz agregację danych i
  logikę automatyzacji,
- aplikacja CLI służąca do zarządzania urządzeniami końcowymi oraz
  regułami automatyzacji,
- webowy interfejs użytkownika służący do monitorowania pomiarów z czujników
  i konfigurowania reguł automatyzacji.

= Słownik pojęć
#table(
  columns: (auto, auto, auto),
  inset: 5pt,
  align: (left, left, left),
  [*Pojęcie*], [*Synonimy*], [*Definicja*],
  [*LoRa*],
  [],
  [Technika modulacji radiowej, operująca na otwartym paśmie
    868MHz. Warstwa fizyczna protokołu komunikacji LoRaWAN.],

  [*LoRaWAN*], [], [Protokół komunikacji z wykorzystaniem technologii LoRa],
  [*bramka LoRaWAN*],
  [bramka, GW (od ang. _Gateway_)],
  [Urządzenie odpowiedzialne za
    propagację pakietów LoRaWAN oraz obustronną komunikację z urządzeniami
    brzegowymi i serwerem sieciowym.],

  [*Serwer sieciowy*],
  [],
  [Element stosu LoRaWAN odpowiedzialny ze deduplikację i
    odbieranie przychodzących ramek LoRaWAN],

  [*Serwer aplikacji*],
  [],
  [Element w stosie LoRaWAN odpowiedzialny za szyfrowanie i odszyfrowywanie wychodzączych i
    przychodzących pakietów. Komunikuje się z serwerem sieciowym],

  [*Serwer sieciowy i aplikacyjny*],
  [Serwer ChirpStack],
  [Urządzenie łączące funkcjonalność serwera sieciowego i serwera aplikacji. Oparty na otwartoźródłowym oprogramowaniu ChirpStack.],

  [*czujnik*],
  [sensor],
  [element elektroniczny zdolny do mierzenia warunków
    otoczenia],

  [*element wykonawczy*],
  [aktuator],
  [element elektroniczny zdolny do
    oddziaływania na otoczenie],

  [*urządzenie końcowe*],
  [urządzenie brzegowe],
  [urządzenie komunikujące się z bramką za pomocą
    LoRaWAN],

  [*Aplikacja Zephyr*], [], [Program wytworzony w środowisku RTOS Zephyr],
  [*OTAA*], [], [z ang. _Over The Air Activation_  -- sposób zdalnej aktywacji urządzeń w sieci LoRaWAN],
)

#pagebreak()
= Założenia wstępne
Głównym ograniczeniem w planowaniu automatyzacji i monitorowania w rolnictwie jest
ograniczony dostęp do infrastruktury sieciowej i energetycznej na rozległych
połaciach terenu. Aby temu sprostać, za kluczowe kryteria w doborze technologii
uznano energooszczędność oraz daleki zasięg komunikacji bezprzewodowej urządzeń
brzegowych.

Spełniając powyższe kryteria, system z powodzeniem będzie można wdrożyć na
obszarach, na których automatyzacja nie była możliwa do tej pory z powodu
warunków infrastrukturalnych. Dlatego wybrano technikę modulacji radiowej LoRa,
// #TODO: Wstawić odwołanie do testów z zasięgu
która skutecznie radzi sobie z energooszczędną komunikacją dalekiego zasięgu w
zróżnicowanych warunkach.

LoRa (od ang. Long Range) swój daleki zasięg zawdzięcza modulacji z widmem
rozproszonym typu CSS, zwanym po polsku świergotowym. Ponieważ LoRa definiuje
jedynie warstwę fizyczną jako protokół komunikacyjny wykorzystano LoRaWAN.
Zapewnia on m.in. integralność dostarczonych pakietów, potwierdzenie
dostarczenia oraz szyfrowanie.

Do obsługi bramki oraz serwera sieciowego i aplikacyjnego wykorzystano
otwartoźródłowe oprogramowanie ChirpStack @chirpstack_web. Pozwala to na
wdrożenie gotowego do użytku rozwiązania rozwijanego przez społeczność,
zapewniającego bezpieczną i niezawodną komunikację LoRaWAN.

Jako środowisko do tworzenia oprogramowania i frameworku do urządzeń
brzegowych, wybrano RTOS Zephyr, rozwijany pod patronatem The Linux Foundation.
Wybór ten podyktowany został wymogiem wielowątkowości oraz nadawania
priorytetów poszczególnym zadaniom (co pozwoliło na priorytetyzowanie zadań
krytycznych, szczególnie ważnych w komunikacji bezprzewodowej). Dodatkowo
Zephyr oferuje wiele gotowych modułów, które można zintegrować z własnym
projektem, w tym moduł LoRaWAN, który upraszcza implementację protokołu w
oprogramowaniu urządzeń. Istotną zaletą Zephyra jest także jego ugruntowana
pozycja na rynku embedded jako jednego z najbardziej niezawodnych systemów
czasu rzeczywistego @zephyr_turns_10.

Do wytworzenia oprogramowania serwerowego platformy IoT wybrano framework
ASP.NET Core @asp_net_web oparty na .NET 10 oraz języku C\#. Za tym wyborem
przemawiała dojrzałość środowiska, wydajność serwera webowego oraz wsparcie
wielu narzędzi i modułów. Framework dostarcza m.in.:

- Entity Framework Core (EF Core) -- natywny ORM kompatybilny z wieloma bazami
  danych,
- wbudowany kontener serwisów zapewniający wstrzykiwanie zależności z podziałem
  na singletony lub obiekty tymczasowe/powiązane z requestem,
- natywny interfejs zadań w tle, umożliwiający budowę niezależnych "procesów" w
  ramach pojedynczego procesu aplikacji.

Aby efektywnie przetwarzać dane szeregów czasowych, wykorzystano rozszerzenie
relacyjnej bazy danych PostgreSQL -- TimescaleDB. Zapewnia ono automatyczne
partycjonowanie danych w oparciu o czas oraz automatyczną konwersję starszych
danych do formatu kolumnowego utrzymując balans pomiędzy szybkością zapisu oraz
analityką dużych zbiorów danych. Dodatkowym atutem jest zachowanie wszystkich
zalet relacyjnych baz danych oraz nałożenie abstrakcji na zaimplementowane
usprawnienia, dzięki czemu -- z punktu widzenia programisty -- nie ma widocznej
różnicy pomiędzy rozszerzeniem a standardową bazą PostgreSQL.

Implementacja serwera webowego dostarczana przez framework zapewnia również
wbudowany tryb nasłuchiwania na socketach Unixowych. Dopuszczalne jest
wyspecyfikowanie wielu ścieżek nasłuchiwania (poprzez porty TCP/IP lub sockety)
z różną konfiguracją. Jest to o tyle istotna funkcjonalność, ponieważ umożliwia
zintegrowanie dwóch typów aplikacji klienckich: CLI oraz interfejsu webowego
bez konieczności budowania odrębnych interfejsów API. Dzieki tej
funkcjonalności możliwe jest zapewnienia bezpiecznej lokalnej komunikacji IPC
oraz zabezpieczonej poprzez TCP/IP w oparciu o pojedynczą implementację API.

Niezaprzeczalnie największym atutem całego środowiska .NET jest bardzo dobra
implementacja modelu asynchronicznego programowania. Środowisko dostarcza wielu
narzędzi i wzorców programowania opartych na asynchroniczności, w tym: kanały
_producent_/_konsument_, wydajne tokeny przerwań, wbudowaną pulę wątków, oraz
nacisk na nieblokujące metody praktycznie w każdej popularnej bibliotece, w tym
MQTTnet do integracji MQTT czy np. wbudowanej integracji z serwisami gRPC.

Przy testowaniu aplikacji szczególny nacisk położono na testy integracyjne z
prawdziwymi zależnościami. Wysokie pokrycie testami jednostkowymi i/lub
mockowanie zależności w większości sytuacji może ukrywać wiele błędów
wytwarzanego oprogramowania. Aby zapobiec takim sytuacjom postawiono na
bibliotekę Testcontainers, która poprzez interfejs programistyczny pozwala na
uruchamianie skonteneryzowanych zależności w trakcie testów. Dzięki takiemu
podejściu możliwe jest utworzenie na czas testów dokładnie takiego samego
środowiska jakie znajduje się w produkcji i wczesne wykrycie błędów
produkcyjnych. Zamiast powszechnie stosowanego Dockera, jako narzędzie do
konteneryzacji wybrano Podmana, w celu uruchamiania testów w trybie _rootless_
(bez dostępu do uprawnień użytkownika root), co zapewnia większe
bezpieczeństwo.

//#TODO: Frontend. Dlaczego tak a nie inaczej

#pagebreak()
= Projekt produktu programowego

// #TODO: Protobuf
== Protokół komunikacyjny
Protobuf protobuf hejże ha

== Oprogramowanie serwerowe

Oprogramowanie serwerowe to monolityczna platforma IoT do agregacji danych
integrująca w sobie interfejs REST API, silnik reguł, oraz potok przetwarzania
zdarzeń zasilających automatyzacje.

=== Projekt bazy danych

Przy projektowaniu bazy danych wykorzystano hybrydowe podejście składające się
z:

+ przygotowania uproszczonego diagramu relacyjnej bazy danych zawierającego
  najważniejsze encje domenowe
+ wygenerowania skryptu SQL i utworzenia roboczej bazy danych
+ przeniesienia schematu bezpośrednio do kodu za pomocą narzędzi inżynierii wstecznej
  frameworku EF core
+ skonkretyzowania encji i dołączenia tabel dostarczanych przez framework (np.
  tabel dotyczących użytkowników z biblioteki ASP.NET Core Identity)
+ wygenerowania migracji i przeniesienia ciężaru projektowego bezpośrednio na
  modele domenowe w kodzie

Model ten pozwolił na szybkie wdrożenie projektu bazy do procesu
deweloperskiego oraz na elastyczne podejście przy projektowaniu systemu który
ewoluował w trakcie trwania projektu.

#let schema-source = "
erDiagram
    Users {
        uuid id PK
        text password_hash
        role application_role
        varchar user_name
    }

    devices {
        uuid device_id PK
        bytea dev_eui
        text device_name
        text friendly_name
        timestamptz last_seen
        device_status device_status
    }

    functions {
        uuid function_id PK
        int device_function_id
        text name
        text description
        func_arg_type arg_type
        uuid device_id FK
    }

    sensors {
        uuid sensor_id PK
        int device_sensor_id
        text name
        text description
        text? unit
        sensor_value_type value_type
        sensor_semantics semantics
        uuid device_id FK
    }

    sensor_readings {
        uuid sensor_id PK, FK
        timestamptz time PK
        int? int_value 
        real? float_value
        text? string_value
        boolean? bool_value
    }

    automations {
        uuid automation_id PK
        text name
        jsonb triggers
        jsonb conditions
        jsonb actions
    }

    automation_function {
        uuid automations_automation_id PK, FK
        uuid functions_function_id PK, FK
    }

    automation_sensor {
        uuid automations_automation_id PK, FK
        uuid sensors_sensor_id PK, FK
    }

    automation_logs {
        uuid id PK
        timestamptz time PK
        jsonb trigger
        jsonb action
        boolean succeed
        text? error
        jsonb met_conditions
    }

    devices ||--o{ functions : has
    devices ||--o{ sensors : has
    sensors ||--o{ sensor_readings : produces
    automations ||--o{ automation_function : uses
    functions ||--o{ automation_function : \"used in\"
    automations ||--o{ automation_sensor : uses
    sensors ||--o{ automation_sensor : \"used in\"
"

#mermaid-figure(
  schema-source,
  profile: diagrams,
  caption: [Uproszczony diagram bazy danych z pominiętymi encjami ASP.NET core
    Identity],
)

=== Specyfikacja REST API

Na potrzeby dokumentacji wygenerowana została pełna specyfikacja API w
standardzie OpenAPI. Załączony #link("assets/api-spec.html")[*plik*] zawiera
statyczną stronę HTML przedstawiającą szczegóły. Poniżej znajduje się spis
wszystkich endpointów.

#let spec = json("assets/api-spec.json")
#let http-methods = ("get", "post", "put", "patch", "delete")

#let rows = ()
#for (path, methods) in spec.paths {
  for (method, details) in methods {
    if lower(method) in http-methods {
      rows.push([*#upper(method)*])
      rows.push(raw(path))
      rows.push([#details.at("summary", default: "-")])
    }
  }
}

#table(
  columns: (auto, auto, 1fr),
  inset: 7pt,
  align: (center, left, left),
  fill: (_, y) => if y == 0 { luma(235) } else if calc.odd(y) { luma(248) },
  table.header([*Metoda*], [*Endpoint*], [*Opis (ang)*]),
  ..rows,
)

#pagebreak()
== Framework do integracji urządzeń brzegowych

Framework do integracji urządzeń brzegowych z systemem loris został napisany
jako moduł RTOS Zephyr. Ma on na celu bezproblemowe umożliwienie podłączenia
dowolnego urządzenia opartego na mikrokontrolerze do systemu.

// #TODO: dodaj architekturę frameworka z lotu ptaka
// #figure()

Aby zrozumieć istotę wytworzonego frameworku należy pokrótce opisać jego
działanie. Framework opiera się na możliwościach (_capabilities_) urządzenia,
które należy zdefiniować w aplikacji Zephyr. Możliwości urządzenia zostały
podzielone na funkcje oraz sensory. Funkcje mogą być jakimkolwiek zdefiniowanym
przez użytkownika działaniem programu, może być to zarówno fizyczne działanie
aktuatora lub abstrakcyjne działanie w kodzie. Sensory z kolei opierają się na
okresowym raportowaniu wskazanej wartości (nie musi to być fizyczny
odczyt z sensora). Po zdefiniowaniu możliwości urządzenia wystarczy połączyć
się do sieci LoRaWAN oraz uruchomić główną pętlę biblioteki frameworkowej, za
pomocą funkcji `lr_start`, przekazując jej obiekt możliwości.
#figure(
  ```c
    capabilities_init(&capabilities, "food_dispenser", DEVICE_CLASS_A);
    capabilities_add_sensor(
        &capabilities,
        "Weight",
        SENSOR_VALUE_TYPE_INT,
        SENSOR_SEMANTICS_WEIGHT,
        "g",
        &report_weight, // Callback do funkcji pobierającej dane z sensora wagi
        30 // Częstotliwość raportowania (sekundy)
    );

    capabilities_add_function(
        &capabilities,
        "Dispense food",
        FUNC_ARG_TYPE_VOID,
        &turn_on // Callback do funkcji aktuatora
    );

    lr_lw_join_otaa(&cfg, LORAWAN_REGION_EU868); // dołączenie do sieci LoRaWAN za pomocą OTAA
    lr_start(&capabilities);
  ```,
  caption: [Przykład integracji smart paszownika do systemu],
)

W ten sposób wytworzony system nie wymaga od użytkownika wchodzenia w szczegóły
implementacyjne, a jedynie dołączenia własnego urządzenia do systemu za pomocą
kilku intuicyjnych funkcji udostępnionych przez framework.

=== Opis architektoniczny silnika frameworku
// #TODO: Diagram z architekturą działania silnika frameworka

Silnik opiera się na przepływie danych między podmodułami, na które został
podzielony framework. Każdy podmoduł odpowiada za daną funkcjonalność silnika,
udostępniając interfejsy gotowe do wykorzystania w ramach ich integracji.
Wspomniana architektura pozwoliła na niezależny od siebie rozwój oraz testy
jednostkowe w obrębie pojedynczego podmodułu. Rezultatem były przetestowane,
gotowe do integracji podmoduły, z których wyszczególniono kolejno:
// #TODO: opisać co robią moduły
- _loris_
- _capabilities_
- _NVS_
- _LoRaWAN_
- _Protobuf codec_

// #TODO: opisać rozmaite wzorce projektowe tu wykorzystane np. komunikacja
// między wątkami, semafory, protobuf jako protokół komunikacji projektowy (to
// może nawet w osobnym punkcie)


// Add bibliography and create Bibiliography section
#bibliography("bibliography.bib")
