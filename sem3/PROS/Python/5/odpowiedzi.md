# Odpowiedzi na pytania – egzamin dyplomowy inżynierski (specjalność EiF)

---

### 1. Mechanizmy strat w światłowodach włóknowych

Tłumienie światłowodu wyraża się w decybelach na kilometr:
$$\alpha = -\frac{10}{L} \log_{10}\left(\frac{P_{\text{wy}}}{P_{\text{we}}}\right) \quad [\text{dB/km}]$$

Główne mechanizmy strat dzielą się na **wewnętrzne (samoistne)** oraz **zewnętrzne (konstrukcyjno-technologiczne)**:

1. **Absorpcja (pochłanianie):**
   - **Samoistna:**
     - w nadfiolecie (UV) – przejścia elektronowe (ogon Urbacha),
     - w podczerwieni (IR) – drgania wiązań molekularnych $\text{Si–O}$ (powyżej ok. $1{,}6\ \mu\text{m}$).
   - **Domieszkowa:** jony metali przejściowych ($\text{Fe}^{2+}, \text{Cu}^{2+}, \text{Cr}^{3+}$) oraz przede wszystkim grupy hydroksylowe **$\text{OH}^-$** (piki tłumienia w okolicach $1{,}38\ \mu\text{m}$, $1{,}24\ \mu\text{m}$ i $0{,}95\ \mu\text{m}$).
   - **Defektowa:** centra barwne indukowane promieniowaniem jonizującym lub wodorem.
2. **Rozpraszanie:**
   - **Rayleigha** – rozpraszanie sprężyste na mikroskopijnych fluktuacjach gęstości i składu szkła (o rozmiarach znacznie mniejszych od $\lambda$). Zależność od długości fali: $\alpha_R \propto \lambda^{-4}$. Stanowi fundamentalną granicę minimalnego tłumienia w oknie $1550\ \text{nm}$ ($\approx 0{,}15\text{–}0{,}2\ \text{dB/km}$).
   - **Mie** – na makroskopowych niejednorodnościach (pęcherzyki powietrza, wtrącenia, nierówności granicy rdzeń–płaszcz) o rozmiarach porównywalnych z $\lambda$.
   - **Nieliniowe** (przy dużych mocach optycznych) – wymuszone rozpraszanie Brillouina (SBS) i Ramana (SRS), które powodują transfer energii na inne długości fal lub wstecz.
3. **Straty na zgięciach:**
   - **Makrozgięcia** – przekroczenie krytycznego promienia zgięcia włókna powoduje niespełnienie warunku całkowitego wewnętrznego odbicia i ucieczkę światła do płaszcza.
   - **Mikrozgięcia** – lokalne, okresowe deformacje osi włókna (np. od nierówności powłoki ochronnej lub naprężeń w kablu), sprzęgające mody prowadzone z modami promieniowania.
4. **Straty połączeniowe i sprzężeniowe:** odbicia Fresnela na czołach włókien, przesunięcie osiowe, szczelina powietrzna, błąd kątowy oraz niedopasowanie średnicy pola modu (MFD) lub apertury numerycznej (NA).

---

### 2. Dyspersja w światłowodach włóknowych

**Dyspersja** to zjawisko rozmycia czasowego impulsu optycznego podczas propagacji w światłowodzie, wynikające z różnej prędkości grupowej poszczególnych modów lub składowych widmowych sygnału. Ogranicza ono maksymalną przepływność i zasięg transmisji (powodując interferencję międzysymbolową, ISI).

**Klasyfikacja dyspersji:**
1. **Dyspersja modowa (międzymodowa):** występuje w światłowodach wielomodowych. Różne mody pokonują drogi optyczne o różnej długości, docierając do odbiornika w różnych chwilach.
2. **Dyspersja chromatyczna** (zależność współczynnika załamania i stałej propagacji od $\lambda$):
   $$D = D_m + D_w = -\frac{2\pi c}{\lambda^2}\frac{d^2\beta}{d\omega^2} \quad [\text{ps/(nm}\cdot\text{km)}]$$
   - **materiałowa ($D_m$):** wynika z nieliniowej zależności $n(\lambda)$ krzemionki; dla czystej $\text{SiO}_2$ zeruje się w pobliżu $\lambda_0 \approx 1270\ \text{nm}$.
   - **falowodowa ($D_w$):** wynika z zależności rozkładu pola modu pomiędzy rdzeniem a płaszczem od $\lambda$. Zwykle ma znak ujemny, co pozwala przesunąć zero dyspersji chromatycznej np. do $1310\ \text{nm}$ lub $1550\ \text{nm}$.
3. **Dyspersja polaryzacyjna (PMD):** w rzeczywistym włóknie jednomodowym na skutek eliptyczności rdzenia i naprężeń zanika degeneracja dwóch ortogonalnych modów polaryzacyjnych ($\text{HE}_{11}^x, \text{HE}_{11}^y$), co prowadzi do dwójłomności i różnicy czasów propagacji (proporcjonalnej do $\sqrt{L}$).
4. **Dyspersja wyższych rzędów:** nachylenie krzywej dyspersji ($S = dD/d\lambda$), istotne w systemach szerokopasmowych WDM i transmisji ultrakrótkich impulsów.

**Metody kompensacji i minimalizacji:**
- stosowanie światłowodów jednomodowych (eliminacja dyspersji modowej),
- w wielomodowych: profil gradientowy rdzenia (GI – *Graded Index*),
- odpowiedni profil $n(r)$: światłowody z przesuniętą dyspersją (DSF, zero w $1550\ \text{nm}$) oraz NZDSF (mała, niezerowa dyspersja ograniczająca zjawiska nieliniowe w WDM),
- **światłowody kompensujące dyspersję (DCF)** – odcinki o dużej ujemnej wartości $D$ włączane okresowo w tor transmisji,
- **świergotane siatki Bragga (CFBG)** – odbijają różne długości fal z różnych głębokości siatki, wyrównując opóźnienia,
- **kompensacja elektroniczna (DSP)** w nowoczesnych odbiornikach koherentnych (filtry FIR, korektory w dziedzinie częstotliwości),
- wstępne kompensowanie w nadajniku (*pre-chirping*) oraz modulacja wąskopasmowa / lasery jednomodowe (DFB).

---

### 3. Światłowodowa siatka Bragga (FBG)

**Budowa:** FBG (*Fiber Bragg Grating*) to odcinek światłowodu (najczęściej jednomodowego, domieszkowanego $\text{Ge}$), w którego rdzeniu wytworzono periodyczną modulację współczynnika załamania światła o okresie $\Lambda$ (rzędu kilkuset nanometrów):
$$n(z) = n_0 + \Delta n \cos\left(\frac{2\pi}{\Lambda}z\right)$$

**Metody wytwarzania** (wykorzystujące fotoczułość szkła domieszkowanego $\text{Ge}$ na promieniowanie UV ok. $244\text{–}248\ \text{nm}$ lub impulsy femtosekundowe):
- metoda interferometryczna (dwuwiązkowa),
- **metoda maski fazowej** (najpopularniejsza w produkcji – interferencja rzędów dyfrakcyjnych $+1$ i $-1$ za maską),
- metoda punkt po punkcie (*point-by-point*, laser femtosekundowy).

**Zasada działania:** Fala propagująca się w rdzeniu ulega częściowemu odbiciu na każdej płaszczyźnie modulacji. Konstruktywna interferencja fali odbitej zachodzi dla **długości fali Bragga**:
$$\lambda_B = 2 n_{\text{eff}} \Lambda$$
gdzie $n_{\text{eff}}$ to efektywny współczynnik załamania modu. Widmo odbiciowe ma postać wąskiego piku wokół $\lambda_B$, a transmisyjne – wąskiego zagłębienia (filtru pasmowozaporowego).

**Parametry:**
- długość fali Bragga $\lambda_B$,
- współczynnik odbicia $R_{\max} = \tanh^2(\kappa L)$, gdzie $\kappa = \frac{\pi \Delta n \eta}{\lambda_B}$ to współczynnik sprzężenia, a $L$ to długość siatki,
- szerokość pasma odbicia $\Delta \lambda$,
- tłumienie poza pasmem i tłumienie listków bocznych (redukowane przez apodyzację).

**Właściwości czujnikowe:** Zmiana temperatury ($\Delta T$) lub odkształcenia mechanicznego ($\varepsilon = \Delta L/L$) zmienia zarówno $n_{\text{eff}}$, jak i okres $\Lambda$, powodując liniowe przesunięcie $\lambda_B$:
$$\frac{\Delta \lambda_B}{\lambda_B} = (1 - p_e)\varepsilon + (\alpha_\Lambda + \alpha_n)\Delta T$$
gdzie $p_e \approx 0{,}22$ to efektywny współczynnik fotosprężystości, $\alpha_\Lambda$ – współczynnik rozszerzalności cieplnej, $\alpha_n$ – współczynnik termooptyczny. Dla $\lambda_B = 1550\ \text{nm}$ typowa czułość wynosi ok. **$1{,}2\ \text{pm}/\mu\varepsilon$** oraz **$10\text{–}13\ \text{pm}/^\circ\text{C}$**. Zalety: odporność na zakłócenia EMI, łatwe multipleksowanie (WDM) wielu siatek w jednym włóknie, małe rozmiary.

---

### 4. Wzmacniacze optyczne

**Zasada działania:** Bezpośrednie wzmocnienie sygnału optycznego bez konwersji O–E–O, oparte najczęściej na **emisji wymuszonej** w ośrodku czynnym z inwersją obsadzeń (wytworzoną przez pompowanie optyczne lub elektryczne).

**Klasyfikacja:**
1. **Wzmacniacze światłowodowe domieszkowane (DFA)** – np. **EDFA** (z domieszką jonów erbu $\text{Er}^{3+}$). Pompowane laserami $980\ \text{nm}$ lub $1480\ \text{nm}$, pracują w oknie $1530\text{–}1565\ \text{nm}$ (pasmo C) oraz $1570\text{–}1610\ \text{nm}$ (pasmo L). Standard w dalekosiężnych sieciach WDM.
2. **Wzmacniacze półprzewodnikowe (SOA)** – struktura podobna do lasera półprzewodnikowego z powłokami przeciwodblaskowymi na czołach. Pompowane prądem elektrycznym. Kompaktowe, szerokie pasmo, możliwość integracji w PIC, ale większy współczynnik szumów i nieliniowość.
3. **Wzmacniacze ramanowskie (RFA)** – wykorzystują wymuszone rozpraszanie Ramana w samym światłowodzie transmisyjnym (wzmacnianie rozłożone). Mogą pracować dla dowolnej długości fali (dobieranej falą pompy), zapewniają bardzo niski efektywny współczynnik szumów.
4. *(Ponadto wzmacniacze parametryczne OPA, oparte na mieszaniu czterech fal).*

**Główne parametry:**
- **wzmocnienie** $G = 10\log_{10}(P_{\text{wy}}/P_{\text{we}})\ [\text{dB}]$,
- **pasmo wzmocnienia** (zakres $\lambda$, w którym $G$ nie spada poniżej $G_{\max} - 3\ \text{dB}$) oraz płaskość widma wzmocnienia,
- **współczynnik szumów ($NF$)** – degradacja stosunku SNR (głównie przez wzmocnioną emisję spontaniczną, **ASE**); teoretyczna granica kwantowa dla dużego wzmocnienia to $3\ \text{dB}$, typowo EDFA: $4\text{–}6\ \text{dB}$,
- **moc wyjściowa nasycenia ($P_{\text{sat}}$)** – moc, przy której wzmocnienie spada o $3\ \text{dB}$,
- **zależność wzmocnienia od polaryzacji (PDG)** – dla EDFA praktycznie zerowa.

---

### 5. Definicja modułu, zalety i wady modułowego konstruowania sprzętu elektronicznego

**Moduł** to funkcjonalnie, konstrukcyjnie i elektrycznie wyodrębniony podzespół (blok) urządzenia elektronicznego o znormalizowanych interfejsach (mechanicznych i elektrycznych), który można niezależnie projektować, produkować, testować, wymieniać i wykorzystywać w różnych systemach.

**Zalety:**
- skrócenie czasu projektowania i wprowadzenia produktu na rynek (równoległa praca zespołów),
- wielokrotne wykorzystanie sprawdzonych bloków w różnych urządzeniach,
- ułatwienie testowania, diagnostyki i serwisu (wymiana całego uszkodzonego modułu – niski MTTR),
- skalowalność i łatwość modernizacji sprzętu (np. karty rozszerzeń, rack 19"),
- ograniczenie kosztów produkcji poprzez standaryzację i produkcję seryjną typowych modułów,
- możliwość łatwego ekranowania bloków wrażliwych/generujących zakłócenia.

**Wady:**
- większe gabaryty i masa (dodatkowe złącza, obudowy, mocowania),
- wyższy koszt jednostkowy na małych układach (koszt złączy i dodatkowych PCB),
- niższa niezawodność połączeń (złącza rozłączne są częstym źródłem awarii),
- pogorszenie parametrów elektrycznych (pasożytnicze $R, L, C$ na złączach, problemy z integralnością sygnałów w.cz. i EMC),
- trudniejsze odprowadzanie ciepła z wnętrza gęsto upakowanej konstrukcji modułowej.

---

### 6. Technologie i poziomy montażu sprzętu elektronicznego

**Poziomy montażu (hierarchia opakowań elektronicznych):**
- **Poziom 0:** struktura krzemowa (układ scalony, chip) i połączenia wewnątrz struktury.
- **Poziom 1:** obudowanie chipu (*chip-to-package*) – połączenia drutowe (*wire bonding*), *flip-chip* (BGA/C4), TAB oraz hermetyzacja.
- **Poziom 2:** montaż komponentów na płytce drukowanej (PCB).
- **Poziom 3:** łączenie pakietów/płytek PCB ze sobą (płyta główna, *backplane*, złącza, taśmy kablowe).
- **Poziom 4:** umieszczenie podzespołów w obudowie końcowej / szafie (np. rack 19") wraz z zasilaniem, chłodzeniem i panelami.

**Technologie montażu (głównie poziom 2):**
- **THT (przewlekany):** wyprowadzenia przechodzą przez metalizowane otwory; duża wytrzymałość mechaniczna, łatwy montaż ręczny i serwis, duże wymiary i indukcyjności pasożytnicze.
- **SMT (powierzchniowy):** elementy lutowane do pól lutowniczych na powierzchni PCB; duża gęstość upakowania, montaż dwustronny, pełna automatyzacja, lepsze parametry w.cz.
- **Mieszany:** łączenie SMT (większość układów) z THT (elementy mocy, duże złącza).
- **Zaawansowane / bezpośrednie:** *Chip-on-Board* (COB – klejenie chipu do PCB i *wire bonding*), *Flip-Chip*, CSP, 2.5D/3D (TSV – przelotki przezkrzemowe), *embedded components* (elementy wbudowane wewnątrz laminatu).

---

### 7. Połączenia elektryczne stałe i rozłączne, warunki ich realizacji

**Połączenia stałe (nierozłączne)** – rozłączenie wymaga zniszczenia połączenia lub użycia specjalistycznych narzędzi/procesu:
- **lutowane** (miękkie i twarde) – wymagają czystych, zwilżalnych powierzchni, topnika, odpowiedniej temperatury i czasu (utworzenie warstwy międzymetalicznej, brak „zimnych lutów”),
- **spawane / zgrzewane** (np. zgrzewanie ultradźwiękowe w *wire bonding*, zgrzewanie taśm baterii),
- **zaciskane (krimp)** – odkształcenie plastyczne tulejki na żyle przewodu (gazoszczelne połączenie przy właściwej sile i matrycy),
- **owijane (*wire-wrap*)** i **wciskane (*press-fit*)**,
- **klejone** (kleje przewodzące ECA – np. przy niskich temperaturach procesu).

**Połączenia rozłączne** – umożliwiają wielokrotne łączenie i rozłączanie bez uszkodzeń:
- złącza wtykowe (kołek–gniazdo, krawędziowe, USB, BNC, FPC),
- połączenia śrubowe / zaciskowe (listwy, oczka kablowe),
- styki przekaźników i przełączników.

**Warunki poprawnej realizacji:**
- niska i stabilna w czasie rezystancja styku (zależna od materiału – pokrycia Au, Ag, Sn – oraz siły docisku),
- odporność na korozję, utlenianie i korozję cierną (*fretting*) – unikanie pary galwanicznej metali o dużym potencjale elektrochemicznym,
- wytrzymałość mechaniczna na wibracje, naprężenia i określoną liczbę cykli łączeń,
- dopasowanie prądowe, napięciowe (odstępy izolacyjne) oraz impedancyjne (dla sygnałów w.cz.).

---

### 8. Podstawowe mechanizmy wykorzystywane do chłodzenia urządzeń elektronicznych

Celem jest utrzymanie temperatury złącza ($T_j$) poniżej dopuszczalnej granicy ($T_{j,\max}$), minimalizując opór cieplny: $T_j = T_a + P \cdot R_{\text{th},ja}$.

Mechanizmy chłodzenia:
1. **Przewodzenie (kondukcja):** transport ciepła ze struktury przez obudowę, materiały termoprzewodzące (TIM: pasty, pady, grafen) do radiatora, metalowej obudowy lub płaszczyzn miedzi PCB (przelotki termiczne).
2. **Konwekcja:**
   - **swobodna (naturalna):** ruch powietrza wymuszony różnicą gęstości (dla mniejszych mocy),
   - **wymuszona:** wentylatory, dmuchawy, chłodzenie cieczą (bloki wodne, pompy) – znacznie większy współczynnik przejmowania ciepła $h$.
3. **Promieniowanie cieplne:** oddawanie energii falami podczerwonymi (prawo Stefana-Boltzmanna $P \propto \varepsilon T^4$). Istotne w próżni, kosmosie oraz przy wyższych temperaturach obudowy (stąd czernienie/anodowanie radiatorów w celu zwiększenia emisyjności $\varepsilon$).
4. **Przemiany fazowe:**
   - **rurki cieplne (*heat pipes*) i komory parowe (*vapor chambers*)** – odparowanie cieczy roboczej w gorącym miejscu, transport pary i skraplanie w radiatorze,
   - chłodzenie immersyjne dwufazowe (wrzenie cieczy dielektrycznej).
5. **Chłodzenie termoelektryczne (ogniwa Peltiera):** pompa ciepła wykorzystująca prąd elektryczny (pozwala zejść poniżej temperatury otoczenia, ale ma małą sprawność i sama wydziela dodatkowe ciepło).

---

### 9. Krzywa intensywności uszkodzeń sprzętu elektronicznego. Miary niezawodności

**Krzywa intensywności uszkodzeń (krzywa wannowa)** przedstawia funkcję $\lambda(t)$ w czasie eksploatacji i składa się z trzech okresów:
1. **Okres wczesnych uszkodzeń (chorób dziecięcych):** $\lambda(t)$ maleje. Przyczyna: ukryte wady produkcyjne, materiałowe i montażowe (eliminowane przez wygrzewanie wstępne – *burn-in*).
2. **Okres normalnej eksploatacji:** $\lambda(t) \approx \text{const}$. Występują wyłącznie uszkodzenia losowe (nagłe). Rozkład czasu pracy to rozkład wykładniczy.
3. **Okres zużycia i starzenia:** $\lambda(t)$ rośnie. Przyczyna: procesy degradacyjne (elektromigracja, zmęczenie lutów, wysychanie kondensatorów elektrolitycznych).

**Stosowane miary niezawodności:**
- **Funkcja niezawodności $R(t)$:** prawdopodobieństwo bezawaryjnej pracy w przedziale $[0, t]$:
  $$R(t) = e^{-\int_0^t \lambda(\tau)d\tau} \xrightarrow{\lambda=\text{const}} e^{-\lambda t}$$
- **Funkcja zawodności $F(t) = 1 - R(t)$:** prawdopodobieństwo uszkodzenia do chwili $t$.
- **Intensywność uszkodzeń $\lambda(t)$:** warunkowa gęstość prawdopodobieństwa uszkodzenia w chwili $t$, pod warunkiem pracy do $t$: $\lambda(t) = -\frac{1}{R(t)}\frac{dR(t)}{dt}$ (wyrażana np. w **FIT** – liczba uszkodzeń na $10^9$ godzin).
- **MTTF** (*Mean Time To Failure*): średni czas do pierwszego uszkodzenia (elementy nienaprawialne); dla $\lambda=\text{const}$: $\text{MTTF} = 1/\lambda$.
- **MTBF** (*Mean Time Between Failures*): średni czas między kolejnymi uszkodzeniami (systemy naprawialne): $\text{MTBF} = \text{MTTF} + \text{MTTR}$.
- **MTTR** (*Mean Time To Repair*): średni czas naprawy.
- **Gotowość ($A$, *Availability*):** $A = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$ (lub $\frac{\text{MTTF}}{\text{MTTF}+\text{MTTR}}$).

---

### 10. Style projektowania układów scalonych

| Styl projektowania | Opis | Zalety | Wady | Zastosowania |
|---|---|---|---|---|
| **Full-Custom** | Ręczny dobór wymiarów każdego tranzystora i jego topografii | Najlepsze parametry (szybkość, moc, powierzchnia) | Bardzo długi czas, wysoki koszt NRE | Układy analogowe/RF, pamięci, kluczowe bloki CPU |
| **Standard-Cell** | Układ składany z biblioteki gotowych komórek (bramki, przerzutniki) o stałej wysokości | Dobry kompromis koszt/wydajność, wysoka automatyzacja (P&R) | Kosztowne maski, mniejsza gęstość niż Full-Custom | Cyfrowe ASIC, SoC |
| **Gate Array / Sea of Gates** | Prefabrykowana matryca tranzystorów; projektuje się tylko warstwy metalizacji | Niższy koszt masek, krótszy czas realizacji niż Standard-Cell | Gorsze wykorzystanie powierzchni i szybkość | Małe i średnie serie ASIC |
| **FPGA / CPLD** | Układy programowalne przez użytkownika (LUT, matryca połączeń) | Brak NRE, natychmiastowa modyfikowalność, szybkie prototypowanie | Większy pobór mocy, niższa częstotliwość, wysoki koszt jednostkowy przy masowej produkcji | Prototypowanie, systemy telekom., średnie serie |
| **Projektowanie z bloków IP / SoC** | Łączenie gotowych rdzeni (hard/soft/firm IP) | Ekstremalne skrócenie czasu projektowania złożonych systemów | Koszt licencji, wyzwania z weryfikacją i integracją | Nowoczesne procesory mobilne, IoT, AI |

---

### 11. Porównanie statycznych i dynamicznych układów kombinacyjnych CMOS

| Cecha | Statyczne CMOS | Dynamiczne CMOS (np. Domino) |
|---|---|---|
| **Liczba tranzystorów** dla bramki $N$-wejściowej | $2N$ (sieć PDN z nMOS + sieć PUN z pMOS) | $N + 2$ (PDN + tranzystor ładowania i ewaluacji taktowane zegarem) |
| **Zegar** | Nie wymaga zegara | Wymaga faz **wstępnego ładowania (precharge)** i **ewaluacji (evaluate)** |
| **Szybkość i pojemność wejściowa** | Niższa (większa pojemność wejściowa z uwagi na tranzystory pMOS) | Wyższa (mniejsza pojemność wejściowa i mniejsza liczba tranzystorów szeregowych w PUN) |
| **Powierzchnia** | Większa | Mniejsza |
| **Pobór mocy** | Brak statycznego (poza upływem), mniejsza aktywność przełączeń | Większa aktywność przełączeń (wyładowywanie i ładowanie w każdym takcie) |
| **Odporność na zakłócenia** | Bardzo wysoka (pełne przyciąganie do $V_{DD}$ / GND) | Niska (wrażliwość na *charge sharing*, sprzężenia pojemnościowe, prądy upływu) |
| **Minimalna częstotliwość** | Brak ograniczenia (praca statyczna) | Wymaga minimalnej $f_{\text{clk}}$ (utrzymanie ładunku w węźle dynamicznym) |
| **Ograniczenia logiczne** | Dowolna funkcja logiczna | W wersji Domino tylko logika nieodwracająca (monotoniczne przejścia) |

---

### 12. Porównanie statycznych (SRAM) i dynamicznych (DRAM) pamięci półprzewodnikowych

| Cecha | SRAM (Static RAM) | DRAM (Dynamic RAM) |
|---|---|---|
| **Budowa komórki** | Najczęściej 6 tranzystorów (6T – dwa sprzężone inwertery + 2 tranzystory dostępowe) | 1 tranzystor + 1 kondensator (1T1C) |
| **Sposób przechowywania bitu** | Stan zatrzasku (bistabilny przerzutnik) | Ładunek elektryczny na kondensatorze |
| **Odświeżanie** | Nie wymaga | **Wymaga okresowego odświeżania** (co ok. 64 ms z uwagi na upływy) |
| **Gęstość upakowania** | Mała (duża powierzchnia komórki) | Bardzo duża |
| **Koszt na bit** | Wysoki | Bardzo niski |
| **Szybkość dostępu** | Bardzo duża (rzędu ns i mniej) | Wolniejsza (rzędu dziesiątek ns, odczyt destrukcyjny wymaga zapisu zwrotnego) |
| **Pobór mocy** | Bardzo mały w spoczynku (upływy), przy dużej $f$ wyższy | Ciągły pobór mocy na cykle odświeżania |
| **Zastosowania** | Pamięci podręczne procesorów (cache L1–L3), rejestry, wbudowane RAM w MCU/FPGA | Pamięć główna (operacyjna) komputerów, serwerów, kart graficznych (DDR, HBM) |

---

### 13. Porównanie właściwości analogowych układów scalonych bipolarnych i CMOS

| Parametr / cecha | Układy bipolarne (BJT) | Układy CMOS |
|---|---|---|
| **Transkonduktancja ($g_m$)** | Duża dla danego prądu: $g_m = I_C / V_T$ | Mniejsza: $g_m = \sqrt{2 \mu C_{ox} \frac{W}{L} I_D} = \frac{2I_D}{V_{OV}}$ |
| **Prąd wejściowy (polaryzacji)** | Niezerowy ($I_B = I_C/\beta$, pogarsza impedancję wejściową) | Praktycznie zerowy (bramka izolowana tlenkiem, $R_{\text{we}} \to \infty$) |
| **Napięcie niezrównoważenia ($V_{\text{os}}$)** | Bardzo małe (dobre dopasowanie par BJT) | Większe (silniejsza zależność od tolerancji $V_{th}$ i $W/L$) |
| **Szumy $1/f$ (migotania)** | Niskie (przewodzenie objętościowe) | Znacznie wyższe (pułapki na granicy $\text{Si–SiO}_2$) |
| **Szybkość / pasmo** | Bardzo wysoka $f_T$ (szczególnie SiGe HBT) | Bardzo dobra w głębokim submikronie, ale przy wyższych napięciach gorsza niż BJT |
| **Właściwości jako klucz** | Gorsze (niezerowe $V_{CE,\text{sat}}$) | Doskonałe (brak napięcia offsetu, praca *rail-to-rail*) |
| **Pobór mocy / integracja z logiką** | Wyższy pobór mocy, trudna integracja z gęstą logiką | Niski pobór mocy, idealna integracja w układach *mixed-signal* / SoC |

*Kompromisem jest technologia **BiCMOS**, łącząca zalety obu w jednym układzie.*

---

### 14. Przyczyny niezrównoważenia we wzmacniaczach operacyjnych i jak im przeciwdziałać

Niezrównoważenie (*offset*) oznacza, że przy zwartych i uziemionych wejściach ($V_{id} = 0$) na wyjściu pojawia się niezerowe napięcie (sprowadzone do wejścia jako **napięcie niezrównoważenia $V_{os}$** oraz **prądowe niezrównoważenie $I_{os}$**).

**Przyczyny:**
- **systematyczne:** asymetria projektu (layoutu), różnice prądów gałęzi stopnia wejściowego, wpływ kolejnego stopnia wzmacniającego, gradienty temperatury na strukturze krzemowej,
- **losowe (niedopasowanie technologiczne):** statystyczne wahania stężenia domieszek, grubości tlenku, wymiarów fotolitograficznych (prowadzące do $\Delta V_{th}$, $\Delta \beta$, $\Delta R$),
- **zewnętrzne:** różnice rezystancji widzianych z obu wejść ($I_B \cdot \Delta R$), dryft termiczny i czasowy (starzenie), naprężenia mechaniczne obudowy.

**Przeciwdziałanie:**
- **na etapie projektowania IC:**
  - symetryczny układ topograficzny pary różnicowej (*common-centroid*, *interdigitation*), tranzystory pozorowe (*dummy*),
  - zwiększanie powierzchni tranzystorów pary wejściowej (wg prawa Pelgroma: $\sigma(\Delta V_{th}) \propto 1/\sqrt{WL}$),
  - trymowanie laserowe rezystorów lub bezpieczników (*fuse/zener-zap*),
  - techniki korekcji dynamicznej: **auto-zeroing** oraz **chopper stabilization** (modulacja i przesunięcie offsetu i szumu $1/f$ poza pasmo sygnału).
- **na etapie aplikacji układowej:**
  - stosowanie precyzyjnych wzmacniaczy (np. zero-drift),
  - wyrównanie rezystancji dla obu wejść ($R_+ = R_1 \parallel R_2$),
  - zewnętrzne potencjometry zerowania (piny *offset null*) lub programowa kalibracja w domenie cyfrowej.

---

### 15. Mechanizmy poboru mocy cyfrowych układów CMOS

Całkowity pobór mocy cyfrowego układu CMOS to suma trzech składowych:
$$P_{\text{tot}} = P_{\text{dyn}} + P_{\text{sc}} + P_{\text{stat}}$$

1. **Moc dynamiczna (przełączania pojemności obciążenia):**
   $$P_{\text{dyn}} = \alpha C_L V_{DD}^2 f$$
   gdzie $\alpha$ to współczynnik aktywności przełączeń (prawdopodobieństwo przejścia $0\to 1$ w takcie), $C_L$ – pojemność obciążenia (bramki i połączenia), $V_{DD}$ – napięcie zasilania, $f$ – częstotliwość taktowania. Zwykle dominujący składnik (redukowany przez obniżanie $V_{DD}$, *clock gating*, redukcję $C_L$).
2. **Moc zwarciowa ($P_{\text{sc}}$):**
   Powstaje podczas przełączania sygnału wejściowego, gdy oba tranzystory (nMOS i pMOS) są chwilowo jednocześnie otwarte, tworząc ścieżkę prądu bezpośrednio z $V_{DD}$ do GND:
   $$P_{\text{sc}} \propto I_{\text{peak}} V_{DD} t_r f$$
   Zależy od czasu narastania/opadania zboczy ($t_r, t_f$).
3. **Moc statyczna (prądów upływu, $P_{\text{stat}} = I_{\text{leak}} V_{DD}$):**
   W nowoczesnych technologiach (nanometrowych) staje się krytyczna. Główne źródła:
   - prąd podprogowy (*subthreshold leakage*) – wykładniczo rośnie wraz ze zmniejszaniem $V_{th}$ i wzrostem temperatury,
   - prąd tunelowania przez ultracienki tlenek bramkowy (ograniczany przez dielektryki high-$\kappa$),
   - prądy upływu złącz p-n (zaporowych) oraz GIDL (*Gate-Induced Drain Leakage*).
   Redukowana przez *power gating*, tranzystory o różnych $V_{th}$ (multi-$V_{th}$), polaryzację podłoża (*body biasing*).

---

### 16. Fotoniczne układy scalone (PIC)

**PIC (*Photonic Integrated Circuit*)** to układ integrujący wiele aktywnych i/lub pasywnych komponentów optycznych (falowody, modulatory, lasery, detektory, multipleksery, sprzęgacze) na jednym wspólnym podłożu półprzewodnikowym lub dielektrycznym.

**Zalety:**
- ogromna przepustowość i brak strat oporowych (RC) typowych dla połączeń elektrycznych,
- mały pobór energii na bit transmisji oraz małe opóźnienia,
- miniaturyzacja, mniejsza masa i większa stabilność mechaniczno-termiczna niż w optyce dyskretnej,
- odporność na zakłócenia elektromagnetyczne (EMI),
- skalowalność i niski koszt przy produkcji masowej (wykorzystanie technologii CMOS).

**Obszary zastosowań:**
- telekomunikacja i centra danych (transceivery koherentne 400G/800G/1.6T),
- czujniki i LiDAR (motoryzacja, przemysł),
- diagnostyka medyczna i biosensory (lab-on-a-chip, OCT),
- fotoniczne obliczenia optyczne i akceleratory AI oraz optyczne przetwarzanie sygnałów mikrofalowych,
- fotonika kwantowa (komputery kwantowe, kryptografia QKD).

**Platformy technologiczne:**
- **Fotonika krzemowa (SiPh / SOI):** kompatybilna z liniami produkcyjnymi CMOS, duży kontrast współczynnika załamania ($\text{Si}/\text{SiO}_2$), doskonałe falowody i modulatory/fotodetektory $\text{Ge}$; brak efektywnej emisji światła (wymaga hybrydowej/heterogenicznej integracji laserów III-V).
- **Fosfek indu (InP):** monolityczna integracja elementów aktywnych (lasery, wzmacniacze SOA, modulatory, fotodetektory) w oknach telekomunikacyjnych $1310/1550\ \text{nm}$; wyższy koszt.
- **Azotek krzemu ($\text{Si}_3\text{N}_4$ / SiN):** bardzo małe straty propagacji ($\sim\text{dB/m}$), szerokie okno przezroczystości (od widzialnego do IR), duża moc optyczna; platforma pasywna (brak źródeł i modulatorów).
- **Niobian litu na izolatorze (LNOI):** silny efekt elektrooptyczny (Pockelsa) – ultraszybkie modulatory o niskim $V_\pi$.

---

### 17. Problem wyładowań elektrostatycznych (ESD) w projektowaniu układów scalonych

**ESD (*Electrostatic Discharge*)** to gwałtowny przepływ dużego prądu elektrycznego (rzędu kilku–kilkudziesięciu amperów) w ultrakrótkim czasie (nanosekundy) wywołany wyrównaniem potencjałów ładunku elektrostatycznego (napięcia od setek V do kilkudziesięciu kV).

**Modele testowe ESD:**
- **HBM** (*Human Body Model*) – rozładowanie z ciała człowieka ($100\ \text{pF}, 1{,}5\ \text{k}\Omega$),
- **MM** (*Machine Model*) – kontakt z maszyną ($200\ \text{pF}, 0\ \Omega$),
- **CDM** (*Charged Device Model*) – rozładowanie samego naładowanego układu scalonego (najszybszy, najbardziej niszczący w nowoczesnej automatyce).

**Zagrożenia:** przebicie dielektryka (ultracienkiego tlenku bramkowego MOS) i termiczne uszkodzenie/stopienie złącz p-n oraz ścieżek metalizacji.

**Zabezpieczenia w projektowaniu IC:**
- specjalne **struktury ochronne ESD na wszystkich pinach (padach I/O oraz zasilania):**
  - diody zabezpieczające (kierujące prąd do szyn $V_{DD}$ / GND),
  - tranzystory **GGNMOS** (*Gate-Grounded nMOS*) wykorzystujące lawinowe przejście w tryb *snapback*,
  - tyrystory **SCR** (bardzo duża wydajność prądowa na małą powierzchnię),
  - aktywne układy zwierające szynę zasilania (**power clamps** z detektorem RC),
- rezystory ograniczające prąd szeregowy na wejściach,
- staranny layout (szeroka metalizacja, brak ostrych narożników, odpowiednie odstępy od chronionych układów, pierścienie ochronne ograniczające ryzyko zatrzasku *latch-up*).

---

### 18. Problem integracji układów cyfrowych i analogowych w jednym systemie SoC

Integracja bloków cyfrowych (CPU, pamięć, szybkie interfejsy) i wrażliwych bloków analogowych/RF (ADC/DAC, PLL, wzmacniacze LNA) w jednym układzie (*mixed-signal* SoC) rodzi istotne konflikty:

1. **Przenikanie szumów przez wspólne podłoże krzemowe (*substrate coupling*):** szybkie przełączenia milionów bramek cyfrowych wstrzykują prądy do podłoża, zakłócając czułe węzły analogowe.
2. **Zakłócenia na liniach zasilania i masy (SSN – *Simultaneous Switching Noise*, spadek $IR$ i efekt $L\frac{di}{dt}$):** wspólne piny i ścieżki prowadzą do przesłuchów zasilania.
3. **Konflikt technologiczny:** układy cyfrowe optymalizuje się pod kątem minimalnego rozmiaru, niskiego $V_{DD}$ i maksymalnej gęstości, natomiast analogowe wymagają większych napięć (zakres dynamiczny), wysokiej liniowości, precyzyjnych elementów pasywnych ($R, C, L$ o dużym $Q$) i grubszych tlenków.
4. **Efekty termiczne i elektromagnetyczne (EMI):** bloki cyfrowe silnie nagrzewają strukturę (zmieniając punkty pracy i wywołując dryft offsetu w blokach analogowych).
5. **Trudność weryfikacji i modelowania:** konieczność jednoczesnej symulacji zdarzeniowej (cyfrowej) i ciągłej (analogowej) oraz ekstrakcji pasożytnictw podłoża.

**Metody łagodzenia:**
- oddzielne domeny zasilania i masy (łączone w jednym punkcie lub poprzez filtry/koraliki ferrytowe),
- pierścienie ochronne (*guard rings*), głęboka izolacja rowkowa (DTI), procesy triple-well (izolowane studnie p dla analogu),
- fizyczna separacja bloków na krzemie,
- stosowanie topologii różnicowych w części analogowej (duży CMRR i PSRR).

---

### 19. Sprzężenie zwrotne i jego rola w układach elektronicznych

**Sprzężenie zwrotne** polega na przekazaniu części sygnału wyjściowego (napięcia lub prądu) z powrotem na wejście układu, gdzie sumuje się on (dodatnio lub ujemnie) z sygnałem wejściowym. Dla pętli o wzmocnieniu otwartym $A$ i współczynniku sprzężenia $\beta$:
$$A_f = \frac{A}{1 \pm A\beta}$$
(znak $+$ odpowiada sprzężeniu ujemnemu, znak $-$ dodatniemu).

**Ujemne sprzężenie zwrotne ($1 + A\beta > 1$):**
- stabilizuje wzmocnienie (dla $A\beta \gg 1$: $A_f \approx 1/\beta$, niezależnie od rozrzutu parametrów tranzystorów i temperatury),
- poszerza pasmo przenoszenia (kosztem wzmocnienia – stały iloczyn wzmocnienia i pasma GBP),
- zmniejsza zniekształcenia nieliniowe i szumy generowane w torze (wzmocnienie pętli tłumi błędy),
- kształtuje impedancję wejściową i wyjściową (zależnie od konfiguracji: szeregowe/równoległe na wejściu i wyjściu – 4 topologie).

**Dodatnie sprzężenie zwrotne ($1 - A\beta \to 0$):**
- wykorzystywane do realizacji **generatorów sinusoidalnych** (spełnienie kryterium Barkhausena: $A\beta = 1$, tj. $|A\beta|=1$ oraz przesunięcie fazy $2\pi n$),
- układy bistabilne (przerzutniki) i komparatory z histerezą (przerzutnik Schmitta),
- niezamierzone dodatnie sprzężenie (np. przez opóźnienia fazowe) prowadzi do **utraty stabilności** (wzbudzenia) wzmacniaczy.

---

### 20. Budowa i zasada działania wybranego bloku analogowego (zwierciadło prądowe / wzmacniacz różnicowy)

*Poniżej opisano oba bloki (na egzaminie wystarczy dokładnie omówić jeden wybrany).*

#### A. Podstawowe źródło (zwierciadło) prądowe MOS
- **Budowa:** dwa dopasowane tranzystory nMOS ($M_1, M_2$) o połączonych bramkach i źródłach; w $M_1$ dren jest zwarty z bramką (połączenie diodowe), zasilany prądem odniesienia $I_{\text{ref}}$.
- **Zasada działania:** $M_1$ pracuje w nasyceniu i wymusza napięcie $V_{GS}$ odpowiadające prądowi $I_{\text{ref}}$. Ponieważ $V_{GS2} = V_{GS1}$, tranzystor $M_2$ (o ile pozostaje w nasyceniu, $V_{DS2} \ge V_{GS} - V_{th}$) powiela prąd:
  $$I_{\text{wy}} = I_{\text{ref}} \frac{(W/L)_2}{(W/L)_1}$$
- **Parametry i ulepszenia:** rezystancja wyjściowa podstawowego układu to $r_{o2}$. Z powodu modulacji długości kanału ($\lambda$) prąd zależy nieco od $V_{DS2}$. Poprawę uzyskuje się przez konfigurację **kaskodową** (zwiększa $R_{\text{wy}} \approx g_m r_o^2$) lub układ Wilsona.

#### B. Para różnicowa (wzmacniacz różnicowy)
- **Budowa:** dwa identyczne tranzystory ($M_1, M_2$) o połączonych źródłach zasilanych ze źródła prądu stałego $I_{SS}$ (prąd ogonowy) oraz symetryczne obciążenia ($R_D$ lub obciążenie aktywne – zwierciadło prądowe).
- **Zasada działania:** przy symetrycznym wysterowaniu sygnałem różnicowym ($v_{id} = v_1 - v_2$) prąd $I_{SS}$ dzieli się między gałęzie, dając wzmocnienie różnicowe $A_d = g_m R_D$. Dla sygnału wspólnego ($v_{icm} = \frac{v_1+v_2}{2}$) wysoka rezystancja źródła $R_{SS}$ silnie tłumi zmiany prądu, zapewniając małe wzmocnienie wspólne $A_c \approx \frac{-R_D}{2R_{SS}}$ i wysoki współczynnik **CMRR** ($|A_d/A_c|$).

---

### 21. Stopnie wzmacniające jednotranzystorowe (WE, WD, WK, WZ)

*(Uwaga: w pytaniu zestawiono oznaczenia dla BJT: **WE** – wspólny emiter, **WK** – wspólny kolektor, oraz dla MOS: **WD** – wspólny dren, **WZ** – wspólne źródło. Poniżej ujęto wszystkie konfiguracje wraz z odpowiednikami BJT/MOS.)*

| Konfiguracja | Odpowiednik BJT / MOS | Wzmocnienie napięciowe $A_u$ | Wzmocnienie prądowe $A_i$ | $R_{\text{we}}$ | $R_{\text{wy}}$ | Odwraca fazę? | Zastosowanie |
|---|---|---|---|---|---|---|---|
| **WE / WZ** | Wspólny emiter / Wspólne źródło | Duże ($-g_m (R_C \parallel r_o)$) | Duże (BJT: $\beta$, MOS: $\infty$) | Średnia (BJT) / b. duża (MOS) | Średnia/duża ($\approx R_C / R_D$) | **Tak ($180^\circ$)** | Główne stopnie wzmacniające |
| **WK / WD** | Wspólny kolektor / Wspólny dren (wtórnik) | $\approx 1$ (nieco $< 1$) | Duże | Duża / b. duża | **Mała** ($\approx 1/g_m$) | Nie | Bufory napięciowe, dopasowanie impedancji |
| **WB / WG** | Wspólna baza / Wspólna bramka | Duże ($+g_m R_C$) | $\approx 1$ | **Mała** ($\approx 1/g_m$) | Duża | Nie | Wzmacniacze w.cz. (brak efektu Millera), kaskody |

**Podobieństwa:** ten sam element czynny polaryzowany w obszarze aktywnym / nasycenia, podobne mechanizmy ograniczania pasma.  
**Różnice:** wybór wspólnej elektrody determinuje impedancje, odwracanie fazy oraz efekt pojemności Millera (najbardziej uciążliwy w WE/WZ).

---

### 22. Budowa i zasada działania podstawowych układów przerzutników

**Przerzutnik** to element bistabilny zdolny przechowywać 1 bit informacji.

1. **RS (SR) – Set/Reset:** zbudowany z dwóch skrośnie sprzężonych bramek NOR (lub NAND z wejściami zanegowanymi). Wejście $S=1$ ustawia $Q=1$, $R=1$ zeruje $Q=0$. Stan $S=R=1$ (dla NOR) jest zabroniony/nieokreślony (utrata komplementarności wyjść i niepewny stan po powrocie do $00$).
2. **D (Data/Delay):** powstaje z przerzutnika RS poprzez podłączenie $S=D$ i $R=\overline{D}$ (eliminuje stan zabroniony). W wersji synchronicznej (wyzwalanej zboczem zegara, zwykle architektura **Master-Slave** – dwa zatrzaski połączone kaskadowo i taktowane przeciwnymi fazami CLK) przepisuje stan $D$ na wyjście $Q$ tylko w chwili aktywnego zbocza CLK.
3. **JK:** uniwersalny przerzutnik synchroniczny; eliminuje stan zabroniony RS: dla $J=K=0$ pamięta, $J=1, K=0$ ustawia, $J=0, K=1$ zeruje, **$J=K=1$ zmienia stan na przeciwny (toggle)**.
4. **T (Toggle):** powstaje z JK przez zwarcie wejść $J=K=T$ (lub z D przez sprzężenie $D = Q \oplus T$). Dla $T=1$ dzieli częstotliwość zegara przez 2 (podstawa liczników asynchronicznych i synchronicznych).

---

### 23. Zasada działania pętli fazowej (PLL) oraz jej właściwości

**PLL (*Phase-Locked Loop*)** to zamknięty układ regulacji fazy, który synchronizuje częstotliwość i fazę generatora lokalnego (VCO) z sygnałem odniesienia.

**Budowa:**
1. **Detektor fazy (PD / PFD):** porównuje fazę sygnału wejściowego $f_{\text{ref}}$ i sygnału zwrotnego $f_{\text{fb}}$, generując sygnał błędu proporcjonalny do różnicy faz $\Delta \phi$.
2. **Filtr pętlowy (LPF, często z pompą ładunkową CP):** uśrednia impulsy z PD i kształtuje napięcie sterujące $V_{\text{ctrl}}$, decydując o dynamice i stabilności pętli.
3. **Generator sterowany napięciem (VCO):** wytwarza sygnał o częstotliwości zależnej od $V_{\text{ctrl}}$ ($\omega_{\text{wy}} = \omega_0 + K_{VCO} V_{\text{ctrl}}$).
4. *(Opcjonalny)* **Dzielnik częstotliwości ($\div N$)** w gałęzi sprzężenia zwrotnego – wymusza w stanie synchronizacji zależność $f_{\text{wy}} = N \cdot f_{\text{ref}}$.

**Właściwości i zastosowania:**
- **pasmo chwytania (capture range):** zakres częstotliwości, z którego rozsynchronizowana pętla potrafi się zsynchronizować,
- **pasmo trzymania (hold/lock range):** szerszy zakres, w którym już zsynchronizowana pętla utrzymuje blokadę,
- filtrowanie jittera (filtr dolnoprzepustowy dla szumów wejścia, górnoprzepustowy dla szumów VCO),
- zastosowania: syntezery częstotliwości (RF, zegary CPU/MCU), odzyskiwanie zegara i danych (CDR), demodulatory FM/PSK.

---

### 24. Budowa i zasada działania generatorów opartych na niestabilności, w tym generatorów kwarcowych

Generatory sinusoidalne wykorzystują **dodatnie sprzężenie zwrotne** celowo prowadzące do niestabilności liniowej, aż do ograniczenia amplitudy przez nieliniowość układu (spełnienie warunku **Barkhausena**: $|A(j\omega_0)\beta(j\omega_0)| = 1$ oraz $\arg(A\beta) = 2\pi n$).

- **Generatory RC (np. mostek Wiena, przesuwnik fazowy):** do małych i średnich częstotliwości (Hz–MHz).
- **Generatory LC (np. Colpittsa, Hartleya, Clappa):** obwód rezonansowy LC zapewnia przesunięcie fazy i selektywność (częstotliwości radiowe MHz–GHz).
- **Generatory relaksacyjne:** oparte na ładowaniu/rozładowaniu kondensatora i komparatorze z histerezą (przebiegi prostokątne, trójkątne).
- **Generatory kwarcowe:** wykorzystują piezoelektryczny rezonator kwarcowy (np. w zmodyfikowanym układzie Pierce'a lub Colpittsa). Rezonator w pobliżu częstotliwości rezonansu zachowuje się jak element indukcyjny o **ekstremalnie dużej dobroci $Q$** (rzędu $10^4\text{–}10^6$). Dwa rezonanse: szeregowy $f_s$ i równoległy $f_p$ (bardzo blisko siebie, gdzie impedancja rośnie stromo). Zapewnia to wybitną stabilność częstotliwości (ppm) względem czasu, zasilania i temperatury (dodatkowo poprawianą w TCXO lub OCXO).

---

### 25. Metody otrzymywania światła białego w źródłach LED

1. **Konwersja luminescencyjna (dioda niebieska + luminofor):** najpopularniejsza i najsprawniejsza metoda. Chip LED (InGaN/GaN) emituje światło niebieskie ($\sim 450\ \text{nm}$), które częściowo pobudza żółty luminofor (np. YAG:Ce). Mieszanina niezaabsorbowanego niebieskiego i wyemitowanego żółtego daje światło białe. W celu poprawy współczynnika oddawania barw (CRI) i uzyskania ciepłej barwy dodaje się luminofor czerwony.
2. **Dioda UV + luminofory RGB:** chip ultrafioletowy (lub fioletowy) pobudza mieszaninę trzech luminoforów (czerwony, zielony, niebieski). Bardzo wysoki CRI i stabilność barwy, ale mniejsza sprawność kwantowa (większe przesunięcie Stokesa).
3. **Mieszanie światła z oddzielnych diod (RGB lub RGBW):** trzy niezależne chipy o różnych barwach we wspólnej obudowie. Brak strat na konwersji luminoforowej i możliwość dynamicznego strojenia temperatury barwowej, ale wyższy koszt sterownika, różne starzenie i charakterystyki temperaturowe poszczególnych diod.

---

### 26. Twierdzenia o źródłach zastępczych (Thévenina i Nortona)

Pozwalają zastąpić dowolny złożony liniowy obwód (aktywny lub pasywny) widziany z dwóch zacisków prostym obwodem zastępczym.

- **Twierdzenie Thévenina:** układ można zastąpić idealnym **źródłem napięciowym $E_T$** połączonym **szeregowo** z impedancją zastępczą $Z_T$.
  - $E_T = U_{oc}$ – napięcie na rozwartych zaciskach układu,
  - $Z_T$ – impedancja widziana z zacisków po wygaszeniu wszystkich źródeł niezależnych (napięciowe zwieramy, prądowe rozwieramy; jeśli są źródła sterowane, stosujemy metodę źródła testowego).
- **Twierdzenie Nortona:** układ można zastąpić idealnym **źródłem prądowym $J_N$** połączonym **równolegle** z impedancją zastępczą $Z_N$.
  - $J_N = I_{sc}$ – prąd płynący przez zwarte zaciski,
  - $Z_N = Z_T$.

**Związek równoważności:** $E_T = J_N \cdot Z_T$ oraz $J_N = E_T / Z_T$. Twierdzenia ułatwiają analizę wpływu zmiennego obciążenia oraz wyznaczanie warunku dopasowania maksymalnego transferu mocy ($Z_L = Z_T^*$).

---

### 27. Porównanie laserów półprzewodnikowych i laserów innych ciał stałych

| Cecha | Lasery półprzewodnikowe (diody laserowe, LD) | Lasery na ciele stałym (np. Nd:YAG, Ti:Szafir, włóknowe) |
|---|---|---|
| **Ośrodek czynny** | Złącze p-n / heterostruktura półprzewodnikowa (np. GaAs, InGaAs, GaN) | Dielektryk krystaliczny lub szkło domieszkowane jonami ziem rzadkich/metali przejściowych |
| **Pompowanie** | Bezpośrednio prądem elektrycznym | Optyczne (diody laserowe, lampy błyskowe) |
| **Rozmiary i sprawność** | Bardzo małe (mikrometry–milimetry), sprawność do 50–70% | Większe, sprawność niższa (choć w DPSS i włóknowych sięga 30–50%) |
| **Jakość wiązki** | Duża rozbieżność, wiązka eliptyczna/astygmatyczna (wymaga kolimacji) | Bardzo wysoka ($M^2 \approx 1$), wiązka kołowa |
| **Szerokość linii / koherencja** | Szersza (chyba że DFB/ECDL) | Bardzo wąska, duża długość koherencji |
| **Moc i energia impulsu** | Średnia w pojedynczym emiterze (do kilku W); duże moce w linijkach/stosach | Ogromne energie impulsów (Q-switching, mode-locking) i wysokie moce szczytowe (MW–PW) |
| **Modulacja** | Bardzo szybka, bezpośrednia prądem (GHz) | Zwykle wymaga modulatora zewnętrznego |
| **Zastosowania** | Telekomunikacja, napędy optyczne, LiDAR, pompowanie innych laserów | Obróbka materiałów (cięcie, spawanie), medycyna, spektroskopia, badania naukowe |

---

### 28. Detektory optyczne: klasyfikacja, konstrukcje, parametry

Przetwarzają sygnał optyczny na elektryczny.

**Klasyfikacja:**
- **Detektory fotonowe (kwantowe):** pochłonięcie fotonu bezpośrednio uwalnia nośniki ładunku (szybkie, selektywne widmowo): fotorezystory, fotodiody, fototranzystory, fotopowielacze (PMT).
- **Detektory termiczne:** pochłonięcie promieniowania podnosi temperaturę, zmieniając właściwość fizyczną (wolniejsze, szerokopasmowe): bolometry, termopary/termopile, detektory piroelektryczne.

**Konstrukcje fotodiod półprzewodnikowych:**
- **p-n:** podstawowa, dość powolna (dyfuzja nośników spoza obszaru zubożonego).
- **PIN:** niedomieszkowana warstwa samoistna (*intrinsic*) między p i n poszerza strefę zubożoną – wyższa czułość kwantowa, mniejsza pojemność złącza, duża szybkość.
- **APD (lawinowa):** silne pole elektryczne w obszarze powielania powoduje jonizację zderzeniową – wewnętrzne wzmocnienie $M$ (wyższa czułość dla słabych sygnałów).
- **SPAD:** dioda APD pracująca powyżej napięcia przebicia (tryb Geigera) – detekcja pojedynczych fotonów.
- **MSM** (Metal-Semiconductor-Metal): bardzo mała pojemność, ultraszybkie.

**Główne parametry:**
- **czułość (responsywność) $R = \frac{I_p}{P_{\text{opt}}} = \eta \frac{q\lambda}{hc}$** [A/W], gdzie $\eta$ to **sprawność kwantowa**,
- **prąd ciemny ($I_d$)** – prąd płynący bez oświetlenia (źródło szumu śrutowego),
- **NEP** (*Noise Equivalent Power*) – moc optyczna dająca SNR = 1 przy paśmie 1 Hz [$\text{W}/\sqrt{\text{Hz}}$],
- **detektywność znormalizowana $D^* = \frac{\sqrt{A\Delta f}}{\text{NEP}}$** [Jones],
- **pasmo przenoszenia / czas narastania**,
- **zakres widmowy** (ograniczony energią przerwy zabronionej $E_g$: $\lambda_c \approx 1{,}24 / E_g[\text{eV}]$ w $\mu\text{m}$).

---

### 29. Ogniwa fotowoltaiczne: materiały, konstrukcje i parametry

Ogniwo przekształca energię promieniowania słonecznego bezpośrednio w energię elektryczną (efekt fotowoltaiczny w złączu p-n).

**Materiały:**
- **I generacja (krzem krystaliczny):** monokrystaliczny (c-Si, sprawność do ~26%), polikrystaliczny (mc-Si, tańszy, ~20–22%).
- **II generacja (cienkowarstwowe):** krzem amorficzny (a-Si), tellurek kadmu (CdTe), CIGS (mniejsze zużycie materiału, elastyczne podłoża).
- **III generacja:** ogniwa wielozłączowe (tandemowe III-V, sprawność >40% w koncentratorach/kosmosie), ogniwa perowskitowe, barwnikowe (DSSC), organiczne (OPV).

**Konstrukcja klasycznego ogniwa Si:** teksturyzowana powierzchnia + warstwa przeciwodblaskowa ($\text{SiN}_x$), cienki emiter n+ z przednią siatką elektrod (busbary/fingery), baza typu p, tylna warstwa pasywująca/pole BSF (np. PERC, TOPCon, HJT) oraz tylny kontakt.

**Parametry (z charakterystyki $I\text{-}U$ w warunkach STC: $1000\ \text{W/m}^2$, $25^\circ\text{C}$, AM1.5):**
- **$I_{sc}$** – prąd zwarcia (proporcjonalny do natężenia światła),
- **$U_{oc}$** – napięcie obwodu otwartego (maleje z temperaturą),
- **MPP** (*Maximum Power Point*) – punkt mocy maksymalnej ($P_{\max} = I_{mp} U_{mp}$),
- **współczynnik wypełnienia (FF – *Fill Factor*):** $FF = \frac{I_{mp} U_{mp}}{I_{sc} U_{oc}}$,
- **sprawność konwersji:** $\eta = \frac{P_{\max}}{P_{\text{in}}} = \frac{I_{sc} U_{oc} FF}{G \cdot A}$.

---

### 30. Interpretacja fizyczna określenia funkcja falowa

**Funkcja falowa $\psi(\mathbf{r}, t)$** jest zespolonym rozwiązaniem równania Schrödingera i stanowi kompletny opis stanu kwantowego układu (np. cząstki). Sama w sobie nie jest wielkością bezpośrednio obserwowalną (nie ma bezpośredniego sensu fizycznego – może być ujemna lub zespolona).

Zgodnie z **interpretacją probabilistyczną Maxa Borna**, kwadrat modułu funkcji falowej:
$$|\psi(\mathbf{r}, t)|^2 = \psi^*(\mathbf{r}, t)\psi(\mathbf{r}, t)$$
określa **gęstość prawdopodobieństwa** znalezienia cząstki w położeniu $\mathbf{r}$ w chwili $t$. Prawdopodobieństwo znalezienia jej w nieskończenie małej objętości $dV$ wynosi $dP = |\psi(\mathbf{r},t)|^2 dV$.

**Warunki poprawnej fizycznie funkcji falowej:**
- **normalizacja:** $\iiint_{-\infty}^{\infty} |\psi(\mathbf{r}, t)|^2 dV = 1$ (cząstka musi się gdzieś znajdować),
- jednoznaczność, ciągłość oraz ciągłość pierwszej pochodnej (dla skończonego potencjału),
- skończoność w nieskończoności.

---

### 31. Dualizm falowo-korpuskularny. Przykładowe zjawisko

**Dualizm falowo-korpuskularny** to fundamentalna własność obiektów kwantowych (fotonów, elektronów i innych cząstek materii): w zależności od rodzaju oddziaływania (eksperymentu) przejawiają one właściwości **falowe** (interferencja, dyfrakcja) albo **korpuskularne** (zderzenia, przekazywanie dyskretnych kwantów energii i pędu).

Relacje łączące oba opisy (Einstein, de Broglie):
$$E = h\nu = \hbar\omega, \qquad p = \frac{h}{\lambda} = \hbar k$$

**Przykładowe zjawisko – doświadczenie z dwiema szczelinami (lub efekt fotoelektryczny):**
- **Efekt fotoelektryczny (korpuskularna natura światła):** światło padające na metal wybija elektrony wyłącznie wtedy, gdy częstotliwość $\nu$ przekroczy częstotliwość graniczną $\nu_0$ (niezależnie od natężenia światła). Energia kinetyczna elektronów spełnia równanie Einsteina: $E_{k,\max} = h\nu - W$ ($W$ – praca wyjścia). Dowodzi to, że energia światła jest skwantowana w postaci fotonów.
- **Doświadczenie Davissona-Germera (falowa natura elektronów):** wiązka elektronów ulega dyfrakcji na sieci krystalicznej niklu zgodnie z prawem Bragga, wykazując długość fali de Broglie’a $\lambda = h/p$.

---

### 32. Zależność przewodności półprzewodnika domieszkowanego od temperatury

Przewodność elektryczna wyraża się wzorem: $\sigma(T) = q(n(T)\mu_n(T) + p(T)\mu_p(T))$. Dla półprzewodnika domieszkowanego (np. typu n o koncentracji $N_D$) wyróżnia się **trzy charakterystyczne obszary temperatury**:

1. **Obszar niskich temperatur (wymrażania domieszek / jonizacji):** energia termiczna $k_B T$ jest za mała, by zjonizować wszystkie atomy domieszek. Ze wzrostem $T$ koncentracja $n(T)$ gwałtownie (wykładniczo) rośnie – **przewodność $\sigma$ silnie rośnie**.
2. **Obszar średnich temperatur (wyczerpania domieszek / użytkowy dla przyrządów):** praktycznie wszystkie domieszki są zjonizowane, a generacja pasmo–pasmo jest wciąż znikoma ($n \approx N_D = \text{const}$). Wzrost temperatury zwiększa drgania sieci krystalicznej (rozpraszanie na fononach), więc ruchliwość $\mu(T) \propto T^{-3/2}$ maleje – **przewodność $\sigma$ powoli maleje**.
3. **Obszar wysokich temperatur (przewodnictwa samoistnego):** gwałtownie rośnie termiczna generacja par elektron–dziura ($n_i(T) \propto T^{3/2} e^{-E_g / (2k_B T)}$), przewyższając $N_D$. Półprzewodnik traci cechy domieszkowego – **przewodność $\sigma$ gwałtownie rośnie** (grozi to przebiciem termicznym przyrządów).

---

### 33. Model pasmowy kontaktu dwóch ciał stałych (równowaga termodynamiczna, $U = 0$)

W stanie równowagi termodynamicznej bez napięcia zewnętrznego **poziom Fermiego ($E_F$) musi być stały** w całym układzie (wyrównanie potencjału elektrochemicznego).

- **Metal–metal:** po zetknięciu elektrony przepływają z metalu o mniejszej pracy wyjścia ($\Phi_1$) do metalu o większej pracy wyjścia ($\Phi_2$), aż zrównają się poziomy $E_F$. W pobliżu granicy gromadzi się cienka podwójna warstwa ładunku (ekranowanie Thomasa-Fermiego). Powstaje **napięcie kontaktowe (Wolty)** równe różnicy prac wyjścia podzielonej przez ładunek elementarny:
  $$V_k = \frac{\Phi_2 - \Phi_1}{q}$$
- **Metal–półprzewodnik:** ze względu na małą koncentrację nośników w półprzewodniku warstwa zubożona (lub wzbogacona) wnika głęboko w półprzewodnik, powodując zakrzywienie jego pasm ($E_c, E_v$). Napięcie kontaktowe wynosi $V_{bi} = \frac{\Phi_m - \Phi_s}{q}$.
  - Dla półprzewodnika typu n: gdy $\Phi_m > \Phi_s$, tworzy się **złącze prostujące (bariera Schottky’ego)** o wysokości $\Phi_B = \Phi_m - \chi_s$; gdy $\Phi_m < \Phi_s$ – **kontakt omowy** (brak bariery).
- **Półprzewodnik–półprzewodnik (złącze p-n):** dyfuzja dziur z obszaru p do n oraz elektronów z n do p odsłania nieruchome jony domieszek, tworząc warstwę ładunku przestrzennego i wewnętrzne pole elektryczne (przeciwdziałające dalszej dyfuzji). Pasma wyginają się płynnie (jeśli to homozłącze). Wbudowane napięcie kontaktowe (potencjał dyfuzyjny) wynosi:
  $$V_{bi} = \frac{k_B T}{q} \ln\left(\frac{N_A N_D}{n_i^2}\right) = \frac{\Phi_p - \Phi_n}{q}$$

---

### 34. Przykłady zjawisk i efektów kwantowo-mechanicznych w przyrządach półprzewodnikowych

1. **Tunelowanie kwantowe:** przejście cząstki przez barierę potencjału wyższą niż jej energia kinetyczna. Zastosowania: **dioda tunelowa (Esakiego)**, diody Zenera (przebicie tunelowe), pamięci **Flash/EEPROM** (tunelowanie Fowlera-Nordheima), kontakty omowe, prąd upływu przez bramkę w MOS, diody rezonansowo-tunelowe (RTD).
2. **Kwantowanie przestrzenne (studnie, druty, kropki kwantowe):** ograniczenie ruchu nośników do rozmiarów porównywalnych z długością fali de Broglie’a powoduje dyskretyzację poziomów energetycznych. Zastosowania: **lasery z studnią kwantową (QW)** i kropką kwantową (QD), tranzystory **HEMT** (dwuwymiarowy gaz elektronowy – 2DEG), wyświetlacze QLED.
3. **Emisja spontaniczna i wymuszona oraz dyskretne przejścia międzypasmowe:** diody LED, lasery półprzewodnikowe, lasery kaskadowe kwantowe (**QCL** – przejścia wewnątrzpasmowe między podpasmami).
4. **Efekt Josepsona i gigantyczny/tunelowy magnetoopór (GMR/TMR):** głowice dysków HDD, pamięci **MRAM**, czujniki pola magnetycznego.

---

### 35. Współczynnik wzmocnienia prądowego tranzystora bipolarnego

**Definicje:**
- w konfiguracji WB (wspólnej bazy): $\alpha = \frac{I_C}{I_E} \approx 0{,}98\text{–}0{,}999$ (stałoprądowy) lub $\alpha_{\text{ac}} = \left.\frac{\partial I_C}{\partial I_E}\right|_{V_{CB}}$,
- w konfiguracji WE (wspólnego emitera): $\beta = h_{FE} = \frac{I_C}{I_B} = \frac{\alpha}{1-\alpha}$ (typowo $50\text{–}500$) oraz małosygnałowy $\beta_0 = h_{fe} = \left.\frac{\partial I_C}{\partial I_B}\right|_{V_{CE}}$.

**Zależność od budowy:**
$$\beta \approx \frac{1}{\frac{N_B W_B D_p}{N_E W_E D_n} + \frac{W_B^2}{2 D_n \tau_n}}$$
Aby uzyskać duże $\beta$, trzeba zastosować silne domieszkowanie emitera względem bazy ($N_E \gg N_B$), **bardzo wąską bazę** ($W_B \ll L_n$) oraz długi czas życia nośników mniejszościowych $\tau_n$ w bazie (mała rekombinacja).

**Zależność od punktu pracy i temperatury:**
- **dla bardzo małych $I_C$:** $\beta$ jest mniejsze (udział prądu rekombinacji w warstwie zubożonej złącza B-E),
- **dla dużych $I_C$:** $\beta$ spada (wysoki poziom wstrzykiwania – efekt Webstera, efekt Kirka),
- **zależność od $V_{CE}$:** lekki wzrost $\beta$ wraz z $V_{CE}$ (efekt Early’ego – zwężanie efektywnej szerokości bazy),
- **temperatura:** $\beta$ rośnie ze wzrostem $T$ (rzędu $+0{,}5\text{–}1\%/^\circ\text{C}$).

---

### 36. Schematy zastępcze tranzystora bipolarnego dla pobudzenia małosygnałowego

Obowiązują dla małych zmian sygnałów wokół ustalonego punktu pracy ($I_C, V_{CE}$).

1. **Model hybrydowy-$\pi$ (najpopularniejszy w analizie układu WE):**
   - wejście (B–E): rezystancja dynamiczna $r_\pi = \frac{\beta_0}{g_m} = \frac{V_T}{I_B}$ (szeregowo czasem $r_{bb'}$),
   - wyjście (C–E): źródło prądowe sterowane napięciem $g_m v_{be}$ (gdzie transkonduktancja $g_m = \frac{I_C}{V_T}$) połączone równolegle z rezystancją wyjściową $r_o = \frac{V_A + V_{CE}}{I_C}$ ($V_A$ – napięcie Early’ego),
   - dla wielkich częstotliwości dodaje się pojemności: $C_\pi$ (dyfuzyjna + złączowa B–E) oraz $C_\mu$ (sprzężenia zwrotnego B–C, efekt Millera).
2. **Model T (wygodny w analizie WB i stopni ze sprzężeniem w emiterze):**
   - między E i B: rezystancja $r_e = \frac{V_T}{I_E} = \frac{\alpha}{g_m}$,
   - między C i B: źródło prądowe $\alpha i_e$ (lub $g_m v_{be}$).
3. **Model czwórnikowy $h$ (dla małych częstotliwości):** parametry $h_{ie}$ ($=r_\pi$), $h_{fe}$ ($=\beta_0$), $h_{oe}$ ($=1/r_o$), $h_{re}$ (często pomijany $\approx 0$).

---

### 37. Podstawowe parametry decydujące o charakterystyce I-V tranzystora MOS

W modelu pierwszego rzędu (Shichmana-Hodgesa) prąd drenu nMOS wynosi:
- zakres liniowy (triodowy, $V_{DS} < V_{GS} - V_{th}$): $I_D = \mu_n C_{ox} \frac{W}{L} \left[(V_{GS} - V_{th})V_{DS} - \frac{1}{2}V_{DS}^2\right]$
- zakres nasycenia ($V_{DS} \ge V_{GS} - V_{th}$): $I_D = \frac{1}{2}\mu_n C_{ox} \frac{W}{L} (V_{GS} - V_{th})^2 (1 + \lambda V_{DS})$

**Kluczowe parametry i ich wyznaczanie eksperymentalne:**
1. **Napięcie progowe ($V_{th}$):** minimalne $V_{GS}$ tworzące kanał. Wyznaczanie: ekstrapolacja liniowego odcinka charakterystyki $I_D(V_{GS})$ dla małego $V_{DS}$ (np. $50\ \text{mV}$) do osi $I_D=0$ (minus $V_{DS}/2$) albo liniowa ekstrapolacja $\sqrt{I_D}(V_{GS})$ w nasyceniu.
2. **Współczynnik transkonduktancji technologiczny ($k'_n = \mu_n C_{ox}$) i konstrukcyjny ($K_n = k'_n \frac{W}{L}$):** wyznaczane z nachylenia prostej $\sqrt{I_D}(V_{GS})$ w nasyceniu lub $I_D(V_{GS})$ w zakresie liniowym.
3. **Współczynnik modulacji długości kanału ($\lambda$, odpowiednik $1/V_A$):** wyznaczany z nachylenia charakterystyk wyjściowych $I_D(V_{DS})$ w nasyceniu (przedłużenia prostych przecinają oś $V_{DS}$ w punkcie $-1/\lambda$).
4. **Współczynnik efektu podłoża ($\gamma$):** określa wzrost $V_{th}$ ze wzrostem $V_{SB}$: $V_{th} = V_{th0} + \gamma(\sqrt{|2\phi_F + V_{SB}|} - \sqrt{|2\phi_F|})$. Wyznaczany przez pomiar $V_{th}$ dla kilku różnych napięć $V_{SB}$.
5. *(W rzeczywistych urządzeniach także nachylenie podprogowe $SS$ [mV/dek] i współczynnik degeneracji ruchliwości $\theta$).*

---

### 38. Małosygnałowy schemat zastępczy tranzystora MOS dla średnich częstotliwości

Dla średnich częstotliwości pojemności międzyelektrodowe ($C_{gs}, C_{gd}, C_{db}$) traktuje się jako rozwarcia, a cały model składa się z:
- **wejściowego obwodu bramki (G):** rozwarcie względem źródła i drenu ($I_G = 0$, $R_{\text{we}} \to \infty$),
- **obwodu wyjściowego (między D i S):**
  - główne źródło prądowe sterowane napięciem **$g_m v_{gs}$**, gdzie:
    $$g_m = \left.\frac{\partial I_D}{\partial V_{GS}}\right|_{Q} = \mu_n C_{ox}\frac{W}{L}(V_{GS}-V_{th}) = \sqrt{2 \mu_n C_{ox}\frac{W}{L}I_D} = \frac{2I_D}{V_{GS}-V_{th}}$$
  - (gdy $V_{SB} \neq 0$) dodatkowe źródło prądowe efektu podłoża **$g_{mb} v_{bs}$**, gdzie $g_{mb} = \chi g_m$ ($\chi \approx 0{,}1\text{–}0{,}3$),
  - rezystancja wyjściowa **$r_o$** (równoległa do źródła):
    $$r_o = \left(\left.\frac{\partial I_D}{\partial V_{DS}}\right|_{Q}\right)^{-1} \approx \frac{1}{\lambda I_D}$$

---

### 39. Wpływ zmian temperatury na charakterystyki złącza p-n

W równaniu Shockleya $I = I_S \left(e^{\frac{qV}{nk_B T}} - 1\right)$ prąd nasycenia $I_S$ zależy bardzo silnie od temperatury ($I_S \propto n_i^2 \propto T^3 e^{-E_g / (k_B T)}$), podwajając się mniej więcej co $7\text{–}10^\circ\text{C}$ dla krzemu.

1. **Charakterystyka w kierunku przewodzenia:**
   - przy stałym prądzie $I_F$ napięcie przewodzenia $V_F$ **maleje** wraz ze wzrostem temperatury o ok. **$-2\ \text{mV}/^\circ\text{C}$** (wykorzystywane w diodowych czujnikach temperatury),
   - przy stałym napięciu $V_F$ prąd rośnie gwałtownie (ryzyko ucieczki termicznej przy równoległym łączeniu diod).
2. **Charakterystyka w kierunku zaporowym:**
   - prąd wsteczny (upływu) rośnie wykładniczo wraz z $T$ (podwojenie co ~10°C dla komponentu dyfuzyjnego),
   - **napięcie przebicia lawinowego** ($V_{BR} > 6\ \text{V}$ w Si) **rośnie** z temperaturą (dodatni współczynnik temperaturowy – większe rozpraszanie na fononach utrudnia rozpędzanie nośników),
   - **napięcie przebicia Zenera/tunelowego** ($V_{BR} < 5\ \text{V}$ w Si) **maleje** z temperaturą (ujemny współczynnik – maleje przerwa zabroniona $E_g$).

---

### 40. Napięcie progowe struktury MOS

**Definicja:** napięcie bramka–źródło ($V_{th}$), przy którym na powierzchni półprzewodnika pod tlenkiem tworzy się warstwa **silnej inwersji** (koncentracja nośników mniejszościowych przy powierzchni osiąga koncentrację nośników większościowych w głębi podłoża, tj. wygięcie pasm wynosi $\psi_s = 2\phi_F$).

**Zależność od parametrów materiałowo-konstrukcyjnych (dla nMOS):**
$$V_{th} = V_{FB} + 2\phi_F + \frac{|Q_d|}{C_{ox}} = \underbrace{\left(\Phi_{ms} - \frac{Q_{ox}}{C_{ox}}\right)}_{V_{FB}} + 2\phi_F + \frac{\sqrt{4\varepsilon_s q N_A \phi_F}}{C_{ox}}$$
gdzie:
- $\Phi_{ms}$ – różnica prac wyjścia materiału bramki i półprzewodnika,
- $Q_{ox}$ – ładunki stałe i uwięzione w tlenku / na granicy $\text{Si–SiO}_2$,
- $C_{ox} = \varepsilon_{ox}/t_{ox}$ – pojemność jednostkowa tlenku bramkowego,
- $N_A$ – koncentracja domieszki w podłożu (regulowana precyzyjnie implantacją jonową do kanału),
- $\phi_F = \frac{k_B T}{q}\ln\left(\frac{N_A}{n_i}\right)$.

**Znaczenie:** definiuje granicę między stanem zatkania (wyłączenia) a przewodzenia klucza MOS. Zbyt duże $V_{th}$ ogranicza szybkość i wymaga wyższego $V_{DD}$; zbyt małe powoduje lawinowy wzrost prądów upływu podprogowych.

---

### 41. Budowa i zasada działania diod półprzewodnikowych, rodzaje, zastosowania, parametry

**Budowa i działanie:** złącze p-n (lub metal–półprzewodnik w diodzie Schottky’ego). Przy polaryzacji w kierunku przewodzenia ($V_A > V_K$) bariera potencjału maleje i płynie duży prąd; przy polaryzacji zaporowej ($V_A < V_K$) warstwa zubożona się poszerza i płynie jedynie znikomy prąd wsteczny (aż do napięcia przebicia $V_{BR}$).

**Rodzaje i zastosowania:**
- **prostownicze** (Si) – prostowniki sieciowe, zasilacze,
- **Schottky’ego** (metal–półprzewodnik) – niskie $V_F$ ($\sim 0{,}2\text{–}0{,}4\ \text{V}$), brak magazynowania nośników mniejszościowych (ultraszybkie), przetwornice impulsowe,
- **Zenera** – stabilizacja napięcia i ochrona przed przepięciami (praca w przebiciu),
- **pojemnościowe (warikapy)** – regulacja częstotliwości (strojenie VCO),
- **LED i fotodiody** – optoelektronika,
- **TVS** – tłumienie przepięć / ESD,
- **tunelowe / PIN** – układy w.cz. i mikrofalowe.

**Najważniejsze parametry:** maksymalny prąd przewodzenia $I_{F,\max}$, maksymalne napięcie wsteczne $V_{RRM}$, spadek napięcia $V_F$, czas przełączania/odzyskiwania zdolności zaporowych $t_{rr}$, pojemność złącza $C_j$, prąd wsteczny $I_R$, maksymalna moc strat $P_{\max}$.

---

### 42. Budowa i zasada działania tranzystora bipolarnego (BJT)

**Budowa:** dwie przeciwne warstwy złączowe p-n tworzące strukturę **npn** lub **pnp**: silnie domieszkowany **emiter (E)**, bardzo cienka i słabo domieszkowana **baza (B)** oraz średnio domieszkowany (rozległy) **kolektor (C)**.

**Zasada działania (npn, obszar aktywny):** złącze B–E spolaryzowane w kierunku przewodzenia wstrzykuje elektrony z emitera do bazy. Ponieważ baza jest znacznie cieńsza od drogi dyfuzji ($W_B \ll L_n$), większość elektronów (ok. 99%) dociera do spolaryzowanego zaporowo złącza B–C, gdzie silne pole elektryczne wciąga je do kolektora. Prąd kolektora jest sterowany małym prądem bazy ($I_C = \beta I_B$) lub wykładniczo napięciem $V_{BE}$.

**Charakterystyki (konfiguracja WE):**
- **wejściowa** $I_B(V_{BE})$ – zbliżona do charakterystyki diody przewodzącej (dla Si $V_{BE,\text{on}} \approx 0{,}65\text{–}0{,}7\ \text{V}$),
- **wyjściowa** $I_C(V_{CE})$ dla parametru $I_B = \text{const}$: obszar **nasycenia** (małe $V_{CE}$, oba złącza otwarte), obszar **aktywny** ($I_C$ niemal płaskie, lekkie nachylenie z efektu Early’ego) oraz obszar **odcięcia** ($I_B \approx 0$, $I_C \approx 0$).

**Zastosowania i parametry:** wzmacniacze analogowe/RF, źródła prądowe, układy mocy (BJT/IGBT), czujniki temperatury. Parametry: $\beta$ ($h_{FE}$), $I_{C,\max}$, $V_{CEO}$, $V_{CE,\text{sat}}$, $P_{C,\max}$, częstotliwość graniczna $f_T$.

---

### 43. Rodzaje, budowa i zasada działania tranzystorów polowych (FET)

Przepływ prądu przez kanał półprzewodnikowy (nośniki większościowe – przyrządy unipolarne) jest sterowany **polem elektrycznym** prostopadłym do kanału, wytwarzanym przez napięcie na bramce (praktycznie zerowy prąd sterujący).

**Rodzaje:**
1. **MOSFET** (z izolowaną bramką – tlenek $\text{SiO}_2$/high-$\kappa$): z kanałem wzbogacanym (nMOS/pMOS – normalnie wyłączone, podstawa CMOS) lub z kanałem zubożanym (normalnie włączone).
2. **JFET** (złączowy): szerokość kanału regulowana grubością warstwy zubożonej spolaryzowanego zaporowo złącza p-n (zawsze tryb zubożany).
3. **MESFET / HEMT:** bramka to złącze Schottky’ego; w HEMT kanał stanowi wysokoruchliwy 2DEG w heterozłączu (np. AlGaN/GaN, AlGaAs/GaAs) – zastosowania mikrofalowe i mocy.

**Charakterystyki (nMOS wzbogacany):** opisane obszarem odcięcia, liniowym (triodowym) i nasycenia (szczegóły w pyt. 45).  
**Zastosowania:** układy cyfrowe (CMOS), przełączniki mocy (VDMOS, SiC, GaN), wzmacniacze analogowe i RF.  
**Najważniejsze parametry:** $V_{th}$, $R_{DS(\text{on})}$, $I_{D,\max}$, $V_{DS,\max}$, ładunek bramki $Q_g$, $g_m$, pojemności ($C_{iss}, C_{oss}, C_{rss}$).

---

### 44. Uproszczony model obwodowy tranzystora MOS jako klucza

W układach cyfrowych oraz energoelektronice tranzystor MOS traktuje się jako sterowany napięciem $V_{GS}$ przełącznik między drenem a źródłem:

1. **Stan WYŁĄCZONY (odcięcie, $V_{GS} < V_{th}$):** rozwarcie (bardzo duża rezystancja $R_{\text{off}}$; w modelu z upływem źródło $I_{\text{leak}}$).
2. **Stan WŁĄCZONY (zakres liniowy przy małym $V_{DS}$, $V_{GS} > V_{th}$):** mała rezystancja włączenia **$R_{\text{on}} = R_{DS(\text{on})}$**:
   $$R_{\text{on}} \approx \frac{1}{\mu C_{ox} \frac{W}{L} (V_{GS} - V_{th})}$$
   (dla nMOS i pMOS równolegle stosowanych w *transmission gate* rezystancja jest wyrównana w całym zakresie napięć).
3. **Elementy dynamiczne (kluczowe dla szybkości przełączania i strat):** pojemność wejściowa bramki **$C_G$** ($C_{gs} + C_{gd}$), która musi być ładowana i rozładowywana przez poprzedni stopień (driver), oraz pojemność wyjściowa ($C_{ds}, C_{db}$). Dla mocy istotna jest też pasożytnicza dioda korpusowa (*body diode*).

---

### 45. Rodziny wyjściowych i przejściowych charakterystyk prądowo-napięciowych tranzystora MOS

Dla tranzystora **nMOS z kanałem wzbogacanym** (z pominięciem prądu podprogowego):

1. **Charakterystyka przejściowa $I_D(V_{GS})$ przy stałym $V_{DS}$:**
   - dla $V_{GS} < V_{th}$: **obszar odcięcia**, $I_D \approx 0$ (w rzeczywistości mały prąd podprogowy malejący wykładniczo),
   - dla $V_{GS} \ge V_{th}$: w nasyceniu zależność jest **kwadratowa** ($I_D \propto (V_{GS} - V_{th})^2$), w zakresie liniowym **liniowa** względem $V_{GS}$. (W nowoczesnych tranzystorach o krótkim kanale z uwagi na nasycenie prędkości nośników również w nasyceniu zależność zbliża się do liniowej).
2. **Rodzina charakterystyk wyjściowych $I_D(V_{DS})$ dla parametru $V_{GS} = \text{const}$:**
   - **obszar odcięcia ($V_{GS} < V_{th}$):** $I_D = 0$ na całej osi $V_{DS}$,
   - **obszar liniowy / triodowy ($0 < V_{DS} < V_{GS} - V_{th}$):** kanał jest ciągły od źródła do drenu; $I_D$ rośnie początkowo liniowo (jak rezystor), a następnie zakrzywia się parabolicznie (wzrost oporu kanału przy drenie),
   - **punkt przewężenia (*pinch-off*, $V_{DS} = V_{GS} - V_{th}$):** głębokość kanału przy drenie spada do zera,
   - **obszar nasycenia ($V_{DS} \ge V_{GS} - V_{th}$):** prąd $I_D$ stabilizuje się na prawie stałym poziomie; lekkie dodatnie nachylenie wynika z **modulacji długości kanału** ($\lambda > 0$).

---

### 46. Schemat elektryczny, zasada działania i charakterystyka przejściowa inwertera CMOS

**Schemat elektryczny:** szeregowe połączenie tranzystora **pMOS** (górnego – źródło do $V_{DD}$, sieć pull-up) i **nMOS** (dolnego – źródło do GND, sieć pull-down). Bramki są połączone razem (wejście $V_{\text{we}}$), dreny połączone razem (wyjście $V_{\text{wy}}$).

**Zasada działania:**
- $V_{\text{we}} = 0$ (niski): pMOS jest włączony (przewodzi), nMOS zatkany $\implies V_{\text{wy}} = V_{DD}$ (logiczna `1`).
- $V_{\text{we}} = V_{DD}$ (wysoki): nMOS jest włączony, pMOS zatkany $\implies V_{\text{wy}} = 0$ (logiczne `0`).
W obu stanach ustalonych jeden z tranzystorów jest odcięty, więc **statyczny pobór prądu jest praktycznie zerowy**.

**Charakterystyka przejściowa $V_{\text{wy}}(V_{\text{we}})$:**
1. $0 \le V_{\text{we}} < V_{th,n}$: nMOS zatkany, pMOS liniowy ($V_{\text{wy}} = V_{DD}$).
2. $V_{th,n} \le V_{\text{we}} < V_M$: nMOS w nasyceniu, pMOS liniowy ($V_{\text{wy}}$ spada).
3. $V_{\text{we}} = V_M$ (napięcie przełączania, idealnie $V_{DD}/2$ dla dopasowanych tranzystorów $\mu_n (W/L)_n = \mu_p (W/L)_p$): **oba tranzystory w nasyceniu** – maksymalne wzmocnienie i maksymalny prąd zwarciowy.
4. $V_M < V_{\text{we}} \le V_{DD} - |V_{th,p}|$: nMOS liniowy, pMOS w nasyceniu.
5. $V_{\text{we}} > V_{DD} - |V_{th,p}|$: pMOS zatkany, nMOS liniowy ($V_{\text{wy}} = 0$).

Strome przejście zapewnia duże **marginesy zakłóceń ($NM_H, NM_L$)**.

---

### 47. Warunki uzyskiwania akcji laserowej i podstawowe właściwości światła laserowego

**Warunki akcji laserowej:**
1. **Inwersja obsadzeń:** więcej atomów/nośników na wyższym poziomie energetycznym ($N_2 > N_1$), aby emisja wymuszona przeważała nad absorpcją (wymaga co najmniej układu 3- lub 4-poziomowego i pompowania).
2. **Dodatnie sprzężenie zwrotne (rezonator optyczny):** dwa zwierciadła (w tym jedno półprzepuszczalne) kierujące fotony wielokrotnie przez ośrodek czynny.
3. **Warunek progowy (wzmocnienie $\ge$ straty):** dla jednego pełnego obiegu rezonatora o długości $L$ i stratach $\alpha$:
   $$R_1 R_2 e^{2(g_{\text{th}} - \alpha)L} = 1 \implies g_{\text{th}} = \alpha + \frac{1}{2L}\ln\left(\frac{1}{R_1 R_2}\right)$$
4. **Warunek fazowy (mody podłużne):** długość drogi optycznej równa całkowitej wielokrotności połowy długości fali ($nL = m\lambda/2$).

**Podstawowe właściwości światła laserowego:**
- **monochromatyczność** (bardzo wąska linia widmowa),
- **koherencja (spójność)** przestrzenna i czasowa (stała różnica fazy),
- **kierunkowość** (mała rozbieżność wiązki),
- **duża jasność / gęstość mocy**,
- często liniowa **polaryzacja**.

---

### 48. Modulacja światła: mechanizmy fizyczne, przykładowe konstrukcje modulatorów

Modulacja polega na zmianie amplitudy (intensywności), fazy, częstotliwości lub polaryzacji wiązki światła przez sygnał elektryczny lub akustyczny.

**Mechanizmy fizyczne:**
1. **Efekt elektrooptyczny Pockelsa** ($\Delta n \propto E$): w kryształach bez środka symetrii (np. $\text{LiNbO}_3$, KDP); ultraszybki (do >100 GHz).
2. **Efekt elektrooptyczny Kerra** ($\Delta n \propto E^2$) i **efekt plazmowy (dyspersji nośników swobodnych)** w krzemie (podstawa modulatorów SiPh).
3. **Efekt elektroabsorpcyjny (Franza-Keldysha / kwantowy efekt Starka QCSE):** zmiana absorpcji w pobliżu krawędzi pasma pod wpływem pola $E$.
4. **Efekt akustooptyczny:** dyfrakcja światła na periodycznej zmianie $n$ wywołanej falą ultradźwiękową.
5. **Efekt magnetooptyczny (Faradaya):** obrót płaszczyzny polaryzacji (izolatory optyczne, modulatory).
6. **Modulacja bezpośrednia:** zmiana prądu zasilającego diodę laserową (prosta, ale powoduje niepożądany świergot częstotliwości – *chirp*).

**Przykładowe konstrukcje:**
- **Modulator Macha-Zehndera (MZM):** interferometr dwuramienny; zmiana fazy $\Delta\phi$ w jednym lub obu ramionach zamienia modulację fazy na modulację amplitudy (lub kwadraturową QAM w modulatorze IQ).
- **Modulator elektroabsorpcyjny (EAM):** zintegrowany z laserem DFB (EML).
- **Modulator pierścieniowy (MRM):** w fotonice krzemowej (kompaktowy, wąskopasmowy).
- **Modulator akustooptyczny (AOM):** np. przesuwniki częstotliwości, przełączniki Q-switch.

---

### 49. Podstawowe mechanizmy oddziaływania światła z materią

1. **Absorpcja:** pochłonięcie fotonu ($h\nu$) wzbudzające elektron ze stanu niższego $E_1$ na wyższy $E_2 = E_1 + h\nu$.
2. **Emisja spontaniczna:** samorzutne przejście układu ze stanu wzbudzonego do niższego z emisją fotonu o przypadkowej fazie, kierunku i polaryzacji (np. diody LED).
3. **Emisja wymuszona (stymulowana):** foton o energii $E_2 - E_1$ wymusza przejście wzbudzonego układu i emisję drugiego fotonu identycznego pod względem energii, fazy, kierunku i polaryzacji (podstawa laserów i wzmacniaczy optycznych).
4. **Zjawiska liniowe falowe:** odbicie (prawa Fresnela), załamanie (prawo Snella), dyspersja ($n(\lambda)$), dyfrakcja, interferencja, dwójłomność.
5. **Rozpraszanie:** sprężyste (Rayleigha, Mie) oraz niesprężyste (Ramana, Brillouina – zmiana energii fotonu o kwant drgań sieci/cząsteczki).
6. **Zjawiska nieliniowe** (dla silnych pól elektrycznych): generacja drugiej harmonicznej (SHG), mieszanie czterech fal (FWM), autofokusowanie, samomodulacja fazy (SPM), absorpcja dwufotonowa.

---

### 50. Podstawowe półprzewodnikowe elementy fotoniczne

1. **Źródła światła:** diody elektroluminescencyjne (**LED**), diody superluminescencyjne (**SLD**), diody laserowe (**LD**: Fabry-Perot, **DFB**, **DBR**, **VCSEL**).
2. **Detektory:** fotodiody (p-n, PIN, APD, SPAD), fotorezystory, fototranzystory, matryce obrazowe (CMOS/CCD).
3. **Wzmacniacze:** półprzewodnikowe wzmacniacze optyczne (**SOA**).
4. **Modulatory i elementy sterujące:** elektroabsorpcyjne (**EAM**), krzemowe modulatory MZM i pierścieniowe (**MRM**), przełączniki termo- i elektrooptyczne.
5. **Elementy pasywne (w PIC):** falowody (paskowe, żebrowe), sprzęgacze kierunkowe, rozgałęźniki (MMI, Y-junction), siatki sprzęgające (*grating couplers*), multipleksery AWG.
6. **Konwertery energii:** ogniwa fotowoltaiczne (słoneczne).

---

### 51. Podstawowe mechanizmy transportu ciepła, przykłady, znaczenie

1. **Przewodzenie (kondukcja):** przekazywanie energii drgań sieci (fononów) oraz elektronów swobodnych bez makroskopowego ruchu materii (prawo Fouriera: $q = -k \nabla T$). Przykłady: przepływ ciepła ze struktury krzemowej przez klej/lut, podłoże i pastę termoprzewodzącą do radiatora.
2. **Konwekcja:** transport ciepła połączony z makroskopowym ruchem płynu (powietrza lub cieczy), wg prawa stygnięcia Newtona: $q = h(T_s - T_\infty)$. Może być naturalna (grawitacyjna) lub wymuszona (wentylator, chłodzenie cieczą). Przykłady: chłodzenie żeberek radiatora w komputerze lub zasilaczu.
3. **Promieniowanie:** emisja fal elektromagnetycznych (głównie podczerwonych) wynikająca z temperatury ciała (prawo Stefana-Boltzmanna: $q = \varepsilon \sigma (T_s^4 - T_a^4)$). Nie wymaga ośrodka materialnego. Przykłady: odprowadzanie ciepła w próżni (satelity), termowizja, wpływ czarnego anodowania radiatorów.

**Znaczenie:** niezawodność i trwałość elektroniki spadają wykładniczo ze wzrostem temperatury (reguła Arrheniusa – wzrost o $10^\circ\text{C}$ może nawet dwukrotnie skrócić czas życia), rosną prądy upływu i szumy termiczne.

---

### 52. Materiały magnetyczne (krzywa magnesowania, przenikalność, klasyfikacja)

**Krzywa magnesowania $B(H)$ i pętla histerezy:** dla ferromagnetyków zależność indukcji $B$ od natężenia pola $H$ jest nieliniowa. Zwiększanie $H$ prowadzi od początkowej krzywej magnesowania do **nasycenia ($B_s$)**. Zmniejszanie $H$ do zera pozostawia **remanencję ($B_r$)**; aby zniwelować $B$, trzeba przyłożyć pole przeciwne równe **koercji ($H_c$)**. Pole powierzchni pętli odpowiada stratom energii na przemagnesowanie w cyklu.

**Przenikalność magnetyczna:** $B = \mu H = \mu_0 \mu_r H$. W ferromagnetykach $\mu_r$ zależy od $H$ (wyróżnia się przenikalność początkową $\mu_i$, maksymalną $\mu_{\max}$, różniczkową $\frac{1}{\mu_0}\frac{dB}{dH}$).

**Klasyfikacja fizyczna:**
- **Diamagnetyki** ($\mu_r < 1$, np. Cu, Bi, Si): słabo wypychane z pola.
- **Paramagnetyki** ($\mu_r > 1$, np. Al, $\text{O}_2$): słabo przyciągane.
- **Ferromagnetyki / ferrimagnetyki** ($\mu_r \gg 1$, np. Fe, Ni, Co, stopy krzemowe, ferryty): silne magnesowanie, struktura domenowa, temperatura Curie $T_C$.

**Podział użytkowy:**
- **Magnetycznie miękkie** (mała koercja $H_c$, wąska pętla, duże $\mu_r$): transformatory, dławiki, rdzenie ferrytowe (małe straty).
- **Magnetycznie twarde** (duże $H_c$ i $B_r$, szeroka pętla, duży iloczyn $(BH)_{\max}$): magnesy trwałe (NdFeB, SmCo, AlNiCo).

---

### 53. Kryteria doboru szerokości ścieżek i odległości między ścieżkami w obwodzie drukowanym

1. **Szerokość ścieżki ($w$):**
   - **obciążalność prądowa i dopuszczalny przyrost temperatury ($\Delta T$)** – wg normy **IPC-2152** (zależy od $I$, grubości miedzi – np. 1 oz = $35\ \mu\text{m}$, umiejscowienia: warstwa zewnętrzna vs wewnętrzna),
   - **dopuszczalny spadek napięcia ($IR$)** – istotne w liniach zasilających i pomiarowych,
   - **kontrola impedancji falowej ($Z_0$, np. $50\ \Omega$, $90\ \Omega$/$100\ \Omega$ różnicowe)** – dla sygnałów szybkich/RF (zależy od $w$, grubości dielektryka, $\varepsilon_r$),
   - **możliwości technologiczne producenta** (np. min. $0{,}1\text{–}0{,}15\ \text{mm}$ w standardzie).
2. **Odległość między ścieżkami (izolacja):**
   - **napięcie robocze i odporność na przebicie / prądy pełzające** – normy **IPC-2221** (*clearance* – odstęp powietrzny i *creepage* – po powierzchni, zależne od napięcia, pokrycia soldermaską, stopnia zanieczyszczenia i wysokości n.p.m.),
   - **przesłuchy elektromagnetyczne (crosstalk)** – np. reguła **$3W$** (odstęp między osiami ścieżek sygnałowych $\ge 3$ szerokości ścieżki dla redukcji sprzężeń pojemnościowych/indukcyjnych),
   - **ograniczenia produkcyjne** (minimalny odstęp wytrawiania).

---

### 54. Prawa Kirchhoffa i zasada Tellegena

1. **Prądowe prawo Kirchhoffa (PPK / KCL):** suma algebraiczna prądów wpływających i wypływających z dowolnego węzła obwodu jest równa zeru (zasada zachowania ładunku elektrycznego):
   $$\sum_{k=1}^{n} i_k(t) = 0$$
2. **Napięciowe prawo Kirchhoffa (NPK / KVL):** suma algebraiczna napięć wzdłuż dowolnego zamkniętego oczka (pętli) obwodu jest równa zeru (zasada zachowania energii / bezwirowość pola w obwodach o stałych skupionych):
   $$\sum_{k=1}^{m} u_k(t) = 0$$
3. **Zasada (twierdzenie) Tellegena:** dla dowolnego obwodu o $b$ gałęziach, w którym napięcia gałęziowe spełniają NPK, a prądy gałęziowe spełniają PPK (niezależnie od charakteru elementów – mogą być liniowe, nieliniowe, aktywne, zmienne w czasie; napięcia i prądy mogą pochodzić nawet z dwóch różnych chwil lub stanów tego samego grafu topologicznego), zachodzi:
   $$\sum_{k=1}^{b} u_k i_k = 0$$
   W przypadku jednej chwili oznacza to **bilans mocy chwilowych** (suma mocy dostarczanych przez źródła równa się sumie mocy pobieranych).

---

### 55. Rodzaje i podstawowe parametry laminatów stosowanych do PCB

**Rodzaje laminatów:**
- **FR-4** (tkanina szklana + żywica epoksydowa, uniepalniony): najpopularniejszy standard uniwersalny.
- **High-$T_g$ FR-4:** podwyższona temperatura zeszklenia ($T_g > 170^\circ\text{C}$) – lutowanie bezołowiowe i płyty wielowarstwowe.
- **Laminaty wysokoczęstotliwościowe / RF:** PTFE (np. Rogers, Teflon), wypełniacze ceramiczne – bardzo niskie straty ($\tan\delta$) i stabilne $\varepsilon_r$.
- **Aluminiowe / metalowe (IMS / MCPCB):** wysoka przewodność cieplna (oświetlenie LED, energoelektronika).
- **Elastyczne (FPC):** folia poliimidowa (**PI** / Kapton) – taśmy, składana elektronika.
- **CEM-1 / CEM-3 / FR-2:** tańsze laminaty kompozytowe lub papierowo-fenolowe (prosta elektronika konsumencka).

**Podstawowe parametry:**
- **przenikalność elektryczna względna ($\varepsilon_r / D_k$)** – dla FR-4 ok. $4{,}2\text{–}4{,}6$,
- **współczynnik strat dielektrycznych ($\tan\delta / D_f$)** – dla FR-4 ok. $0{,}015\text{–}0{,}02$, dla Rogers $< 0{,}003$,
- **temperatura zeszklenia ($T_g$)** i temperatura rozkładu ($T_d$),
- **współczynnik rozszerzalności cieplnej (CTE)** (szczególnie w osi $Z$ – ryzyko pękania przelotek),
- **grubość miedzi** (np. $18, 35, 70\ \mu\text{m}$ / 0.5, 1, 2 oz), przewodność cieplna, chłonność wilgoci i CTI (*Comparative Tracking Index*).

---

### 56. Czwórniki – opis macierzowy i łączenie czwórników

**Czwórnik** to obwód elektryczny z dwiema parami zacisków (portem wejściowym: $U_1, I_1$ i wyjściowym: $U_2, I_2$).

**Podstawowe opisy macierzowe:**
- **impedancyjna ($\mathbf{Z}$):** $\begin{bmatrix} U_1 \\ U_2 \end{bmatrix} = \begin{bmatrix} Z_{11} & Z_{12} \\ Z_{21} & Z_{22} \end{bmatrix} \begin{bmatrix} I_1 \\ I_2 \end{bmatrix}$
- **admitancyjna ($\mathbf{Y}$):** $\begin{bmatrix} I_1 \\ I_2 \end{bmatrix} = \mathbf{Y} \begin{bmatrix} U_1 \\ U_2 \end{bmatrix}$
- **hybrydowa ($\mathbf{H}$):** $\begin{bmatrix} U_1 \\ I_2 \end{bmatrix} = \mathbf{H} \begin{bmatrix} I_1 \\ U_2 \end{bmatrix}$ (wygodna dla tranzystorów)
- **transmisyjna / łańcuchowa ($\mathbf{A}$ lub ABCD):** $\begin{bmatrix} U_1 \\ I_1 \end{bmatrix} = \begin{bmatrix} A & B \\ C & D \end{bmatrix} \begin{bmatrix} U_2 \\ -I_2 \end{bmatrix}$
- **rozproszenia ($\mathbf{S}$):** opisuje stosunek fal odbitych/transmitowanych do padających (standard w mikrofalach).

**Łączenie czwórników (operacje macierzowe):**
- **kaskadowe (łańcuchowe):** mnożenie macierzy transmisji $\mathbf{A} = \mathbf{A}_1 \cdot \mathbf{A}_2$,
- **szeregowe** (we i wy): dodawanie macierzy $\mathbf{Z} = \mathbf{Z}_1 + \mathbf{Z}_2$,
- **równoległe** (we i wy): dodawanie macierzy $\mathbf{Y} = \mathbf{Y}_1 + \mathbf{Y}_2$,
- **szeregowo-równoległe:** dodawanie macierzy $\mathbf{H} = \mathbf{H}_1 + \mathbf{H}_2$,
- **równoległo-szeregowe:** dodawanie macierzy $\mathbf{G} = \mathbf{G}_1 + \mathbf{G}_2$.
*(Przy łączeniach nie-kaskadowych należy sprawdzić warunek zachowania równości prądów par zacisków – test Brune’a).*

---

### 57. Lutowanie na fali a lutowanie rozpływowe – porównanie

| Cecha | Lutowanie na fali (*Wave Soldering*) | Lutowanie rozpływowe (*Reflow Soldering*) |
|---|---|---|
| **Główne przeznaczenie** | Elementy **THT** (ew. proste SMT klejone od spodu) | Elementy **SMT** (również bardzo drobne BGA, QFN, 0201) |
| **Forma lutu i topnika** | Płynny lut w tyglu (pompowany jako fala), ciekły topnik natryskiwany oddzielnie | **Pasta lutownicza** (proszek stopu + topnik) nanoszona przez szablon (sitodruk) |
| **Przebieg procesu** | Topnikowanie $\to$ podgrzewanie wstępne $\to$ kontakt spodu PCB z falą stopu $\to$ chłodzenie | Nanoszenie pasty $\to$ układanie SMT (*pick & place*) $\to$ piec wielostrefowy (profil: preheat, soak, reflow, cooling) |
| **Narażenie termiczne elementów** | Wyprowadzenia i spód płytki (korpusy górą mniej nagrzewane) | Cała płytka wraz z elementami osiąga temperaturę szczytową (np. $240\text{–}250^\circ\text{C}$ dla SAC305) |
| **Montaż dwustronny** | Trudny (wymaga klejenia SMT i masek paletowych) | Standardowy (dwa przejścia przez piec) |
| **Zastosowania specjalistyczne** | Lutowanie selektywne (mini-fala pod wybrane piny) | Lutowanie w fazie parowej (VPS) lub próżniowe (eliminacja pustek w lutach) |

---

### 58. Pojęcie błędu pomiaru, klasyfikacja błędów i ich źródła

**Błąd pomiaru** to różnica między wynikiem pomiaru $x$ a wartością prawdziwą (lub umownie prawdziwą / odniesienia) $x_0$:
- błąd bezwzględny: $\Delta x = x - x_0$,
- błąd względny: $\delta x = \frac{x - x_0}{x_0} \cdot 100\%$.

**Klasyfikacja:**
1. **Błędy systematyczne:** powtarzają się w identycznych warunkach (stałe lub zmieniające się według znanego prawa); można je wykryć przez kalibrację i skorygować poprawką. Źródła: błędy przyrządu (niedokładne wzorcowanie, dryft zera), metody (np. wpływ woltomierza/amperomierza na badany obwód), warunków (temperatura, ciśnienie).
2. **Błędy przypadkowe (losowe):** zmieniają się w sposób nieprzewidywalny w kolejnych powtórzeniach pomiaru. Nie da się ich wyeliminować pojedynczą poprawką, ale można je zmniejszyć statystycznie przez **uśrednianie serii pomiarów** (odchylenie standardowe średniej maleje jak $1/\sqrt{N}$). Źródła: szumy termiczne, drgania, wahania zasilania, rozdzielczość odczytu.
3. **Błędy grube (pomyłki):** wynikają z ewidentnej awarii, złego odczytu skali, błędnego zapisu lub zakłócenia – odrzuca się je (np. kryteria statystyczne).

---

### 59. Istota pojęć: aproksymacja, interpolacja, ekstrapolacja

Są to metody matematycznego modelowania (przybliżania) funkcji na podstawie dyskretnego zbioru punktów danych $(x_i, y_i)$:

- **Interpolacja:** wyznaczanie funkcji $f(x)$ **przechodzącej dokładnie przez wszystkie znane punkty pomiarowe** ($f(x_i) = y_i$) w celu oszacowania wartości **wewnątrz** przedziału pomiarowego $[x_{\min}, x_{\max}]$. Przykłady: interpolacja liniowa, wielomian Lagrange’a, funkcje sklejane (*splines*). Uwaga: nieodporna na szum w danych.
- **Aproksymacja:** znalezienie prostszej funkcji $f(x)$ (np. prostej, wielomianu niskiego stopnia), która **nie musi przechodzić dokładnie przez punkty**, ale najlepiej oddaje ich ogólny trend (minimalizując błąd, najczęściej metodą **najmniejszych kwadratów**: $\min \sum (f(x_i) - y_i)^2$). Skuteczna przy zaszumionych danych doświadczalnych.
- **Ekstrapolacja:** szacowanie wartości funkcji **poza** zakresem znanych punktów pomiarowych ($x < x_{\min}$ lub $x > x_{\max}$) na podstawie dopasowanego modelu (obciążona największym ryzykiem dużego błędu).

---

### 60. Zasada działania oscyloskopu cyfrowego (DSO)

Oscyloskop cyfrowy zamienia ciągły sygnał napięciowy na strumień dyskretnych próbek cyfrowych, przechowuje go w pamięci i wyświetla na ekranie.

**Tor przetwarzania:**
1. **Wzmacniacz wejściowy i tłumik (sprzężenie AC/DC/GND):** dopasowuje amplitudę sygnału do zakresu przetwornika ADC (wysoka impedancja $1\ \text{M}\Omega$ lub $50\ \Omega$ w szybkich torach).
2. **Przetwornik analogowo-cyfrowy (ADC):** próbkuje sygnał z określoną częstotliwością próbkowania $f_s$ (GS/s) i kwantuje go z rozdzielczością bitową (typowo 8–12 bitów).
3. **Pamięć akwizycji (bufor):** zapisuje próbki (głębokość pamięci pozwala zachować duże $f_s$ przy długiej podstawie czasu).
4. **Układ wyzwalania (Trigger):** wykrywa zdefiniowane zdarzenie (zbocze, szerokość impulsu, protokół I²C/SPI) i ustala punkt odniesienia ($t=0$) w buforze pamięci, umożliwiając stabilne zobrazowanie sygnałów okresowych i jednorazowych (*single-shot*).
5. **Procesor / FPGA i wyświetlacz:** dokonuje interpolacji (np. $\sin(x)/x$), oblicza pomiary automatyczne, analizę FFT i odświeża ekran.

---

### 61. Paradygmaty programowania: strukturalny, obiektowy i funkcyjny

1. **Strukturalny (imperatywny):** program dzielony jest na hierarchię procedur/funkcji oraz trzy podstawowe konstrukcje sterujące: sekwencję, wybór (`if`/`switch`) i iterację (`for`/`while`), bez skoków bezwarunkowych `goto`. Dane i operujące na nich funkcje są oddzielone. Przykład: C.
2. **Obiektowy (OOP):** modeluje problem jako zbiór **obiektów** łączących stan (pola/atrybuty) oraz zachowanie (metody). Opiera się na abstrakcji, hermetyzacji, dziedziczeniu i polimorfizmie. Ułatwia zarządzanie złożonością dużych systemów. Przykłady: C++, Java, C#, Python.
3. **Funkcyjny:** traktuje obliczenia jako ewaluację **czystych funkcji matematycznych** (*pure functions* – ten sam argument daje zawsze ten sam wynik, brak efektów ubocznych). Preferuje niezmienność danych (*immutability*), funkcje wyższego rzędu (funkcje jako argumenty/wyniki), rekurencję i deklaratywny styl („co” zamiast „jak”). Ułatwia równoległość i testowanie. Przykłady: Haskell, Erlang, elementy w Python/C++/JS/Rust.

---

### 62. Wzorce projektowe – definicja i dwa przykłady zastosowania

**Wzorzec projektowy** to sprawdzone, wielokrotnie stosowane rozwiązanie typowego, powtarzającego się problemu w architekturze oprogramowania (skatalogowane m.in. przez *Gang of Four*: kreacyjne, strukturalne i behawioralne).

**Przykład 1: Singleton (kreacyjny)**
- *Istota:* gwarantuje istnienie dokładnie jednej instancji danej klasy i udostępnia globalny punkt dostępu do niej.
- *Zastosowanie:* obiekt zarządzający konfiguracją aplikacji, systemem logowania (*logger*) lub współdzielonym zasobem sprzętowym (np. magistralą komunikacyjną SPI/I²C w systemie wbudowanym).

**Przykład 2: Observer / Obserwator (behawioralny)**
- *Istota:* definiuje relację jeden-do-wielu między obiektem obserwowanym (*Subject*) a obserwatorami. Gdy stan podmiotu się zmienia, wszyscy subskrybenci są automatycznie powiadamiani.
- *Zastosowanie:* obsługa zdarzeń w interfejsach graficznych (GUI – np. powiadomienie wielu wykresów i tabel o nadejściu nowej próbki pomiarowej z portu szeregowego) oraz wzorzec MVC.

---

### 63. Prawo Amdahla i jego konsekwencje dla obliczeń współbieżnych

**Prawo Amdahla** określa teoretyczne maksymalne przyspieszenie (*speedup*) $S$ programu po zrównolegleniu go na $N$ procesorach (rdzeniach):
$$S(N) = \frac{1}{(1 - P) + \frac{P}{N}}$$
gdzie $P \in [0,1]$ to część kodu możliwa do zrównoleglenia, a $(1 - P)$ to część ściśle sekwencyjna.

**Konsekwencje:**
- przy nieskończonej liczbie procesorów ($N \to \infty$) przyspieszenie dąży do granicy:
  $$S_{\max} = \frac{1}{1 - P}$$
  Np. jeśli 10% programu jest sekwencyjne ($P = 0{,}9$), to nawet na 1000 rdzeniach przyspieszenie nie przekroczy $10\times$!
- dalsze dokładanie rdzeni daje malejący zysk (*diminishing returns*), a w praktyce dodatkowo pojawiają się narzuty komunikacji i synchronizacji,
- aby efektywnie wykorzystywać architektury wielordzeniowe, należy minimalizować sekcje krytyczne, blokady (mutexy) oraz projektować algorytmy pod kątem równoległości (alternatywną perspektywą dla skalowania rozmiaru problemu jest prawo Gustafsona).

---

### 64. Koncepcje programowania obiektowego: abstrakcja, hermetyzacja, dziedziczenie, polimorfizm

1. **Abstrakcja:** ukrywanie zbędnych szczegółów implementacji i eksponowanie jedynie istotnych cech oraz zachowania (interfejsu) z punktu widzenia problemu. Np. klasa abstrakcyjna `Czujnik` z metodą `odczytajWartosc()`.
2. **Hermetyzacja (enkapsulacja):** grupowanie danych (stanu) i metod w jednej klasie oraz kontrolowanie dostępu do wnętrza (modyfikatory `private`, `protected`, `public`). Chroni integralność stanu obiektu przed przypadkowym uszkodzeniem z zewnątrz.
3. **Dziedziczenie:** tworzenie nowej klasy (pochodnej/podklasy) na bazie istniejącej (bazowej/nadklasy), przejmując jej pola i metody oraz rozszerzając je o nową funkcjonalność (relacja *jest rodzajem* – *is-a*, np. `Termometr` dziedziczy po `Czujnik`).
4. **Polimorfizm:** zdolność różnych obiektów do reagowania na to samo wywołanie (wspólny interfejs / metoda wirtualna) w sposób właściwy dla ich rzeczywistego typu (np. `czujnik->odczytajWartosc()` dla `Termometru` odpyta rejestr temperatury, a dla `Barometru` rejestr ciśnienia). Ułatwia rozbudowę kodu bez modyfikowania istniejących procedur.

---

### 65. Podstawowe operacje na kolekcjach i ich złożoność obliczeniowa

*(Średnia złożoność czasowa – notacja dużego O)*

| Kolekcja / implementacja | Dostęp po indeksie / kluczu | Wstawianie / usuwanie na początku | Wstawianie / usuwanie na końcu | Wstawianie / usuwanie w środku | Wyszukiwanie wartości |
|---|---|---|---|---|---|
| **Tablica dynamiczna** (`std::vector`, `ArrayList`) | $O(1)$ | $O(n)$ | $O(1)$ (zamort.) | $O(n)$ | $O(n)$ (posort.: $O(\log n)$) |
| **Lista dwukierunkowa** (`std::list`, `LinkedList`) | $O(n)$ | $O(1)$ | $O(1)$ | $O(1)$ (mając iterator) | $O(n)$ |
| **Tablica haszująca** (`unordered_map`, `dict`) | $O(1)$ (klucz) | — | — | $O(1)$ (najgorszy: $O(n)$) | $O(1)$ (klucz) |
| **Zrównoważone drzewo BST** (`std::map`, `TreeSet`) | $O(\log n)$ (klucz) | — | — | $O(\log n)$ | $O(\log n)$ |
| **Stos / Kolejka** (`stack`, `queue`) | — | push/pop: $O(1)$ | push/pop: $O(1)$ | — | — |

---

### 66. Wzorzec Model–Widok–Kontroler (MVC)

**MVC** to wzorzec architektoniczny rozdzielający logikę aplikacji z interfejsem graficznym (GUI) lub webowej na trzy niezależne warstwy:

1. **Model:** reprezentuje dane aplikacji, stan oraz logikę biznesową (np. modele pomiarów, połączenie z bazą danych). Nie wie nic o sposobie wyświetlania danych.
2. **Widok (*View*):** odpowiada wyłącznie za prezentację danych użytkownikowi (okna, przyciski, wykresy, HTML). Pobiera dane z modelu lub jest przez niego powiadamiany (wzorzec Obserwator).
3. **Kontroler (*Controller*):** pośredniczy między widokiem a modelem. Odbiera zdarzenia/akcje użytkownika (kliknięcia, żądania HTTP), wywołuje odpowiednie operacje na modelu i aktualizuje widok.

**Zalety:** separacja odpowiedzialności, łatwiejsze utrzymanie i testowanie jednostkowe logiki niezależnie od GUI, możliwość jednoczesnego istnienia wielu różnych widoków dla tych samych danych (np. wykres i tabela), równoległa praca grafika/front-endu i programisty back-endu.

---

### 67. Porównanie formatów plików tekstowych: CSV, XML, YAML, JSON, Markdown

| Format | Struktura | Zalety | Wady | Obszary zastosowań |
|---|---|---|---|---|
| **CSV** | Płaska tabela (wartości rozdzielone przecinkiem/średnikiem) | Bardzo lekki, prosty, wspierany wszędzie (Excel, Python) | Brak hierarchii, typów danych i standardu kodowania/separatora | Logi pomiarowe, eksport danych tabelarycznych |
| **XML** | Drzewiasta ze znacznikami `<tag>...</tag>` | Ścisła walidacja (XSD), przestrzenie nazw, atrybuty, komentarze | Duża nadmiarowość, trudny do ręcznego czytania | Usługi SOAP, pliki biurowe, dokumenty formalne, konfiguracje IDE |
| **JSON** | Drzewiasta (`{klucz: wartość}`, tablice) | Lekki, proste typy, natywny dla JS/API, szybkie parsowanie | Brak komentarzy, mniej czytelny przy dużym zagnieżdżeniu | REST API, wymiana danych klient-serwer, konfiguracje |
| **YAML** | Oparta na wcięciach (nadzbiór JSON) | Bardzo czytelny dla człowieka, obsługuje komentarze i kotwice | Wrażliwy na białe znaki (spacje vs tabulatory), złożone reguły parsowania | Pliki konfiguracyjne (Docker, Kubernetes, CI/CD, Ansible) |
| **Markdown** | Lekki język znaczników formatowania tekstu | Łatwy do pisania i czytania nawet w czystym tekście | Brak jednolitego ścisłego standardu dla rozszerzeń (tabele itp.) | Dokumentacja (README, wiki), notatki, fora, dokumenty techniczne |

---

### 68. Standard Unicode i sposoby kodowania znaków

**Unicode** to międzynarodowy standard przypisujący każdemu znakowi dowolnego pisma świata (oraz symbolom, emoji) unikalny identyfikator liczbowy zwany **punktem kodowym (*code point*)**, zapisywany jako `U+XXXX` (obecnie ponad 149 tys. znaków w 17 płaszczyznach, w tym podstawowa BMP: `U+0000`–`U+FFFF`).

Samo Unicode definiuje abstrakcyjne przypisanie znak–liczba; do zapisu w bajtach służą kodowania (**UTF** – *Unicode Transformation Format*):
1. **UTF-8:** kodowanie o zmiennej długości (**1–4 bajty**). Znaki ASCII (`0x00–0x7F`) zajmują 1 bajt (**pełna wsteczna kompatybilność z ASCII**), polskie znaki 2 bajty, emoji 4 bajty. Brak problemu kolejności bajtów (*endianness*), sam synchronizujące się. Dominujący standard w internecie i systemach Linux.
2. **UTF-16:** **2 lub 4 bajty** (znaki spoza BMP kodowane jako pary surogatowe). Wymaga określenia *endianness* (LE/BE lub BOM). Używane wewnętrznie m.in. w Windows API, Javie i JavaScript.
3. **UTF-32:** stała długość **4 bajty** na każdy znak. Proste indeksowanie, ale ogromne zużycie pamięci (4× większe niż ASCII).

---

### 69. Rodzaje interfejsów użytkownika we współczesnych systemach operacyjnych

1. **CLI (*Command-Line Interface* – tekstowy / wiersz poleceń, np. Bash, PowerShell):**
   - *Zalety:* bardzo szybki dla doświadczonych użytkowników, łatwa automatyzacja (skrypty), minimalne zużycie zasobów, idealny do pracy zdalnej (SSH).
   - *Wady:* wysoki próg wejścia (trzeba znać polecenia), trudny w pracy z grafiką i obrazem.
2. **GUI (*Graphical User Interface* – graficzny, WIMP: okna, ikony, menu, wskaźnik):**
   - *Zalety:* intuicyjny, niski próg wejścia, łatwe odkrywanie funkcji, obsługa multimediów.
   - *Wady:* większe zużycie pamięci/GPU, trudniejsza automatyzacja powtarzalnych zadań.
3. **TUI (*Text-based User Interface*):** menu i okna rysowane znakami w terminalu (np. `htop`, `vim`) – kompromis między CLI i GUI.
4. **NUI / Dotykowy i głosowy (*Natural User Interface*):** smartfony, tablety, asystenci głosowi, VR/AR.
   - *Zalety:* naturalna obsługa bez myszy/klawiatury, mobilność.
   - *Wady:* mniejsza precyzja, ograniczona szybkość wprowadzania tekstu, problemy z hałasem/prywatnością.

---

### 70. Podstawowe elementy składowe mikrokontrolera oraz jego cechy

**Mikrokontroler (MCU)** to kompletny system mikrokomputerowy zintegrowany w jednym układzie scalonym (Single-Chip Computer), przeznaczony do sterowania urządzeniami wbudowanymi.

**Elementy składowe:**
- **rdzeń procesora (CPU):** jednostka ALU, rejestry, dekoder rozkazów, jednostka sterująca (często ARM Cortex-M, AVR, RISC-V),
- **pamięć nieulotna programu (Flash / ROM):** przechowuje kod i stałe,
- **pamięć danych (SRAM):** zmienne i stos (czasem też EEPROM),
- **układ taktowania i resetu:** oscylatory RC/kwarcowe, PLL, układ *Brown-Out Detect* (BOD),
- **układy peryferyjne:** porty GPIO, liczniki/timery (PWM), przetworniki **ADC/DAC**, kontroler przerwań (NVIC), kontroler DMA, interfejsy komunikacyjne (UART, SPI, I²C, CAN, USB, Ethernet), **watchdog (WDT)**.

**Cechy:** niski pobór mocy (tryby uśpienia *sleep/stop*), niski koszt jednostkowy, determinizm czasowy (brak ciężkiego systemu operacyjnego i pamięci wirtualnej), odporność na warunki środowiskowe, bezpośrednia obsługa sygnałów rzeczywistych (czujniki, elementy wykonawcze).

---

### 71. Tryby pracy układów czasowo-licznikowych (timerów) i omówienie przykładowego

**Typowe tryby pracy:**
1. **Odliczanie podstawowe / generacja przerwań (Base Timer):** cykliczne zliczanie taktów zegara (przez preskaler) do przepełnienia lub porównania (`ARR`).
2. **Input Capture (przechwytywanie wejścia):** zapisanie bieżącej wartości licznika w chwili pojawienia się zbocza na pinie (pomiar okresu, częstotliwości, szerokości impulsu).
3. **Output Compare (porównanie wyjściowe):** automatyczna zmiana stanu pinu, gdy licznik zrówna się z rejestrem porównania `CCR`.
4. **PWM (modulacja szerokości impulsu):** generacja sygnału o stałej częstotliwości i regulowanym współczynniku wypełnienia.
5. **Tryb enkodera kwadraturowego:** bezpośrednia obsługa sygnałów A/B z enkodera (kierunek i liczba kroków).
6. **One-Pulse Mode (pojedynczy impuls)** oraz synchronizacja z przetwornikami ADC.

**Przykład – tryb PWM (Edge-Aligned):** licznik zlicza od `0` do wartości maksymalnej `ARR` (określa okres $T = \frac{(ARR+1)(PSC+1)}{f_{\text{clk}}}$). Rejestr `CCR` ustala próg porównania: gdy `CNT < CCR`, na wyjściu jest stan wysoki (`1`), a gdy `CNT >= CCR`, stan niski (`0`). Zmieniając wyłącznie wartość `CCR`, program płynnie steruje wypełnieniem $D = \frac{CCR}{ARR+1}$ (np. jasnością diody LED lub prędkością silnika DC) bez angażowania CPU.

---

### 72. Znaczenie metod minimalizacji funkcji boolowskich

Minimalizacja funkcji boolowskich (np. **metodą tablic Karnaugha**, **Quine’a-McCluskeya** lub algorytmem Espresso w narzędziach EDA) polega na znalezieniu równoważnej logicznie postaci o najmniejszej liczbie literałów i termów (najprostsza SOP/POS).

**Znaczenie w projektowaniu układów cyfrowych:**
- **zmniejszenie liczby bramek i wejść bramek** (mniejszy koszt w układach dyskretnych i mniejsza powierzchnia krzemu w ASIC/LUT-ów w FPGA),
- **obniżenie poboru mocy** (mniejsza liczba przełączanych węzłów i pojemności),
- **zwiększenie maksymalnej częstotliwości pracy** (krótsza ścieżka krytyczna – mniejsza liczba poziomów logiki),
- **ułatwienie testowania i weryfikacji**,
- *(uwaga praktyczna:* w układach kombinacyjnych celowa nadmiarowość – dodanie implicentu uzgadniającego – bywa stosowana w celu **eliminacji hazardu statycznego**).

---

### 73. Różnice w działaniu zatrzasków (latch) i przerzutników synchronicznych (flip-flop)

| Cecha | Zatrzask (*Latch*) | Przerzutnik synchroniczny (*Flip-Flop*) |
|---|---|---|
| **Sposób wyzwalania** | **Poziomem** sygnału zezwolenia (`EN`/`CLK` = 1 lub 0 – *level-sensitive*) | **Zboczem** sygnału zegarowego (narastającym lub opadającym – *edge-triggered*) |
| **Przezroczystość** | Podczas aktywnego poziomu wyjście `Q` na bieżąco śledzi zmiany wejścia `D` (jest „przezroczysty”) | Zmienia stan wyłącznie w dyskretnej chwili zbocza zegara (nieprzezroczysty) |
| **Złożoność / powierzchnia** | Mniejszy (np. 1 blok zatrzasku, mniej tranzystorów) | Większy (np. struktura Master-Slave – 2 zatrzaski) |
| **Odporność na zakłócenia / projektowanie** | Trudniejszy w analizie czasowej (STA), ryzyko powstawania niepożądanych pętli i hazardów | Standard w synchronicznych układach cyfrowych (ASIC/FPGA), proste wyznaczanie czasów `setup`/`hold` |
| **Typowe użycie** | Szybkie niestandardowe ścieżki CPU, często niepożądane przy błędnym zapisie `if` w HDL | Rejestry, liczniki, automaty skończone (FSM) |

---

### 74. Automat sekwencyjny synchroniczny – porównanie automatów Moore’a i Mealy’ego

**Automat sekwencyjny synchroniczny (FSM)** to układ cyfrowy złożony z rejestru stanu (przerzutniki taktowane wspólnym zegarem), logiki kombinacyjnej stanu następnego ($s(t+1) = f(s(t), x(t))$) oraz logiki wyjściowej.

| Cecha | Automat Moore’a | Automat Mealy’ego |
|---|---|---|
| **Zależność wyjścia** | Wyjście zależy **wyłącznie od bieżącego stanu**: $y = g(s)$ | Wyjście zależy od **stanu ORAZ bieżących wejść**: $y = g(s, x)$ |
| **Liczba stanów** | Zwykle większa (każda różna wartość wyjścia wymaga osobnego stanu) | Zwykle mniejsza (bardziej zwarty) |
| **Szybkość reakcji** | Wyjście zmienia się dopiero po następnym zboczu zegara (opóźnienie o 1 takt) | Reaguje **natychmiast** w tym samym takcie po zmianie wejścia |
| **Odporność na zakłócenia (szpilki)** | Wyjścia są czyste/zsynchronizowane z zegarem | Wyjścia mogą zawierać krótkie zakłócenia (*glitches*) z logiki kombinacyjnej |
| **Zastosowanie** | Większość bezpiecznych kontrolerów w FPGA/ASIC | Szybkie detektory sekwencji, tam gdzie kluczowe jest opóźnienie 0 taktów |

---

### 75. Zjawisko hazardu w układach cyfrowych

**Hazard** to powstawanie krótkotrwałych, niepożądanych stanów przejściowych (szpilek / *glitches*) na wyjściu układu kombinacyjnego przy zmianie sygnałów wejściowych, wynikające z nierównych czasów propagacji sygnałów przez różne ścieżki bramek.

**Rodzaje hazardu:**
- **statyczny (typu 0 lub 1):** wyjście powinno pozostać stałe (`0` lub `1`), a chwilowo przyjmuje wartość przeciwną,
- **dynamiczny:** wyjście powinno zmienić stan raz (np. $0\to 1$), a oscyluje wielokrotnie ($0\to 1\to 0\to 1$),
- **funkcjonalny:** wywołany jednoczesną zmianą kilku wejść (nieusuwalny samą zmianą realizacji logicznej),
- **logiczny (strukturalny):** powstaje przy zmianie jednej zmiennej (usuwalny przez dodanie nadmiarowego implikanta – termu uzgadniającego – w tablicy Karnaugha).

**Zagrożenia:** w układach asynchronicznych lub gdy sygnał wyjściowy zasila bezpośrednio wejścia zegarowe/resetu przerzutników, szpilka może zostać błędnie zinterpretowana jako prawidłowe zdarzenie, prowadząc do utraty poprawności działania układu. W układach w pełni synchronicznych nie szkodzi, o ile ustabilizuje się przed nadejściem zbocza zegara (warunek $t_{\text{setup}}$).

---

### 76. Język opisu sprzętu HDL i jego rola w projektowaniu układów cyfrowych

**HDL (*Hardware Description Language*, np. VHDL, Verilog, SystemVerilog)** służy do formalnego modelowania struktury, zachowania i zależności czasowych układów cyfrowych. W przeciwieństwie do języków programowania (wykonujących instrukcje sekwencyjnie), HDL opisuje **sprzęt działający współbieżnie**.

**Rola na kolejnych etapach przepływu projektowego (design flow):**
1. **Specyfikacja i modelowanie behawioralne:** wysokopoziomowy opis architektury i algorytmu.
2. **Opis RTL (*Register-Transfer Level*):** syntetyzowalny opis przepływu danych między rejestrami i logiką kombinacyjną.
3. **Symulacja funkcjonalna i weryfikacja:** uruchamianie środowisk testowych (*testbench*, asercje SVA) przed poniesieniem kosztów sprzętowych.
4. **Synteza logiczna:** automatyczne tłumaczenie kodu HDL na listę połączeń bramek (*netlist*) lub zasobów FPGA (LUT, FF).
5. **Symulacja post-synteza / post-P&R (z czasowaniem):** weryfikacja z rzeczywistymi opóźnieniami ścieżek (*back-annotation*, pliki SDF) oraz analiza statyczna czasów (STA).

---

### 77. Bloki IP (Intellectual Property) w projektowaniu systemów SoC

**Bloki IP (*IP Cores*)** to gotowe, wcześniej zaprojektowane i zweryfikowane moduły funkcjonalne (np. rdzeń procesora ARM/RISC-V, kontroler DDR, USB, PCIe, kodek wideo), licencjonowane do wielokrotnego użycia w układach FPGA lub ASIC/SoC.

**Klasyfikacja:**
- **Soft IP:** dostarczane jako syntetyzowalny kod źródłowy HDL (największa elastyczność, niezależność od technologii, trudniejsza gwarancja wydajności).
- **Firm IP:** zsyntetyzowana lista połączeń (*netlist*) dostosowana do konkretnej rodziny FPGA.
- **Hard IP:** gotowy fizyczny projekt topografii (layout GDSII) zoptymalizowany pod konkretną technologię krzemową (np. PHY DDR, PLL, analogowe ADC/DAC) – najlepsze parametry, brak możliwości modyfikacji.

**Znaczenie:** dramatycznie przyspieszają *time-to-market*, zmniejszają ryzyko błędów projektowych oraz obniżają koszt wytwarzania złożonych układów SoC.

---

### 78. Porównanie architektur Harvard i von Neumanna

| Cecha | Architektura von Neumanna (princetońska) | Architektura Harvarda |
|---|---|---|
| **Pamięć programu i danych** | **Wspólna** pamięć i wspólna przestrzeń adresowa | **Oddzielne** pamięci i oddzielne magistrale |
| **Przepustowość / wąskie gardło** | Jednoczesny dostęp do rozkazu i danych niemożliwy (*wąskie gardło von Neumanna*) | Możliwość jednoczesnego pobrania rozkazu i operandu w jednym takcie (większa wydajność) |
| **Elastyczność** | Program może dynamicznie traktować kod jako dane (np. ładowanie aplikacji do RAM) | Mniejsza elastyczność (często Flash na kod + SRAM na dane w MCU) |
| **Zastosowanie** | Klasyczne komputery PC, serwery (w widoku programisty) | Mikrokontrolery (AVR, PIC), procesory DSP |

**Realizacja we współczesnych systemach (CPU i SoC):**
Dominuje **zmodyfikowana architektura Harvarda**: na zewnątrz procesora istnieje jednolita pamięć główna (model von Neumanna – spójna przestrzeń adresowa i łatwe ładowanie programów), natomiast wewnątrz rdzenia pamięć podręczna **L1 jest rozdzielona na I-Cache (rozkazy) i D-Cache (dane)** (w Cortex-M często oddzielne magistrale I-Code, D-Code, System), co eliminuje wąskie gardło przy zachowaniu elastyczności.

---

### 79. Porównanie architektur listy rozkazów (ISA) CISC i RISC

| Cecha | CISC (*Complex Instruction Set Computer*, np. x86) | RISC (*Reduced Instruction Set Computer*, np. ARM, RISC-V) |
|---|---|---|
| **Złożoność rozkazów** | Bogata, rozbudowane rozkazy (jedna instrukcja robi wiele operacji, np. arytmetyka bezpośrednio na pamięci) | Mała, proste i jednorodne rozkazy (każdy wykonuje jedną prostą czynność) |
| **Długość kodu rozkazu** | Zmienna (np. 1–15 bajtów w x86) | Stała (np. 32 bity; warianty skompresowane 16-bit: Thumb, RVC) |
| **Dostęp do pamięci** | Wiele rozkazów operuje bezpośrednio na pamięci | Architektura **Load–Store** (tylko rozkazy odczytu/zapisu dotykają pamięci, reszta na rejestrach) |
| **Liczba rejestrów** | Mniejsza (historycznie) | Duża (np. 16 lub 32 rejestry ogólnego przeznaczenia) |
| **Dekoder i potokowość** | Złożony dekoder (mikrokod), trudniejsza potokowość | Prosty dekoder sprzętowy, naturalna realizacja potokowości (1 rozkaz/takt) |
| **Gęstość kodu vs moc** | Zazwyczaj większa gęstość kodu | Historycznie większy kod; niższy pobór mocy i mniejsza powierzchnia krzemu |

*Współcześnie granice się zacierają: procesory x86 wewnętrznie tłumaczą złożone rozkazy CISC na proste mikrooperacje RISC-owe ($\mu$ops), a ARM rozszerza listę rozkazów o specjalistyczne instrukcje wektorowe/AI.*

---

### 80. Architektura systemów Internetu Rzeczy (IoT), wyzwania i technologie

**Podstawowe elementy i architektura (model warstwowy):**
1. **Warstwa percepcji (węzły końcowe):** czujniki, elementy wykonawcze, mikrokontroler o niskim poborze mocy, zasilanie (bateria / *energy harvesting*).
2. **Warstwa sieciowa / bramy (Gateway):** transmisja danych do internetu (BLE, Zigbee, Thread, Wi-Fi, LoRaWAN, NB-IoT/LTE-M, Ethernet).
3. **Warstwa przetwarzania (Edge / Chmura):** brokerzy wiadomości (MQTT, CoAP, HTTP), bazy szeregów czasowych, analityka danych, ML.
4. **Warstwa aplikacji:** dashboardy webowe/mobilne, alarmy, sterowanie.

**Wyzwania projektowe i użytkowe:**
- **bezpieczeństwo i prywatność:** ograniczone zasoby na kryptografię, podatność fizyczna węzłów, konieczność bezpiecznego uruchamiania (*Secure Boot*) i aktualizacji OTA,
- **energooszczędność:** lata pracy na jednej baterii (agresywne tryby uśpienia),
- **skalowalność, interoperacyjność i zarządzanie flotą** tysięcy urządzeń,
- niezawodność łączności w trudnych warunkach radiowych.

---

### 81. Organizacja oprogramowania wbudowanego: pętla superloop (tło + przerwania)

Architektura **foreground/background** (*superloop*):
- **Zadania drugoplanowe (tło – *background*):** główna nieskończona pętla `while(1)` wykonująca kolejno logikę aplikacji (np. przetwarzanie ramek, sterowanie wyświetlaczem, maszyna stanów).
- **Zadania pierwszoplanowe (*foreground*):** **procedury obsługi przerwań (ISR)** wyzwalane sprzętowo (np. timer, odebrany bajt UART, zbocze na pinie).

**Sposób reakcji na zdarzenia:** ISR powinno być **jak najkrótsze** – zapisuje dane do bufora (np. kołowego) lub ustawia ulotną flagę (`volatile`) i natychmiast wraca; ciężkie przetwarzanie realizuje pętla `while(1)` po wykryciu flagi.

- **Zalety:** minimalne zużycie pamięci RAM/Flash (brak stosów wielu wątków), pełna prostota i brak narzutu przełączania kontekstu, brak klasycznych zakleszczeń (deadlocków).
- **Wady:** brak prawdziwej wielozadaniowości i priorytetów w tle, trudne zapewnienie twardego determinizmu czasowego w miarę rozrostu projektu (jedno wolne zadanie w pętli blokuje wszystkie pozostałe), gorsza czytelność i skalowalność niż w RTOS.

---

### 82. System operacyjny czasu rzeczywistego (RTOS)

**RTOS (*Real-Time Operating System*, np. FreeRTOS, Zephyr, QNX, ThreadX)** gwarantuje wykonanie krytycznych zadań w ściśle określonym, przewidywalnym czasie (**determinizm**, niekoniecznie sama „szybkość”). Dzieli się na **twardy** (*hard real-time* – przekroczenie terminu to awaria systemu, np. ABS) i **miękki** (*soft* – spadek jakości).

**Sposób realizacji wielu zadań:**
- **planista (*scheduler*) oparty na priorytetach** (zazwyczaj wywłaszczający – *preemptive*): zawsze wykonuje się gotowe zadanie o najwyższym priorytecie (dla równych – *round-robin*),
- każdemu zadaniu przydzielony jest osobny **stos** oraz blok kontrolny zadania (TCB); podczas **przełączania kontekstu** zapisywane/odtwarzane są rejestry CPU,
- mechanizmy komunikacji i synchronizacji między zadaniami: **kolejki, semafory, mutexy** (z dziedziczeniem priorytetów przeciw *priority inversion*), flagi zdarzeń (*event groups*).

- **Zalety:** modularność i skalowalność kodu, łatwa obsługa zadań o różnych wymaganiach czasowych, gotowe stosy sieciowe/systemy plików, automatyczne usypianie CPU w zadaniu *Idle*.
- **Wady i ograniczenia:** większe zużycie pamięci RAM (osobne stosy dla wątków) i Flash, narzut czasowy przełączania kontekstu, ryzyko błędów współbieżności (*race condition*, *deadlock*, *stack overflow*, *priority inversion*).

---

### 83. Architektura ARM z uwzględnieniem podstawowych układów peryferyjnych

**ARM** to najpopularniejsza rodzina 32-bitowych (i 64-bitowych) rdzeni RISC opartych na architekturze **Load–Store** (32-bitowe instrukcje oraz gęsty kod 16-bitowy **Thumb/Thumb-2**). Dzieli się na profile:
- **Cortex-A** (*Application*): systemy z MMU (Linux, Android – smartfony, SBC),
- **Cortex-R** (*Real-Time*): wysoka niezawodność i determinizm (motoryzacja, dyski SSD),
- **Cortex-M** (*Microcontroller*): mikrokontrolery (M0/M0+, M3, M4/M7 z FPU i instrukcjami DSP, M33 z TrustZone).

**Typowa budowa MCU ARM Cortex-M i peryferia:**
- zmodyfikowana architektura Harvarda (magistrale I-Code, D-Code, System łączone przez matrycę AHB/APB),
- zintegrowane peryferia rdzenia: **NVIC** (zagnieżdżony wektorowy kontroler przerwań o krótkim czasie reakcji), **SysTick** (24-bitowy timer systemowy dla RTOS), opcjonalnie **MPU** (jednostka ochrony pamięci) i **FPU**,
- peryferia układu producenta (np. STM32, nRF): kontroler **DMA**, GPIO, timery zaawansowane (PWM, enkodery), ADC/DAC, UART/USART, SPI, I²C, I²S, CAN/FDCAN, USB, Ethernet, moduły kryptograficzne/AES, zegar RTC.

---

### 84. Języki programowania i środowiska dla systemów wbudowanych

| Język | Zalety | Wady |
|---|---|---|
| **C** | Standard branżowy; pełna kontrola nad pamięcią i rejestrami, minimalny narzut, znakomita przenośność | Łatwo o błędy pamięci (wskaźniki, przepełnienie bufora), brak natywnych obiektów |
| **C++ (Embedded)** | Abstrakcje o zerowym narzucie (*zero-cost abstractions*), silniejsze typowanie, szablony, OOP | Ryzyko rozrostu kodu (wyjątki, RTTI, dynamiczna alokacja sterty – często wyłączane) |
| **Rust** | Bezpieczeństwo pamięci i wątków gwarantowane na etapie kompilacji bez *garbage collectora*, wydajność jak C | Stroma krzywa uczenia, mniejszy ekosystem starszych bibliotek BSP |
| **Asembler** | Maksymalna kontrola nad taktami zegara i kodem rozruchowym (*startup*) | Nieprzenośny, trudny w utrzymaniu |
| **MicroPython / Python** | Błyskawiczne prototypowanie, prostota | Bardzo duże zużycie RAM/Flash, brak twardego determinizmu czasowego |

**Środowiska (IDE i narzędzia):** kompilatory (GCC `arm-none-eabi`, Clang/LLVM, IAR, Keil), IDE (VS Code + PlatformIO/CMake, STM32CubeIDE, Keil MDK, Zephyr/west), debugery sprzętowe (JTAG/SWD: ST-Link, J-Link, OpenOCD) oraz narzędzia analizy statycznej.

---

### 85. Analiza operatorowa (Laplace’a) dla obwodów I i II rzędu

Przekształcenie Laplace’a $\mathcal{L}\{f(t)\} = F(s) = \int_0^\infty f(t)e^{-st}dt$ zamienia liniowe równania różniczkowe (w dziedzinie czasu) na **równania algebraiczne** (w dziedzinie zespolonej $s = \sigma + j\omega$), automatycznie uwzględniając warunki początkowe ($u_C(0^-), i_L(0^-)$).

**Modele operatorowe elementów (z warunkami początkowymi):**
- rezystor: $Z_R(s) = R$,
- kondensator: $Z_C(s) = \frac{1}{sC}$ (szeregowo źródło napięciowe $\frac{u_C(0^-)}{s}$),
- cewka: $Z_L(s) = sL$ (szeregowo źródło napięciowe $-L i_L(0^-)$).

**Procedura dla obwodów I i II rzędu:**
1. Zbudować schemat operatorowy z warunkami początkowymi.
2. Obliczyć napięcie lub prąd (np. dzielnikiem napięcia, metodą węzłową) – otrzymuje się funkcję wymierną $Y(s) = H(s)X(s) + Y_{\text{init}}(s)$.
3. Rozłożyć na ułamki proste.
4. Wykonać odwrotne przekształcenie $\mathcal{L}^{-1}\{Y(s)\}$:
   - **I rząd (RC, RL):** pojedynczy biegun rzeczywisty $s_1 = -1/\tau \implies$ przebieg wykładniczy $e^{-t/\tau}$.
   - **II rząd (RLC):** dwa bieguny (pierwiastki równania kwadratowego):
     - dwa różne rzeczywiste $\to$ odpowiedź aperiodyczna przetłumiona,
     - podwójny rzeczywisty $\to$ tłumienie krytyczne,
     - para zespolona sprzężona ($-\alpha \pm j\omega_d$) $\to$ drgania tłumione $e^{-\alpha t}\cos(\omega_d t + \phi)$.

---

### 86. Języki opisu sprzętu VHDL i Verilog – porównanie

| Cecha | VHDL | Verilog (IEEE 1364 / SystemVerilog) |
|---|---|---|
| **Składnia / pochodzenie** | Wywodzi się z języka **Ada** (bardzo rozbudowana, formalna) | Wywodzi się z języka **C** (zwięzła, czytelna dla programistów C) |
| **Typowanie** | **Silnie typowany** (nie pozwala przypadkowo łączyć np. `integer` z `std_logic_vector` – bezpieczniejszy) | **Słabo typowany** (automatyczna konwersja szerokości bitów – łatwiej o trudne do wykrycia błędy) |
| **Rozróżnianie wielkości liter** | Nie (case-insensitive) | Tak (case-sensitive) |
| **Możliwości weryfikacji** | Skromniejsze w czystym VHDL (rozszerzenia OSVVM) | W **SystemVerilog** potężne narzędzia weryfikacyjne (OOP, UVM, asercje SVA) |
| **Popularność / regiony** | Dominujący w Europie, sektorze lotniczo-kosmicznym, wojskowym i tradycyjnym FPGA | Dominujący w USA/Azji i w projektowaniu układów **ASIC** |

*Oba języki mają porównywalną moc w opisie syntetyzowalnego kodu RTL i są obsługiwane przez wszystkie główne narzędzia EDA.*

---

### 87. Transformata Fouriera – definicja i obszary zastosowań

**Transformata Fouriera** przekształca sygnał z dziedziny czasu $x(t)$ na jego reprezentację w dziedzinie częstotliwości $X(f)$ (widmo amplitudowe $|X(f)|$ i fazowe $\arg X(f)$):
$$X(f) = \int_{-\infty}^{\infty} x(t) e^{-j 2\pi f t}\, dt, \qquad x(t) = \int_{-\infty}^{\infty} X(f) e^{j 2\pi f t}\, df$$

Dla sygnałów dyskretnych stosuje się **DFT** (Dyskretna Transformata Fouriera), obliczana w praktyce za pomocą ultraszybkiego algorytmu **FFT** (złożoność $O(N\log N)$ zamiast $O(N^2)$).

**Obszary zastosowań:**
- analiza widmowa sygnałów (oscyloskopy, analizatory widma, wibrometria, akustyka),
- telekomunikacja (modulacja OFDM, analiza pasma),
- filtrowanie sygnałów i projektowanie filtrów cyfrowych/analogowych,
- przetwarzanie obrazów (2D FFT – kompresja JPEG, usuwanie periodycznych szumów),
- optyka falowa (dyfrakcja Fraunhofera, spektroskopia FTIR),
- medycyna (rekonstrukcja obrazów MRI i tomografii komputerowej).

---

### 88. Układy I i II rzędu (RC, RL, RLC) i ich cechy

**Rząd układu** odpowiada stopniowi równania różniczkowego opisującego obwód – zazwyczaj liczbie niezależnych elementów magazynujących energię ($L$ i $C$).

**Układy I rzędu (RC, RL):**
- równanie pierwszego rzędu z jedną **stałą czasową** ($\tau = RC$ lub $\tau = L/R$),
- brak oscylacji (odpowiedź skokowa monotoniczna typu $1 - e^{-t/\tau}$ lub $e^{-t/\tau}$),
- nachylenie charakterystyki amplitudowej w paśmie zaporowym: **$-20\ \text{dB/dek}$** ($-6\ \text{dB/okt}$), maksymalne przesunięcie fazy: $\pm 90^\circ$,
- funkcje: proste filtry dolno-/górnoprzepustowe, układy całkujące/różniczkujące, obwody opóźniające.

**Układy II rzędu (RLC – szeregowy lub równoległy):**
- równanie drugiego rzędu charakteryzowane przez **częstotliwość drgań własnych $\omega_0 = \frac{1}{\sqrt{LC}}$** oraz **współczynnik tłumienia $\zeta$** (lub dobroć $Q = \frac{1}{2\zeta}$):
  - szeregowy RLC: $\zeta = \frac{R}{2}\sqrt{\frac{C}{L}}$,
  - równoległy RLC: $\zeta = \frac{1}{2R}\sqrt{\frac{L}{C}}$,
- mogą wystąpić **oscylacje** i zjawisko **rezonansu** (wzajemna wymiana energii między polem elektrycznym $C$ a magnetycznym $L$),
- nachylenie charakterystyki amplitudowej w paśmie zaporowym: **$-40\ \text{dB/dek}$**, maksymalne przesunięcie fazy: $\pm 180^\circ$,
- funkcje: filtry pasmowoprzepustowe/zaporowe (selektory częstotliwości), obwody rezonansowe w radiotechnice, modele filtrów wyjściowych przetwornic DC-DC.

---

### 89. Twierdzenie Nyquista–Shannona i jego zastosowanie w próbkowaniu sygnałów

**Twierdzenie o próbkowaniu (Nyquista–Shannona):** sygnał ciągły o widmie ograniczonym od góry maksymalną częstotliwością $f_{\max}$ może być **dokładnie i jednoznacznie odtworzony** ze swoich dyskretnych próbek pobranych w równych odstępach czasu $T_s = 1/f_s$, jeżeli częstotliwość próbkowania spełnia warunek:
$$f_s > 2 f_{\max}$$
Wartość $2f_{\max}$ nazywa się **częstotliwością Nyquista** (zaś $f_s / 2$ – maksymalną częstotliwością niealiasowaną).

**Zastosowanie i konsekwencje praktyczne:**
- **Aliasing:** gdy $f_s < 2 f_{\max}$, składowe widma powyżej $f_s/2$ „zawijają się” w dół pasma podstawowego, trwale zniekształcając sygnał (nie da się ich potem odfiltrować).
- **Filtr antyaliasingowy:** przed przetwornikiem ADC należy zawsze umieścić analogowy filtr dolnoprzepustowy wycinający częstotliwości powyżej $f_s/2$.
- **Próbkowanie nadmiarowe (*oversampling*):** w praktyce stosuje się $f_s$ znacznie wyższe od $2f_{\max}$ (np. $f_s \ge 5\text{–}10 f_{\max}$), aby złagodzić wymagania na stromość filtru antyaliasingowego oraz obniżyć gęstość widmową szumu kwantyzacji.