# Opracowanie zagadnień na egzamin dyplomowy inżynierski – specjalność EiF

---

## 1. Mechanizmy strat w światłowodach włóknowych

Całkowite tłumienie światłowodu wyraża się zazwyczaj w decybelach na kilometr ($\text{dB/km}$):

$$\alpha=\frac{10}{L}\log_{10}\left(\frac{P_{\text{we}}}{P_{\text{wy}}}\right)$$

gdzie $L$ to długość włókna w $\text{km}$, a $P_{\text{we}},P_{\text{wy}}$ to moce wejściowa i wyjściowa. Główne mechanizmy strat:

* **Absorpcja wewnętrzna (materiałowa):** pochłanianie fotonów przez sam materiał szkła kwarcowego ($\text{SiO}_2$). W ultrafiolecie (UV) wynika z przejść elektronowych (tzw. ogon Urbacha), a w podczerwieni (IR, powyżej ok. $1600\text{ nm}$) z rezonansowych drgań sieci atomowej (wiązania $\text{Si–O}$).
* **Absorpcja zewnętrzna (domieszkowa):** spowodowana zanieczyszczeniami, głównie jonami hydroksylowymi $\text{OH}^-$ (charakterystyczny pik wodny w okolicy $1383\text{ nm}$) oraz jonami metali przejściowych ($\text{Fe}^{2+},\text{Cu}^{2+},\text{Co}^{2+}$).
* **Rozpraszanie Rayleigha:** rozpraszanie na mikroskopijnych fluktuacjach gęstości i współczynnika załamania szkła o rozmiarach mniejszych niż długość fali $\lambda$. Jest dominującym mechanizmem strat w oknie telekomunikacyjnym i maleje proporcjonalnie do $\lambda^{-4}$:
$$\alpha_R\propto\frac{1}{\lambda^4}$$
* **Rozpraszanie Mie:** rozpraszanie na większych niejednorodnościach strukturalnych (pęcherzyki powietrza, wtrącenia, defekty granicy rdzeń–płaszcz).
* **Zjawiska nieliniowe (przy dużych mocach):** wymuszone rozpraszanie Ramana (SRS) oraz Brillouina (SBS), przenoszące energię do fal o niższej częstotliwości lub odbitej wstecz.
* **Straty zgięciowe:**
  * *makrozgięcia* – wyginanie włókna poniżej dopuszczalnego promienia powoduje wyjście części pola modowego poza kąt graniczny całkowitego wewnętrznego odbicia (szczególnie silne dla dłuższych fal),
  * *mikrozgięcia* – losowe, lokalne odkształcenia osi włókna (np. nacisk powłoki lub kabla) wywołujące sprzęganie modów prowadzonych z modami promieniującymi.
* **Straty połączeniowe i sprzęgania:** niedopasowanie geometryczne (średnice rdzeni, niecentryczność, szczelina powietrzna generująca odbicia Fresnela) oraz niedopasowanie apertury numerycznej ($\text{NA}$) na spawach i złączach.

---

## 2. Dyspersja w światłowodach włóknowych: opis, klasyfikacja, metody kompensacji i minimalizacji

**Dyspersja** to zjawisko rozmywania (poszerzania) w czasie impulsów optycznych podczas propagacji w światłowodzie, wynikające z zależności prędkości grupowej sygnału od modu, długości fali lub polaryzacji. Prowadzi do interferencji międzysymbolowej (ISI) i ogranicza iloczyn pasma i odległości transmisji.

**Klasyfikacja (przyczyny):**
* **Dyspersja modowa (międzymodowa):** występuje wyłącznie w światłowodach wielomodowych (MMF). Różne mody pokonują drogi optyczne o różnej długości, więc docierają do końca włókna w różnym czasie.
* **Dyspersja chromatyczna (wewnątrzmodowa):** występuje w każdym światłowodzie (kluczowa w jednomodowym SMF), wynika ze skończonej szerokości widmowej źródła światła $\Delta\lambda$:
  * *materiałowa* – zależność współczynnika załamania szkła $n(\lambda)$ od długości fali,
  * *falowodowa* – zależność efektywnego współczynnika załamania modu $n_{\text{eff}}(\lambda)$ od relacji rozmiaru rdzenia do długości fali (rozkład pola między rdzeniem a płaszczem zmienia się z $\lambda$).
  Dla standardowego włókna SMF (G.652) składowe te znoszą się przy $\lambda\approx 1310\text{ nm}$ (zero dyspersji), a przy $1550\text{ nm}$ dyspersja wynosi ok. $17\text{ ps/(nm}\cdot\text{km)}$.
* **Dyspersja polaryzacyjna (PMD):** wynika z resztkowej dwójłomności włókna (owalność rdzenia, naprężenia mechaniczne), przez co dwie ortogonalne składowe polaryzacyjne modu podstawowego $\text{HE}_{11}$ rozchodzą się z różną prędkością grupową.

**Metody minimalizacji i kompensacji:**
* eliminacja dyspersji modowej: stosowanie włókien gradientowych (w MMF) lub jednomodowych (SMF),
* źródła wąskopasmowe (lasery DFB, modulatory zewnętrzne zamiast bezpośredniej modulacji minimalizujące *chirp*),
* włókna o zmodyfikowanym profilu współczynnika załamania: włókna z przesuniętą dyspersją (DSF, zero w $1550\text{ nm}$) lub niezerową przesuniętą dyspersją (NZDSF – zapobiega mieszaniu czterofalowemu FWM w systemach DWDM),
* włókna kompensujące dyspersję (DCF) o silnej ujemnej dyspersji chromatycznej,
* światłowodowe siatki Bragga ze zmiennym okresem (CFBG – *chirped FBG*),
* kompensacja elektroniczna/cyfrowa (DSP) w odbiornikach koherentnych.

---

## 3. Światłowodowa siatka Bragga: budowa, wytwarzanie, zasada działania, parametry, właściwości czujnikowe

* **Budowa:** krótki odcinek rdzenia światłowodu (zwykle domieszkowanego $\text{Ge}$ dla zwiększenia fotoczułości), w którym wytworzono periodyczną modulację współczynnika załamania światła $n_{\text{eff}}$ o stałym (lub zmiennym) okresie $\Lambda$.
* **Metody wytwarzania:** naświetlanie rdzenia światłem UV (np. laserem ekscymerowym lub argonowym o podwojonej częstotliwości):
  * *metoda maski fazowej* – najpopularniejsza w produkcji seryjnej (maska generuje prążki interferencyjne wzdłuż rdzenia),
  * *interferometr holograficzny (dwuwiązkowy)* – pozwala łatwo zmieniać okres $\Lambda$ kątem skrzyżowania wiązek,
  * *metoda punkt po punkcie* – zapis laserem femtosekundowym bezpośrednio przez powłokę ochronną.
* **Zasada działania:** siatka działa jak selektywny filtr odbiciowy. Częściowe odbicia na kolejnych periodycznych zmianach $n_{\text{eff}}$ interferują konstruktywnie tylko dla długości fali spełniającej **warunek Bragga**:
$$\lambda_B=2n_{\text{eff}}\Lambda$$
  Pozostałe długości fali przechodzą przez siatkę bez większego tłumienia.
* **Główne parametry:** długość fali Bragga $\lambda_B$, maksymalny współczynnik odbicia $R_{\max}$ (zależy od długości siatki $L$ i głębokości modulacji $\Delta n$), szerokość widmowa połówkowa ($\text{FWHM}$), tłumienie listków bocznych (poprawiane przez apodyzację).
* **Właściwości czujnikowe:** zarówno $\Lambda$, jak i $n_{\text{eff}}$ zależą od temperatury $\Delta T$ oraz odkształcenia mechanicznego $\varepsilon$, co wywołuje liniowe przesunięcie fali Bragga:
$$\frac{\Delta\lambda_B}{\lambda_B}=(1-p_e)\varepsilon+(\alpha_\Lambda+\alpha_n)\Delta T$$
  gdzie $p_e$ to stała fotoelastyczna, $\alpha_\Lambda$ – współczynnik rozszerzalności cieplnej, $\alpha_n$ – współczynnik termooptyczny. Dla typowego włókna przy $1550\text{ nm}$ czułość wynosi ok. $1{,}2\text{ pm/}\mu\varepsilon$ oraz ok. $10\text{ pm/K}$. Siatki umożliwiają łatwe multipleksowanie widmowe (WDM) wielu czujników na jednym włóknie i są odporne na zakłócenia EMI.

---

## 4. Wzmacniacze optyczne: zasada działania, klasyfikacja, główne parametry

* **Zasada działania:** wzmacniają sygnał bezpośrednio w dziedzinie optycznej (bez konwersji O–E–O) dzięki zjawisku **emisji wymuszonej**. Pompowanie (optyczne lub elektryczne) wytwarza inwersję obsadzeń w ośrodku czynnym, a nadchodzące fotony sygnału wyzwalają emisję kolejnych fotonów o tej samej fazie, kierunku, polaryzacji i częstotliwości.
* **Klasyfikacja:**
  * **EDFA (Erbium-Doped Fiber Amplifier):** włókno domieszkowane jonami erbu $\text{Er}^{3+}$, pompowane optycznie laserami $980\text{ nm}$ lub $1480\text{ nm}$. Wzmacnia w oknie telekomunikacyjnym C ($1530\text{–}1565\text{ nm}$) i L. Niskie szumy, duże wzmocnienie, brak zależności od polaryzacji.
  * **SOA (Semiconductor Optical Amplifier):** struktura półprzewodnikowa podobna do diody laserowej z warstwami antyrefleksyjnymi (tłumienie oscylacji). Pompowany prądem elektrycznym. Bardzo mały (możliwość integracji w PIC), szerokie pasmo i dostępność dla różnych długości fal (np. $1310\text{ nm}$), ale wyższe szumy i silne nieliniowości (XGM, XPM).
  * **Wzmacniacze Ramana:** wykorzystują wymuszone rozpraszanie Ramana (SRS) bezpośrednio w światłowodzie transmisyjnym pompowanym dużymi mocami o długości fali krótszej o ok. $100\text{ nm}$. Wzmacniają rozproszonym ośrodku (bardzo niski efektywny współczynnik szumów).
* **Główne parametry:** wzmocnienie sygnału $G\text{ [dB]}$, pasmo wzmocnienia oraz płaskość charakterystyki wzmocnienia (ważna w DWDM), współczynnik szumów $NF$ (związany z emisją spontaniczną wzmocnioną ASE; granica kwantowa dla dużego $G$ to $3\text{ dB}$), wyjściowa moc nasycenia $P_{\text{sat}}$, wrażliwość na polaryzację (PDG).

---

## 5. Definicja modułu, zalety i wady modułowego konstruowania sprzętu elektronicznego

**Moduł** to funkcjonalnie, elektrycznie i konstrukcyjnie wyodrębniony podzespół (blok) urządzenia elektronicznego, posiadający standaryzowane wymiary mechaniczne oraz znormalizowane interfejsy (złącza) elektryczne/sygnałowe, który może być niezależnie projektowany, wytwarzany, testowany i wymieniany.

* **Zalety:**
  * łatwość serwisowania i napraw (szybka wymiana uszkodzonego modułu – niski MTTR),
  * możliwość równoległego projektowania, produkcji i testowania przez różne zespoły,
  * skalowalność i konfigurowalność systemu pod potrzeby klienta (łatwa rozbudowa),
  * ponowne wykorzystanie sprawdzonych bloków w kolejnych generacjach urządzeń,
  * ułatwiona izolacja zakłóceń (np. ekranowanie modułu RF lub oddzielenie zasilacza).
* **Wady:**
  * większa objętość, masa i koszt (dodatkowe złącza, obudowy, prowadnice),
  * obniżenie niezawodności mechaniczno-elektrycznej wynikające z dużej liczby połączeń rozłącznych (korozja, utrata styku, wrażliwość na wibracje),
  * pogorszenie integralności sygnałów w.cz. i straty pasożytnicze na złączach i magistralach,
  * trudniejsze zarządzanie ciepłem (bariery termiczne między obudowami modułów).

---

## 6. Technologie i poziomy montażu sprzętu elektronicznego

**Poziomy montażu (opakowania, *packaging*):**
* **Poziom 0:** struktura półprzewodnikowa (*die*/chip) i połączenia wewnątrz układu scalonego.
* **Poziom 1:** obudowanie chipa (połączenia *die* z wyprowadzeniami obudowy – *wire bonding*, *flip-chip*, obudowy QFN, BGA, SOIC, DIP).
* **Poziom 2:** montaż elementów dyskretnych i obudowanych układów na obwodzie drukowanym (PCB).
* **Poziom 3:** łączenie pakietów PCB w moduły, kasety, bloki (np. na płycie *backplane* w systemach typu rack).
* **Poziom 4:** integracja kaset/bloków w kompletne szafy sterownicze lub finalny system/urządzenie.

**Technologie montażu na PCB:**
* **THT (montaż przewlekany):** wyprowadzenia elementów przechodzą przez metalizowane otwory w PCB i są lutowane po przeciwnej stronie. Zapewnia dużą wytrzymałość mechaniczną (złącza, elementy mocy), ale zajmuje dużo miejsca i ogranicza miniaturyzację.
* **SMT (montaż powierzchniowy):** elementy SMD (bez wyprowadzeń przewlekanych) są lutowane bezpośrednio do pól lutowniczych (padów) na powierzchni PCB. Umożliwia montaż dwustronny, dużą gęstość upakowania, pełną automatyzację i mniejsze pasożytnicze indukcyjności/pojemności.
* **Montaż mieszany (THT + SMT):** łączenie obu technologii na jednej płytce.
* **Technologie zaawansowane (CSP/bezobudowowe):** *Chip-on-Board* (COB – klejenie chipa bezpośrednio na PCB i łączenie drutem + zalewa), *Flip-Chip* (odwrócony chip na kulkach lutowniczych), BGA/SiP (*System-in-Package*).

---

## 7. Połączenia elektryczne stałe i rozłączne, warunki ich realizacji

* **Połączenia stałe** (rozłączenie wymaga zniszczenia połączenia lub użycia specjalistycznych procesów):
  * *lutowane* (miękkie do ok. $450^\circ\text{C}$, twarde powyżej),
  * *spawane i zgrzewane* (np. ultradźwiękowe, laserowe, oporowe – pakiety akumulatorów, wyprowadzenia w obudowach IC),
  * *klejone* (kleje elektroprzewodzące, np. żywica epoksydowa z płatkami srebra),
  * *zaciskane (crimp)* – odkształcenie plastyczne tulejki na przewodzie (połączenie gazoszczelne),
  * *owijane (wire-wrap)* i wciskane (*press-fit*).
* **Połączenia rozłączne** (wielokrotne łączenie/rozłączanie bez uszkodzeń):
  * *złącza stykowe* (wtyk–gniazdo: szpilkowe, krawędziowe, koaksjalne, USB),
  * *zaciski śrubowe i sprężynowe* (np. szyny DIN, listwy WAGO),
  * *złącza wciskowe o zerowej sile (ZIF)* dla taśm FFC/FPC.

**Warunki poprawnej realizacji:**
* mała i stabilna w czasie rezystancja przejścia (odpowiednia siła docisku, pokrycia styków np. złotem lub cyną zapobiegające utlenianiu i korozji ciernej – *fretting*),
* odpowiednia obciążalność prądowa (ograniczenie nagrzewania) i wytrzymałość napięciowa (izolacja, odstępy powietrzne i powierzchniowe),
* wytrzymałość mechaniczna (odporność na wibracje, siły wyrywające, odpowiednia liczba cykli łączenia dla rozłącznych),
* dopasowanie impedancyjne i ekranowanie (dla sygnałów szybkich i w.cz.),
* w przypadku lutowania: właściwa zwilżalność powierzchni (czyste tlenki, aktywny topnik) i brak naprężeń termicznych.

---

## 8. Podstawowe mechanizmy wykorzystywane do chłodzenia urządzeń elektronicznych

* **Przewodzenie (kondukcja):** odprowadzanie ciepła z chipa do obudowy i radiatora poprzez materiały termoprzewodzące (TIM – pasty, termopady, grafit), miedziane przelotki termiczne w PCB, podłoża metalowe (MCPCB/IMS), rurki cieplne (*heat pipes*).
* **Konwekcja:**
  * *swobodna (naturalna)* – unoszenie ogrzanego powietrza lub cieczy na skutek różnicy gęstości (radiatory użebrowane pionowo, otwory wentylacyjne w obudowie),
  * *wymuszona* – użycie wentylatorów, dmuchaw lub pomp (chłodzenie wodne/cieczą w układach dużej mocy).
* **Promieniowanie termiczne:** oddawanie energii w postaci fal podczerwonych (zwiększane przez anodowanie/czernienie powierzchni radiatorów o wysokiej emisyjności $\varepsilon$ – istotne w konwekcji swobodnej i w próżni/kosmosie).
* **Przemiana fazowa:** wykorzystanie utajonego ciepła parowania/skraplania (*heat pipes*, komory parowe *vapor chambers*, chłodzenie immersyjne dwufazowe).
* **Efekty termoelektryczne:** aktywne ogniwa Peltiera (umożliwiają chłodzenie poniżej temperatury otoczenia, ale same pobierają energię elektryczną i wydzielają ciepło po stronie gorącej).

---

## 9. Krzywa intensywności uszkodzeń sprzętu elektronicznego. Stosowane miary niezawodności

**Krzywa intensywności uszkodzeń (krzywa wannowa)** przedstawia zależność $\lambda(t)$ od czasu eksploatacji i składa się z trzech charakterystycznych okresów:
1. **Okres uszkodzeń wczesnych (niemowlęcych):** malejąca wartość $\lambda(t)$; wynikają z wad materiałowych, błędów montażowych lub projektowych (eliminowane fabrycznie poprzez wygrzewanie – *burn-in*).
2. **Okres eksploatacji normalnej (użytkowej):** w przybliżeniu stała, niska wartość $\lambda(t)\approx\lambda=\text{const}$; uszkodzenia mają charakter losowy (modelowane rozkładem wykładniczym).
3. **Okres starzenia i zużycia:** gwałtowny wzrost $\lambda(t)$ wywołany degradacją fizyczną (elektromigracja, starzenie kondensatorów elektrolitycznych, zmęczenie termiczne spoin lutowniczych).

**Podstawowe miary niezawodności:**
* **Funkcja niezawodności $R(t)$:** prawdopodobieństwo bezawaryjnej pracy w przedziale $[0,t]$. Dla $\lambda=\text{const}$: $R(t)=e^{-\lambda t}$.
* **Funkcja zawodności (dystrybuanta) $F(t)$:** prawdopodobieństwo uszkodzenia do chwili $t$: $F(t)=1-R(t)$.
* **Intensywność uszkodzeń $\lambda(t)$:**
$$\lambda(t)=\frac{f(t)}{R(t)}=-\frac{1}{R(t)}\frac{dR(t)}{dt}$$
  często podawana w jednostce $\text{FIT}$ ($1\text{ FIT}=1$ uszkodzenie na $10^9$ godzin pracy).
* **MTTF (Mean Time To Failure):** średni czas do pierwszego uszkodzenia (elementy nienaprawialne); dla $\lambda=\text{const}$ wynosi $\text{MTTF}=1/\lambda$.
* **MTTR (Mean Time To Repair):** średni czas naprawy/wymiany.
* **MTBF (Mean Time Between Failures):** średni czas między uszkodzeniami (systemy naprawialne): $\text{MTBF}=\text{MTTF}+\text{MTTR}$.
* **Gotowość (Availability) $A$:** $A=\frac{\text{MTTF}}{\text{MTTF}+\text{MTTR}}$.

---

## 10. Style projektowania układów scalonych: wady, zalety, zastosowania

* **Full-custom (pełna kastomizacja):** ręczne projektowanie każdego tranzystora i geometrii masek.
  * *Zalety:* maksymalna wydajność, minimalna powierzchnia krzemu i pobór mocy.
  * *Wady:* ekstremalnie długi czas projektowania i ogromny koszt NRE.
  * *Zastosowania:* bloki analogowe/RF, komórki pamięci (SRAM/DRAM), krytyczne bloki procesorów o gigantycznym wolumenie.
* **Standard-cell (komórki standardowe, semi-custom):** automatyczna synteza z RTL i *Place & Route* z użyciem gotowych bibliotek komórek (bramek, przerzutników) o ujednoliconej wysokości.
  * *Zalety:* świetny kompromis między kosztami/czasem projektowania a osiągami.
  * *Wady:* wysokie koszty masek (opłacalne dla dużej serii).
  * *Zastosowania:* nowoczesne układy ASIC i cyfrowe bloki SoC.
* **Gate Array / Structured ASIC:** predefiniowana matryca tranzystorów na waflu, projektant definiuje jedynie górne warstwy metalizacji.
  * *Zalety:* krótszy czas wytwarzania i niższy koszt masek niż full/standard-cell.
  * *Wady:* niewykorzystana powierzchnia krzemu, nieco niższa szybkość.
  * *Zastosowania:* średnie serie układów specjalizowanych.
* **FPGA (układy programowalne):** gotowe układy z programowalną matrycą bloków logicznych (LUT) i połączeń.
  * *Zalety:* zerowy koszt masek (brak NRE), błyskawiczny czas wejścia na rynek (TTM), możliwość rekonfiguracji w terenie.
  * *Wady:* wysoki koszt jednostkowy, większy pobór mocy, niższa częstotliwość pracy niż ASIC.
  * *Zastosowania:* prototypowanie, krótkie i średnie serie, telekomunikacja, obronność, akceleratory AI.

---

## 11. Porównanie statycznych i dynamicznych układów kombinacyjnych CMOS

| Cecha | Statyczne CMOS | Dynamiczne CMOS (np. logika Domino) |
|---|---|---|
| **Budowa** | Komplementarna sieć PMOS (PUN) i NMOS (PDN) | Sieć PDN (NMOS) + 2 tranzystory zegarowe (precharge/evaluate) |
| **Liczba tranzystorów** ($N$ wejść) | $2N$ | $N+2$ |
| **Sposób działania** | Wyjście zawsze połączone z $V_{DD}$ lub GND | Dwie fazy taktowane zegarem: wstępne ładowanie (*precharge*) i ewaluacja (*evaluate*) |
| **Szybkość i obciążenie** | Wolniejsze (większa pojemność wejściowa od PMOS) | Szybsze (mniejsza pojemność, brak walki prądowej przy przełączaniu) |
| **Pobór mocy** | Brak statycznego (pomijając upływy), wyższa pojemność | Niższa pojemność bramek, ale ciągłe ładowanie węzła zegarem (wyższa aktywność przełączania) |
| **Margines szumów / odporność** | Wysoka odporność na zakłócenia i szumy | Wrażliwość na szumy, podział ładunku (*charge sharing*) i sprzężenia pojemnościowe |
| **Min. częstotliwość** | Brak ograniczenia (działa dla $f=0$) | Ograniczona od dołu (ładunek ucieka przez prądy upływu) |

---

## 12. Porównanie statycznych i dynamicznych pamięci półprzewodnikowych RAM

| Cecha | SRAM (statyczna) | DRAM (dynamiczna) |
|---|---|---|
| **Komórka pamięci** | 6 tranzystorów (6T – dwa sprzężone inwertery + 2 tranzystory dostępu) | 1 tranzystor + 1 kondensator (1T1C) |
| **Przechowywanie bitu** | Stan przerzutnika (póki jest zasilanie) | Ładunek elektryczny na kondensatorze |
| **Odświeżanie** | Nie wymaga | Wymaga cyklicznego odświeżania (co ok. $64\text{ ms}$) |
| **Odczyt** | Nieniszczący | Niszczący (wymaga ponownego zapisu po odczycie) |
| **Szybkość** | Bardzo szybka (ns lub ułamki ns) | Wolniejsza (rzędu dziesiątek ns) |
| **Gęstość i koszt/bit** | Niska gęstość, bardzo droga | Bardzo wysoka gęstość, tania |
| **Pobór mocy** | Bardzo mały w spoczynku (tylko upływy), większy przy dużych pojemnościach | Wymaga ciągłej mocy na cykle odświeżania |
| **Zastosowania** | Pamięci cache CPU (L1/L2/L3), RAM w mikrokontrolerach | Główna pamięć operacyjna komputerów (DDR4/DDR5, LPDDR) |

---

## 13. Porównanie właściwości analogowych układów scalonych bipolarnych i CMOS

* **Transkonduktancja ($g_m$) przy tym samym prądzie polaryzacji:** znacznie wyższa dla BJT ($g_m=\frac{I_C}{V_T}$) niż dla CMOS ($g_m=\frac{2I_D}{V_{GS}-V_{th}}=\sqrt{2\mu C_{ox}\frac{W}{L}I_D}$), dzięki czemu wzmacniacze BJT łatwiej osiągają duże wzmocnienie przy małym prądzie.
* **Impedancja wejściowa:** ogromna w CMOS (izolowana bramka, $I_G\approx 0$), ograniczona w BJT przez prąd bazy ($r_\pi=\beta/g_m$).
* **Szumy:** BJT ma znacznie mniejszy szum migotania ($1/f$), CMOS dominuje pod względem szumu $1/f$ ze względu na pułapki na granicy $\text{Si–SiO}_2$. Przy dużych rezystancjach źródła CMOS wypada lepiej (brak szumu śrutowego prądu bazy).
* **Dopasowanie i offset:** pary bipolarne mają mniejsze napięcie niezrównoważenia (zwykle ułamki $\text{mV}$) niż pary CMOS (rzędu kilku $\text{mV}$).
* **Właściwości kluczujące:** tranzystory MOS są doskonałymi kluczami analogowymi (brak napięcia nasycenia przesunięcia *offset* $V_{CE(\text{sat})}$ jak w BJT).
* **Integracja i koszt:** technologia CMOS pozwala na tanią integrację gęstej logiki cyfrowej z blokami analogowymi (SoC, układy *mixed-signal*), BJT wymaga droższego procesu BiCMOS.

---

## 14. Przyczyny niezrównoważenia we wzmacniaczach operacyjnych i jak im przeciwdziałać

**Niezrównoważenie (offset)** obejmuje **napięciowe niezrównoważenie wejściowe** $V_{OS}$ (napięcie, jakie należy podać między wejścia, aby $V_{\text{out}}=0$) oraz **prądowe niezrównoważenie** wynikające z niezerowych i nierównych prądów polaryzacji wejściowych $I_{B+},I_{B-}$ ($I_{OS}=|I_{B+}-I_{B-}|$).

* **Przyczyny:**
  * rozrzut technologiczny parametrów pary wejściowej (różnice wymiarów $W/L$, grubości tlenku, koncentracji domieszek, napięć progowych $V_{th}$, rezystancji obciążenia),
  * gradienty temperatury na powierzchni struktury krzemowej,
  * naprężenia mechaniczne wprowadzane przez obudowę (*package stress*),
  * asymetria ścieżek i obciążenia w stopniu różnicowym.
* **Przeciwdziałanie:**
  * *na etapie projektu IC (layout):* stosowanie dużych tranzystorów w parze wejściowej (zmniejszenie wariancji Pelgroma $\sigma\propto 1/\sqrt{WL}$), układy **common-centroid** (np. krzyżowe rozłożenie), otaczanie strukturami pomocniczymi (*dummy structures*), symetryczne prowadzenie ścieżek i unikanie lokalnych źródeł ciepła przy parze wejściowej,
  * *trymowanie fabryczne:* laserowa korekta rezystorów cienkowarstwowych, bezpieczniki (*zener zapping*),
  * *techniki dynamiczne w układzie:* wzmacniacze z automatycznym zerowaniem (**auto-zero**) lub stabilizacją przerywaczową (**chopper stabilization**),
  * *na poziomie PCB (dla $I_B$):* wyrównanie rezystancji stałoprądowych widzianych przez oba wejścia wzmacniacza ($R_{\text{komp}}=R_1\parallel R_2$), stosowanie wzmacniaczy z wejściem FET/CMOS (pA–fA zamiast nA–$\mu$A),
  * *zewnętrzna kalibracja:* potencjometry kompensacyjne lub korekcja programowa w MCU.

---

## 15. Mechanizmy poboru mocy cyfrowych układów CMOS

Całkowita moc pobierana przez układ CMOS to suma trzech głównych składowych:

$$P_{\text{tot}}=P_{\text{sw}}+P_{\text{sc}}+P_{\text{leak}}$$

1. **Moc dynamiczna przełączania ($P_{\text{sw}}$):** związana z cyklicznym ładowaniem i rozładowywaniem pojemności obciążenia $C_L$ (bramek, ścieżek, drenów):
$$P_{\text{sw}}=\alpha C_L V_{DD}^2 f$$
   gdzie $\alpha$ to współczynnik aktywności przełączania ($0\le\alpha\le 1$), $V_{DD}$ – napięcie zasilania, $f$ – częstotliwość zegara.
2. **Moc zwarciowa ($P_{\text{sc}}$):** występuje chwilowo podczas każdego zbocza sygnału wejściowego, gdy oba tranzystory (PMOS i NMOS) znajdują się jednocześnie w stanie przewodzenia (dla $V_{tn}<V_{\text{in}}<V_{DD}-|V_{tp}|$), tworząc ścieżkę prądu bezpośredniego między $V_{DD}$ a GND. Zależy od czasu narastania/opadania sygnału wejściowego.
3. **Moc statyczna / upływu ($P_{\text{leak}}=I_{\text{leak}}V_{DD}$):** dominuje w nowoczesnych technologiach nanometrowych. Składają się na nią:
   * *prąd podprogowy* (płynący przy $V_{GS}<V_{th}$, rośnie wykładniczo ze spadkiem $V_{th}$ i wzrostem $T$),
   * *prąd tunelowania przez ultracienki tlenek bramkowy* (ograniczany przez dielektryki *high-k*),
   * *prądy upływu spolaryzowanych zaporowo złącz p-n*,
   * prąd GIDL (*Gate-Induced Drain Leakage*).

---

## 16. Fotoniczne układy scalone (PIC) – zalety, obszary zastosowań, platformy technologiczne

**PIC (Photonic Integrated Circuit)** to układ integrujący wiele elementów optycznych (falowody, modulatory, sprzęgacze, detektory, źródła) na jednym podłożu półprzewodnikowym lub dielektrycznym.

* **Zalety:** ogromna przepustowość (THz pasma nośnej optycznej), minimalne straty transmisji na dużych odległościach, całkowita odporność na EMI, drastyczna miniaturyzacja i stabilność mechaniczno-termiczna w porównaniu z optyką dyskretną, możliwość taniej produkcji masowej (wykorzystanie litografii CMOS).
* **Obszary zastosowań:** telekomunikacja i centra danych (transceivery 400G/800G/1.6T, DWDM), czujniki światłowodowe i żyroskopy optyczne, LiDAR dla pojazdów autonomicznych, diagnostyka medyczna i biosensory (lab-on-chip), obliczenia kwantowe oraz akceleratory fotoniczne dla AI.
* **Główne platformy technologiczne:**
  * **Silicon Photonics (SiPh, podłoże SOI):** kompatybilna z fabrykami CMOS, wysoki kontrast współczynnika załamania (małe promienie gięcia); brak wydajnych laserów (krzem ma przerwę skośną) – konieczna integracja hybrydowa/heterogeniczna z III–V.
  * **Fosfek indu (InP):** jedyna dojrzała platforma monolityczna umożliwiająca integrację aktywnych laserów, wzmacniaczy SOA, modulatorów i detektorów. Droższa i mniejsze wafle niż Si.
  * **Azotek krzemu ($\text{Si}_3\text{N}_4$ / SiN):** ekstremalnie niskie straty propagacji ($\sim\text{dB/m}$), szerokie okno przezroczystości (od widzialnego do IR), idealna do układów pasywnych, linii opóźniających i optyki nieliniowej (mikrogrzebienie).
  * **Niobian litu na izolatorze (LNOI, $\text{LiNbO}_3$):** wyjątkowo silny liniowy efekt elektrooptyczny (Pockelsa) – ultraszybkie modulatory niskonapięciowe ($>100\text{ GHz}$).

---

## 17. Problem wyładowań elektrostatycznych ESD w projektowaniu układów scalonych

**ESD (Electrostatic Discharge)** to gwałtowny przepływ ładunku elektrostatycznego o wysokim napięciu (od kilkuset woltów do kilkudziesięciu kV) i dużym prądzie szczytowym (rzędu amperów) trwający od nanosekund do setek nanosekund.

* **Główne modele testowe ESD:**
  * **HBM (Human Body Model):** wyładowanie z naładowanego człowieka ($100\text{ pF}$ przez $1{,}5\text{ k}\Omega$),
  * **CDM (Charged Device Model):** szybkie rozładowanie samego naładowanego układu scalonego przy kontakcie z masą (najsurowszy dla nowoczesnych CMOS),
  * **MM (Machine Model):** model wyładowania z metalowego sprzętu.
* **Zagrożenia:** nieodwracalne przebicie cienkiego tlenku bramkowego MOSFET, stopienie metalizacji, uszkodzenie termiczne (wtórne przebicie) złącz p-n, defekty utajone (skracające czas życia układu).
* **Metody ochrony w projekcie IC:**
  * umieszczanie struktur ochronnych przy każdym padzie I/O (diody zaciskowe kierujące prąd do szyn $V_{DD}$/GND),
  * tranzystory typu **ggNMOS** (*grounded-gate NMOS*) działające poprzez pasożytniczy tranzystor bipolarny *snapback*,
  * aktywne układy zaciskające zasilanie (**power clamps**, np. wyzwalane układem RC),
  * rezystory szeregowe ograniczające prąd w delikatnych wejściach analogowych,
  * pierścienie ochronne (*guard rings*) i szerokie szyny zasilania minimalizujące rezystancję ścieżek rozładowczych.

---

## 18. Problem integracji układów cyfrowych i analogowych w jednym systemie SoC

Integracja bloków *mixed-signal* (szybka logika cyfrowa + precyzyjne bloki analogowe/RF) na jednym kawałku krzemu stwarza poważne zagrożenia dla integralności sygnałów analogowych:

* **Główne problemy:**
  * *sprzężenie przez podłoże (substrate coupling):* prądy przełączające logiki cyfrowej wstrzykują szum do wspólnego podłoża krzemowego, zakłócając czułe wzmacniacze, przetworniki ADC i VCO,
  * *szum na liniach zasilania i masy (ground bounce, $L\frac{di}{dt}$):* gwałtowne skoki prądu logiki indukują wahania napięć na pasożytniczych indukcyjnościach wyprowadzeń obudowy,
  * *sprzężenia elektromagnetyczne i pojemnościowe* między gęstymi ścieżkami metalizacji,
  * *sprzężenia termiczne* (grzejące się rdzenie cyfrowe wprowadzają dryft i offset w analogu),
  * *trudności technologiczne i testowe* (różne optymalne napięcia zasilania, złożony test DFT/BIST dla części mieszanej).
* **Metody zapobiegania:**
  * rozdzielenie domen zasilania i masy (oddzielne piny AVDD/AVSS oraz DVDD/DVSS),
  * fizyczna separacja odległościowa bloków (*floorplanning*) i otaczanie wrażliwych układów podwójnymi pierścieniami ochronnymi (**guard rings**) oraz izolacją typu *deep n-well* lub podłożem SOI,
  * stosowanie w pełni różnicowych topologii analogowych (wysoki CMRR i PSRR),
  * kondensatory odsprzęgające bezpośrednio na chipie (*on-chip decoupling*),
  * odpowiednie ekranowanie ścieżek sygnałowych (np. ścieżki masy obok zegarów).

---

## 19. Sprzężenie zwrotne i jego rola w układach elektronicznych

**Sprzężenie zwrotne** polega na doprowadzeniu części sygnału wyjściowego układu (napięcia lub prądu) z powrotem na jego wejście (szeregowo lub równolegle) przez tor sprzężenia $\beta$. Wzmocnienie układu zamkniętego opisuje wzór:

$$A_f=\frac{A}{1+A\beta}$$

* **Ujemne sprzężenie zwrotne** ($1+A\beta>1$ w paśmie użytecznym) – fundament układów analogowych:
  * *zalety:* stabilizacja wzmocnienia (uniezależnienie od zmian temperatury, zasilania, rozrzutu parametrów tranzystorów: dla $A\beta\gg 1$ zachodzi $A_f\approx 1/\beta$), poszerzenie pasma przenoszenia (iloczyn wzmocnienia i pasma stały: $GBW=\text{const}$), redukcja zniekształceń nieliniowych oraz szumów wprowadzanych w stopniu wyjściowym,
  * *kształtowanie impedancji we/wy* przez wybór jednej z 4 topologii (napięciowo-szeregowa zwiększa $Z_{\text{in}}$ i zmniejsza $Z_{\text{out}}$; napięciowo-równoległa zmniejsza obie; prądowo-szeregowa zwiększa obie; prądowo-równoległa zmniejsza $Z_{\text{in}}$ i zwiększa $Z_{\text{out}}$),
  * *ryzyko:* możliwość utraty stabilności i wzbudzenia przy przesunięciu fazy $\pm 180^\circ$ dla $|A\beta|\ge 1$ (wymaga zachowania marginesu fazy np. $\ge 45\text{–}60^\circ$ i kompensacji częstotliwościowej).
* **Dodatnie sprzężenie zwrotne** (sygnał wraca w fazie): wykorzystywane celowo w **generatorach drgań** (spełnienie warunku Barkhausena) oraz w układach z histerezą, np. **przerzutnikach Schmitta** i zatrzaskach.

---

## 20. Budowa i zasada działania wybranego bloku analogowego: wzmacniacz różnicowy

**Budowa:** podstawowa para różnicowa (np. MOS: tranzystory $M_1,M_2$ o identycznych parametrach) ma zwarte źródła podłączone do stałoprądowego źródła prądowego *ogonowego* $I_{SS}$ (realizowanego np. lustrem prądowym). Dreny podłączone są do symetrycznych obciążeń (rezystorów $R_D$ lub aktywnego lustra prądowego), a napięcia wejściowe $v_{\text{in}+},v_{\text{in}-}$ podawane są na bramki.

**Zasada działania:**
* Suma prądów obu gałęzi jest stała i wymuszona przez źródło ogonowe: $I_{D1}+I_{D2}=I_{SS}$.
* **Pobudzenie różnicowe** ($v_{id}=v_{\text{in}+}-v_{\text{in}-}$): dla małych sygnałów prąd w jednej gałęzi rośnie o $\Delta i=g_m v_{id}/2$, a w drugiej maleje o $\Delta i$. Węzeł wspólnych źródeł pozostaje na stałym potencjale (*wirtualna masa*). Różnicowe wzmocnienie napięciowe wynosi:
$$A_d=\frac{v_{\text{out}1}-v_{\text{out}2}}{v_{id}}=g_m(R_D\parallel r_o)$$
* **Pobudzenie wspólne** ($v_{ic}=(v_{\text{in}+}+v_{\text{in}-})/2$): oba tranzystory chcą zmienić prąd w tę samą stronę, czemu przeciwdziała duża rezystancja wyjściowa $R_{SS}$ źródła prądowego. W idealnym przypadku prądy się nie zmieniają i $A_{cm}\approx 0$ (dla wyjścia różnicowego), a dla wyjścia niesymetrycznego:
$$A_{cm}\approx\frac{-R_D}{2R_{SS}}$$
* **Kluczowy parametr – CMRR** (*Common-Mode Rejection Ratio*): zdolność tłumienia zakłóceń wspólnych (np. przydźwięku $50\text{ Hz}$):
$$\text{CMRR}=20\log_{10}\left|\frac{A_d}{A_{cm}}\right|$$

---

## 21. Stopnie wzmacniające jedno-tranzystorowe (WE, WD, WK, WZ) – właściwości, zastosowania, podobieństwa, różnice

*(Zestawienie obejmuje cztery konfiguracje z treści pytania; odpowiednio WE odpowiada WŹ, WK odpowiada WD; trzecią komplementarną rodziną jest WB/WB.)*

| Parametr / cecha | WE (wspólny emiter, BJT) | WZ (wspólne źródło, MOS) | WK (wspólny kolektor / wtórnik emiterowy) | WD (wspólny dren / wtórnik źródłowy) |
|---|---|---|---|---|
| **Wzmocnienie napięciowe $A_v$** | Duże ($\approx -g_m R_C$) | Duże ($\approx -g_m R_D$) | $\approx 1$ (nieznacznie $<1$) | $\approx 1$ (nieznacznie $<1$) |
| **Wzmocnienie prądowe $A_i$** | Duże ($\approx\beta$) | Bardzo duże ($\to\infty$ dla DC) | Duże ($\approx\beta+1$) | Bardzo duże ($\to\infty$) |
| **Odwrócenie fazy** | Tak ($180^\circ$) | Tak ($180^\circ$) | Nie ($0^\circ$) | Nie ($0^\circ$) |
| **Rezystancja wejściowa $R_{\text{in}}$** | Średnia ($r_\pi$) | Bardzo duża ($\to\infty$) | Duża ($\approx\beta R_E$) | Bardzo duża ($\to\infty$) |
| **Rezystancja wyjściowa $R_{\text{out}}$** | Średnia/duża ($R_C\parallel r_o$) | Średnia/duża ($R_D\parallel r_o$) | Mała ($\approx 1/g_m$) | Mała ($\approx 1/g_m$) |
| **Główne zastosowania** | Podstawowy stopień wzmacniający napięcie | Podstawowy stopień wzmacniający napięcie (w CMOS) | Bufor prądowy, stopień wyjściowy, dopasowanie impedancji | Bufor napięciowy, przesuwnik poziomu, stopień wyjściowy |

* **Podobieństwa:** pary (WE i WZ) pełnią rolę inwertujących wzmacniaczy napięciowych (z ograniczeniem pasma przez efekt Millera pojemności $C_{bc}/C_{gd}$); pary (WK i WD) to wtórniki napięciowe (brak efektu Millera, szerokie pasmo, obniżenie $R_{\text{out}}$).
* **Różnice:** układy MOS (WZ, WD) oferują niemal nieskończoną $R_{\text{in}}$ kosztem mniejszej transkonduktancji $g_m$ (niższego wzmocnienia przy tym samym prądzie) niż układy BJT (WE, WK). *(Dla pełności: układy o wspólnej bazie WB / wspólnej bramce WB mają małą $R_{\text{in}}$, dużą $R_{\text{out}}$, brak efektu Millera i $A_i\approx 1$, dzięki czemu stosuje się je w stopniach w.cz. i kaskodach).*

---

## 22. Budowa i zasada działania podstawowych układów przerzutników

Przerzutnik to podstawowy element pamiętający 1 bit informacji (układ bistabilny):

* **Przerzutnik RS (asynchroniczny):** budowany z dwóch krzyżowo sprzężonych bramek NOR (wejścia aktywne stanem wysokim) lub NAND (aktywne stanem niskim). Wejście $S$ (*Set*) ustawia $Q=1$, $R$ (*Reset*) zeruje $Q=0$. Dla $S=R=0$ (wersja NOR) pamięta poprzedni stan; stan $S=R=1$ jest **zabroniony** (wymusza $Q=\bar{Q}=0$ i powoduje nieokreślony stan po jednoczesnym zwolnieniu).
* **Przerzutnik D (Data/Delay):** eliminuje stan zabroniony (np. $S=D, R=\bar{D}$). Wersja wyzwalana zboczem zegara (*edge-triggered*, np. architektura **Master–Slave** z dwóch zatrzasków D taktowanych przeciwnymi poziomami CLK) przepisuje wartość wejścia $D$ na wyjście $Q$ wyłącznie w chwili narastającego (lub opadającego) zbocza zegara. Stosowany w rejestrach i potokach obliczeniowych.
* **Przerzutnik JK:** rozwinięcie RS wyzwalane zegarem, które likwiduje stan zabroniony. Dla $J=0,K=0$ pamięta stan; $J=1,K=0$ ustawia $1$; $J=0,K=1$ zeruje $0$; dla $J=1,K=1$ zmienia stan na przeciwny (**toggle**: $Q_{n+1}=\bar{Q}_n$).
* **Przerzutnik T (Toggle):** powstaje np. z przerzutnika JK po zwarciu wejść $J=K=T$ (lub D z pętlą $D=Q\oplus T$). Dla $T=1$ każde zbocze zegara przełącza wyjście – stanowi podstawę **liczników binarnych i dzielników częstotliwości przez 2**.

---

## 23. Zasada działania pętli fazowej (PLL) oraz jej właściwości

**Pętla fazowa PLL (Phase-Locked Loop)** to zamknięty układ regulacji automatycznej synchronizujący fazę i częstotliwość sygnału wyjściowego z sygnałem odniesienia.

* **Bloki składowe:**
  1. **Detektor fazy (PD / PFD):** porównuje fazę (i częstotliwość w PFD) sygnału wejściowego $f_{\text{ref}}$ oraz sygnału sprzężenia zwrotnego $f_{\text{fb}}$, generując sygnał błędu proporcjonalny do różnicy faz $\Delta\varphi$.
  2. **Filtr dolnoprzepustowy pętli (LPF, czasem z pompą ładunkową CP):** usuwa składowe w.cz. i szumy z wyjścia detektora, wygładzając napięcie sterujące $V_{\text{ctrl}}$ oraz kształtując dynamikę i stabilność pętli.
  3. **Oscylator sterowany napięciem (VCO):** generuje sygnał wyjściowy, którego częstotliwość zależy od $V_{\text{ctrl}}$.
  4. **Opcjonalny dzielnik częstotliwości ($/N$)** w torze sprzężenia zwrotnego (synteza częstotliwości: w stanie synchronizacji $f_{\text{out}}=N\cdot f_{\text{ref}}$).
* **Zasada działania i stany pracy:** w stanie synchronizacji (*locked*) pętla wymusza zerową różnicę częstotliwości i stałą (lub zerową w PFD) różnicę faz między sygnałem wejściowym a sygnałem sprzężenia. Gdy częstotliwość wejściowa ulegnie zmianie, zmienia się napięcie błędu z PD, korygując częstotliwość VCO w kierunku zaniku błędu.
* **Główne właściwości/parametry:** zakres trzymania (*hold/lock range* – maksymalna odstrojenie, przy którym PLL utrzyma synchronizację), zakres chwytania (*capture/pull-in range* – węższy zakres, z którego niezsynchronizowana pętla potrafi się zablokować), czas ustalania, tłumienie *jittera* / szumu fazowego (pętla przepuszcza szum fazowy z referencji w paśmie pętli, a tłumi szum VCO).
* **Zastosowania:** syntezatory częstotliwości (RF, zegary w CPU/MCU), demodulacja FM, odzyskiwanie zegara z danych (CDR).

---

## 24. Budowa i zasada działania generatorów opartych na niestabilności, w tym generatorów kwarcowych

**Generatory sinusoidalne** działają na zasadzie niestabilności pętli dodatniego sprzężenia zwrotnego. Do podtrzymania drgań o stałej amplitudzie wymagane jest spełnienie **warunku Barkhausena** (dla częstotliwości oscylacji $f_0$):

$$|A(j\omega_0)\beta(j\omega_0)|=1\quad\text{oraz}\quad\arg[A(j\omega_0)\beta(j\omega_0)]=2\pi n,\;n\in\mathbb{Z}$$

*(Dla pewnego startu oscylacji z szumów na początku musi zachodzić $|A\beta|>1$, a następnie amplituda stabilizowana jest nieliniowością wzmacniacza lub układem AGC).*

* **Generatory RC (małe i średnie częstotliwości):** np. *mostek Wiena* (nieodwracający wzmacniacz + dzielnik szeregowo-równoległy RC, $f_0=\frac{1}{2\pi RC}$, wymóg wzmocnienia $A=3$) lub *z przesuwnikiem fazy* (3 ogniwa RC dające $180^\circ$ + wzmacniacz odwracający).
* **Generatory LC (wielkie częstotliwości):** wykorzystują rezonans równoległy obwodu LC (np. *Colpittsa* – dzielnik pojemnościowy, *Hartleya* – dzielnik indukcyjny).
* **Generatory kwarcowe:** zamiast klasycznego obwodu LC stosują **rezonator piezoelektryczny z kryształu kwarcu** ($\text{SiO}_2$). Elektryczny model zastępczy to szeregowa gałąź mechaniczna ($L_m,C_m,R_m$) połączona równolegle z pojemnością elektrod $C_0$. Charakteryzuje się gigantyczną dobrocią ($Q\sim 10^4\text{–}10^6$), co daje nadzwyczajną stabilność częstotliwości (rzędu ppm). Między częstotliwością rezonansu szeregowego $f_s$ a równoległego $f_p$ ($f_p>f_s$, bardzo blisko siebie) kryształ zachowuje się jak indukcyjność. Najczęstszą topologią cyfrową jest **generator Pierce'a** (inwerter CMOS + rezystor polaryzujący + kwarc + dwa kondensatory obciążające $C_{L1},C_{L2}$).

*(Osobną grupę stanowią **generatory relaksacyjne**, np. multiwibratory astabilne na przerzutniku Schmitta lub NE555, generujące przebiegi prostokątne/trójkątne poprzez cykliczne ładowanie i rozładowywanie kondensatora między progami przełączania).*

---

## 25. Metody otrzymywania światła białego w źródłach LED

Półprzewodnikowe struktury LED emitują światło wąskopasmowe (monochromatyczne), dlatego uzyskanie wrażenia światła białego wymaga mieszania barw:

1. **Dioda niebieska + luminofor konwertujący (pc-LED, najpopularniejsza metoda):** chip z heterozłącza InGaN emituje światło niebieskie ($\sim 450\text{ nm}$). Część tego światła pobudza warstwę żółtego luminoforu (zwykle $\text{YAG:Ce}$), który emituje szerokie pasmo żółto-zielono-czerwone. Połączenie transmisji niebieskiej i emisji z luminoforu daje światło białe. *Zalety:* wysoka sprawność energetyczna, prostota sterowania, niski koszt. *Wady:* trudniejsza dynamika zmiany temperatury barwowej, gorsze oddawanie barwy czerwonej (dla wysokiego CRI dodaje się czerwony luminofor).
2. **Dioda UV/bliski UV + mieszanina luminoforów RGB:** dioda wzbudza trzy luminofory (czerwony, zielony, niebieski). Zapewnia bardzo wysoki współczynnik oddawania barw (CRI $>95$), ale niższą sprawność (straty Stokesa podczas konwersji z UV).
3. **Metoda wielostrukturowa (RGB LED):** połączenie trzech (lub czterech: RGBW) niezależnych struktur LED w jednej obudowie i optyczne mieszanie ich światła. *Zalety:* dynamiczne sterowanie barwą i temperaturą barwową, wysoka teoretyczna sprawność (brak strat luminofora). *Wady:* wyższy koszt, złożona elektronika sterująca (różne napięcia przewodzenia i różne tempo degradacji/dryftu termicznego poszczególnych kolorów).

---

## 26. Twierdzenia o źródłach zastępczych (Thévenina i Nortona)

Dotyczą każdego liniowego, stacjonarnego obwodu aktywnego (dwójnika) widzianego z pary zacisków A–B:

* **Twierdzenie Thévenina:** dowolny liniowy obwód dwuzaciskowy można zastąpić szeregowym połączeniem idealnego źródła napięciowego $E_{\text{th}}$ oraz impedancji (rezystancji) zastępczej $Z_{\text{th}}$:
  * $E_{\text{th}}=U_{\text{AB(0)}}$ – napięcie stanu jałowego (przy rozwartych zaciskach A–B),
  * $Z_{\text{th}}$ – impedancja widziana od zacisków A–B po wygaszeniu wszystkich źródeł niezależnych (źródła napięcia zwieramy, źródła prądu rozwieramy; w obecności źródeł sterowanych wyznacza się $Z_{\text{th}}=U_{\text{AB(0)}}/I_{\text{zw}}$ lub stosuje źródło testowe).
* **Twierdzenie Nortona:** dualny odpowiednik – obwód zastępuje się równoległym połączeniem idealnego źródła prądowego $I_N$ oraz impedancji $Z_N$ (admitancji $Y_N=1/Z_N$):
  * $I_N=I_{\text{zw}}$ – prąd zwarcia zacisków A–B,
  * $Z_N=Z_{\text{th}}$.

**Zależności równoważności:**
$$E_{\text{th}}=I_N Z_{\text{th}},\qquad I_N=\frac{E_{\text{th}}}{Z_{\text{th}}},\qquad Z_N=Z_{\text{th}}$$

Twierdzenia znacznie upraszczają analizę wpływu zmiennego obciążenia $Z_L$ na wybrany fragment rozbudowanego obwodu.

---

## 27. Porównanie laserów półprzewodnikowych i laserów innych ciał stałych

| Cecha | Lasery półprzewodnikowe (diody laserowe LD) | Lasery na innych ciałach stałych (np. Nd:YAG, Ti:Szafir) |
|---|---|---|
| **Ośrodek czynny** | Złącze p-n / studnie kwantowe (GaAs, InGaAs, GaN, InP) | Kryształy lub szkła domieszkowane jonami ziem rzadkich/metali przejściowych ($\text{Nd}^{3+},\text{Yb}^{3+},\text{Ti}^{3+}$) |
| **Metoda pompowania** | Bezpośrednio prądem elektrycznym | Optycznie (lampą błyskową lub diodami laserowymi – DPSSL) |
| **Sprawność energetyczna** | Bardzo wysoka ($30\text{–}70\%$) | Niska przy lampach ($<3\%$), wyższa w DPSSL ($15\text{–}30\%$) |
| **Rozmiary** | Mikroskopijne (ułamki mm, integracja w PIC) | Większe (cm–m) |
| **Jakość wiązki** | Często eliptyczna, silnie rozbieżna, astygmatyczna (wymaga kolimacji) | Bardzo wysoka (bliska dyfrakcyjnej, $M^2\approx 1$, mała rozbieżność) |
| **Szerokość linii / impulsy** | Szersza linia (MHz–GHz), łatwa szybka modulacja prądowa (Gbps) | Wąska linia (kHz), gigantyczne moce szczytowe w impulsach (Q-switching, mode-locking – fs) |
| **Zastosowania** | Telekomunikacja optyczna, skanery, pompowanie innych laserów | Obróbka materiałów (cięcie, spawanie), medycyna, spektroskopia, badania naukowe |

---

## 28. Detektory optyczne: klasyfikacja, konstrukcje, parametry

Detektory przetwarzają energię promieniowania optycznego na sygnał elektryczny.

* **Klasyfikacja i konstrukcje:**
  * **Detektory fotonowe (kwantowe):** pochłanianie fotonu generuje parę elektron–dziura lub fotoelektron (szybkie, selektywne widmowo):
    * *fotorezystory* (zmiana rezystancji, np. CdS, PbS),
    * *fotodiody PN i PIN* (złącze z szeroką warstwą samoistną *i* obniża pojemność i zwiększa szerokość obszaru absorpcji – bardzo szybkie),
    * *fotodiody lawinowe (APD)* – wysokie napięcie wsteczne wywołuje powielanie lawinowe nośników (wewnętrzne wzmocnienie prądowe),
    * *fototranzystory*, fotopowielacze (PMT), detektory SPAD/SiPM (praca w trybie Geigera – pojedyncze fotony).
  * **Detektory termiczne:** pochłanianie promieniowania ogrzewa materiał, zmieniając jego właściwość elektryczną (wolne, ale płaska odpowiedź w bardzo szerokim paśmie IR/THz): *bolometry* (zmiana rezystancji), *termopary/stosy termoelektryczne*, *detektory piroelektryczne* (zmiana polaryzacji spontanicznej).
* **Główne parametry:**
  * **Czułość widmowa (responsivity) $R\text{ [A/W]}$:** $R=\frac{I_{\text{ph}}}{P_{\text{opt}}}=\eta\frac{q\lambda}{hc}$,
  * **Zewnętrzna sprawność kwantowa $\eta$:** stosunek liczby zebranych nośników do liczby padających fotonów,
  * **Prąd ciemny $I_d$:** prąd płynący bez oświetlenia (główne źródło szumu śrutowego),
  * **Moc równoważna szumom (NEP):** minimalna moc optyczna dająca stosunek $\text{SNR}=1$ w paśmie $1\text{ Hz}$,
  * **Wykrywalność znormalizowana $D^*$:** $D^*=\frac{\sqrt{A\Delta f}}{\text{NEP}}$,
  * **Czas narastania / pasmo przenoszenia** (ograniczone czasem przelotu nośników i stałą $RC$).

---

## 29. Ogniwa fotowoltaiczne: materiały, konstrukcje i parametry

Ogniwo przekształca energię promieniowania słonecznego w energię elektryczną na bazie **zjawiska fotowoltaicznego** (separacja generowanych optycznie par elektron–dziura przez pole elektryczne złącza p-n).

* **Materiały:**
  * *krzem krystaliczny (c-Si):* monokrystaliczny (wyższa sprawność $\sim 22\text{–}26\%$, droższy) i polikrystaliczny (niższy koszt),
  * *cienkowarstwowe:* krzem amorficzny (a-Si), tellurek kadmu (CdTe), CIGS,
  * *półprzewodniki III–V (np. GaAs, wielozłączowe tandemowe):* najwyższe sprawności ($>35\text{–}47\%$ pod koncentracją), zastosowania kosmiczne,
  * *nowej generacji:* perowskity (często w tandemach z krzemem), ogniwa organiczne (OPV), barwnikowe (DSSC).
* **Konstrukcja:** podłoże domieszkowane (np. typ p), płytka warstwa emitera (typ n), warstwa antyrefleksyjna (np. $\text{Si}_3\text{N}_4$) ograniczająca odbicia, przednie kontakty palczaste (*fingers* i *busbars* minimalizujące zacienianie) oraz tylny kontakt (w nowoczesnych konstrukcjach np. **PERC** – pasywacja tylnej powierzchni, **TOPCon**, **HJT** – heterozłącze z a-Si, **IBC** – wszystkie kontakty z tyłu).
* **Główne parametry** (określane w warunkach STC: $1000\text{ W/m}^2$, $25^\circ\text{C}$, AM1.5):
  * napięcie obwodu otwartego $V_{OC}$,
  * prąd zwarcia $I_{SC}$ (lub gęstość $J_{SC}$),
  * punkt mocy maksymalnej $(V_{MPP},I_{MPP})$ oraz $P_{MPP}=V_{MPP}I_{MPP}$,
  * **współczynnik wypełnienia (Fill Factor):** $FF=\frac{V_{MPP}I_{MPP}}{V_{OC}I_{SC}}$,
  * **sprawność konwersji:** $\eta=\frac{P_{MPP}}{P_{\text{pad}}}=\frac{V_{OC}I_{SC}\cdot FF}{G\cdot A}$.

---

## 30. Interpretacja fizyczna określenia funkcja falowa

**Funkcja falowa** $\psi(\mathbf{r},t)$ to zespolone rozwiązanie równania Schrödingera zawierające kompletną informację kwantową o stanie układu (cząstki). Sama funkcja falowa nie jest bezpośrednio mierzalną wielkością fizyczną – jej sens określa **statystyczna interpretacja Borna**:

* Kwadrat modułu funkcji falowej $|\psi(\mathbf{r},t)|^2=\psi^*(\mathbf{r},t)\psi(\mathbf{r},t)$ oznacza **gęstość prawdopodobieństwa** znalezienia cząstki w punkcie $\mathbf{r}$ w chwili $t$. Prawdopodobieństwo znalezienia jej w nieskończenie małej objętości $dV$ wynosi $dP=|\psi(\mathbf{r},t)|^2dV$.
* **Warunek normalizacji:** całkowite prawdopodobieństwo znalezienia cząstki gdziekolwiek w przestrzeni musi wynosić $1$:
$$\int_{-\infty}^{\infty}|\psi(\mathbf{r},t)|^2\,dV=1$$
* **Warunki regularności:** aby $\psi$ miała sens fizyczny, musi być ciągła, jednoznaczna, ograniczona (skończona) oraz (dla skończonego potencjału) posiadać ciągłą pierwszą pochodną.

---

## 31. Dualizm falowo-korpuskularny. Przykładowe zjawisko

**Dualizm falowo-korpuskularny** to fundamentalna własność materii i promieniowania polegająca na tym, że w zależności od warunków eksperymentu wykazują one cechy zarówno falowe (interferencja, dyfrakcja), jak i korpuskularne (zderzenia, zlokalizowany przekaz energii i pędu).

* Dla światła (fotonów): $E=h\nu=\frac{hc}{\lambda}$, $p=\frac{h}{\lambda}$.
* Hipoteza de Broglie'a dla cząstek materialnych o pędzie $p$: $\lambda=\frac{h}{p}=\frac{h}{mv}$.

**Przykładowe zjawiska:**
* **Zjawisko fotoelektryczne zewnętrzne** (dowód korpuskularnej natury światła): energia kinetyczna wybitych elektronów zależy wyłącznie od częstotliwości światła $\nu$, a nie od jego natężenia (istnieje częstotliwość graniczna $\nu_0=W/h$). Natężenie decyduje tylko o liczbie wybitych elektronów: $h\nu=W+E_{k,\max}$.
* **Doświadczenie Davissona–Germera** (dowód falowej natury elektronów): wiązka elektronów padająca na monokryształ niklu tworzy wyraźne maksima dyfrakcyjne zgodnie z warunkiem Bragga dla długości fali de Broglie'a odpowiadającej pędowi elektronów.

---

## 32. Zależność przewodności półprzewodnika domieszkowanego od temperatury

Przewodność elektryczna półprzewodnika (np. typu n) opisana jest wzorem:

$$\sigma=q(n\mu_n+p\mu_p)$$

Zależy zarówno od koncentracji nośników ($n,p$), jak i ich ruchliwości ($\mu_n,\mu_p$). W funkcji temperatury (typowo rysowane jako $\ln\sigma$ od $1/T$) wyróżnia się **trzy obszary**:

1. **Zakres niskich temperatur (zamrażania / jonizacji domieszek):** energia termiczna $kT$ jest porównywalna z energią jonizacji domieszek $E_d$. Wzrost $T$ powoduje stopniową jonizację atomów domieszkowych – koncentracja $n$ i przewodność $\sigma$ **szybko rosną**.
2. **Zakres średnich temperatur (wyczerpania / nasycenia domieszek):** praktycznie wszystkie domieszki są zjonizowane, a generacja samoistna jest jeszcze znikoma, więc $n\approx N_D=\text{const}$ (obszar normalnej pracy przyrządów). Wzrost $T$ nasila rozpraszanie nośników na drganiach sieci (fononach), przez co ruchliwość maleje ($\mu\propto T^{-3/2}$), a przewodność $\sigma$ **łagodnie spada**.
3. **Zakres wysokich temperatur (przewodnictwa samoistnego):** gwałtownie rośnie koncentracja samoistna $n_i(T)\propto T^{3/2}\exp\left(-\frac{E_g}{2kT}\right)$. Gdy $n_i\gg N_D$, półprzewodnik traci właściwości domieszkowe, a przewodność $\sigma$ **wykładniczo rośnie** (co grozi zniszczeniem termicznym przyrządu).

---

## 33. Model pasmowy kontaktu dwóch ciał stałych przy zerowym napięciu zewnętrznym oraz napięcie kontaktowe

W stanie równowagi termodynamicznej (przy $V=0$, bez przepływu prądu) **poziom Fermiego ($E_F$) musi być stały w całym układzie** (wyrównuje się dzięki początkowemu przepływowi nośników między materiałami o różnych pracach wyjścia $\Phi$).

* **Kontakt metal–metal:** dwa metale o pracach wyjścia $\Phi_1,\Phi_2$ (np. $\Phi_1<\Phi_2$). Elektrony przepływają z metalu 1 do 2, aż $E_{F1}=E_{F2}$. Na granicy tworzy się cienka warstwa dipolowa ładunku powierzchniowego, a poziomy próżni ulegają przesunięciu o różnicę prac wyjścia.
* **Kontakt metal–półprzewodnik:** po wyrównaniu $E_F$ w półprzewodniku tworzy się warstwa ładunku przestrzennego powodująca zakrzywienie pasm $E_C,E_V$. Dla półprzewodnika typu n:
  * jeśli $\Phi_M>\Phi_S$ – powstaje **bariera Schottky'ego** (kontakt prostujący, warstwa zubożona) o wysokości $\Phi_B=\Phi_M-\chi_S$,
  * jeśli $\Phi_M<\Phi_S$ – powstaje **kontakt omowy** (warstwa wzbogacona, brak bariery dla elektronów).
  *(W praktyce istotny wpływ mają także stany powierzchniowe / pinning poziomu Fermiego).*
* **Kontakt półprzewodnik–półprzewodnik (złącze p-n):** wyrównanie $E_F$ wywołuje dyfuzję nośników większościowych i powstanie zubożonej warstwy ładunku przestrzennego (nieruchome jony akceptorowe po stronie p, donorowe po stronie n). Pasma $E_C,E_V$ zakrzywiają się płynnie o energię $qV_{bi}$.

**Mechanizm powstawania i określenie napięcia kontaktowego (wbudowanego):** wynika bezpośrednio z różnicy początkowych położeń poziomów Fermiego (prac wyjścia) kontaktujących się ciał, która napędza początkowy przepływ ładunku i wytwarza przeciwstawne pole elektryczne równoważące dyfuzję:
* dla metal–metal: $V_k=\frac{\Phi_2-\Phi_1}{q}$,
* dla złącza p-n:
$$V_{bi}=\frac{kT}{q}\ln\left(\frac{N_A N_D}{n_i^2}\right)$$

---

## 34. Przykłady zjawisk i efektów kwantowo-mechanicznych w półprzewodnikowych przyrządach elektronicznych

* **Tunelowanie kwantowe:** przechodzenie nośników przez barierę potencjału wyższą od ich energii kinetycznej:
  * *dioda tunelowa Esakiego* i *dioda rezonansowego tunelowania RTD* (obszar ujemnej rezystancji dynamicznej),
  * *zjawisko Zenera* (tunelowanie międzypasmowe w silnie domieszkowanych złączach p-n),
  * programowanie/kasowanie komórek pamięci *Flash / EEPROM* (tunelowanie Fowlera–Nordheima przez tlenek bramki pływającej),
  * niepożądany *prąd upływu bramki* w ultracienkich tranzystorach CMOS (wymusił wprowadzenie dielektryków high-k).
* **Kwantyzacja energii w niskowymiarowych strukturach (studnie, druty, kropki kwantowe):**
  * *lasery ze studniami kwantowymi (QW) i kropkami kwantowymi (QD)* – niższy prąd progowy, przestrajalna długość fali emisji,
  * *tranzystory HEMT* – dwuwymiarowy gaz elektronowy (2DEG) w studni kwantowej na heterozłączu o ogromnej ruchliwości elektronów,
  * *niebieskie/zielone diody LED* z wielokrotnymi studniami kwantowymi (MQW InGaN/GaN).
* **Emisja spontaniczna i wymuszona** (dyskretne przejścia między stanami kwantowymi w LED i laserach).
* **Efekt tunelowania magnetorezystancyjnego (TMR)** – pamięci MRAM.
* **Kwantowy efekt Halla** – metrologiczny wzorzec rezystancji.

---

## 35. Współczynnik wzmocnienia prądowego tranzystora bipolarnego

**Definicje:**
* Dla konfiguracji **WE** (wspólny emiter): współczynnik statyczny $\beta_{\text{DC}}=h_{FE}=\frac{I_C}{I_B}$, dynamiczny (małosygnałowy) $\beta=h_{fe}=\left.\frac{\partial I_C}{\partial I_B}\right|_{V_{CE}=\text{const}}$.
* Dla konfiguracji **WB** (wspólna baza): $\alpha=\frac{I_C}{I_E}$.
* Zależność między nimi: $\beta=\frac{\alpha}{1-\alpha}$ (ponieważ $\alpha$ jest bardzo bliskie $1$, np. $0{,}99$, wartość $\beta\approx 100$).

**Zależność od budowy tranzystora:** $\alpha=\gamma\cdot\alpha_T$, gdzie:
* **sprawność wstrzykiwania emitera $\gamma$** (zbliża się do 1, gdy emiter jest domieszkowany wielokrotnie silniej niż baza: $N_E\gg N_B$),
* **współczynnik transportu przez bazę $\alpha_T$** (zbliża się do 1, gdy baza jest bardzo wąska w porównaniu do drogi dyfuzji nośników mniejszościowych: $W_B\ll L_n$).

**Zależność od punktu pracy:**
* *Bardzo małe prądy $I_C$:* spadek $\beta$ z powodu dominacji prądu rekombinacji w warstwie zaporowej złącza E–B (rośnie udział niepożądanego prądu bazy).
* *Średnie prądy (obszar użyteczny):* $\beta$ osiąga płaskie maksimum; dodatkowo lekko rośnie ze wzrostem $V_{CE}$ wskutek **efektu Early'ego** (modulacja efektywnej szerokości bazy).
* *Bardzo duże prądy $I_C$:* spadek $\beta$ wskutek **efektu wysokich wstrzyknięć** (efekt Webstera – koncentracja nośników mniejszościowych w bazie dorównuje $N_B$), stłoczenia prądu pod emiterem oraz efektu Kirka (rozszerzenie bazy).
* *Wzrost temperatury:* zazwyczaj zwiększa $\beta$.

---

## 36. Schematy zastępcze tranzystora bipolarnego dla pobudzenia małosygnałowego

Służą do liniowej analizy pracy tranzystora w ustalonym punkcie pracy (SPQ) dla małych sygnałów zmiennych (np. w obszarze aktywnym):

* **Model hybrydowy $\pi$ (Giacoletto):** najpopularniejszy w analizie ręcznej i SPICE:
  * *wejściowy:* rezystancja rozpływowa bazy $r_{bb'}$ (często pomijana dla małych $f$) oraz dynamiczna rezystancja złącza E–B $r_\pi=\frac{\beta}{g_m}=\frac{V_T}{I_B}$, równolegle z pojemnością dyfuzyjno-złączową $C_\pi$ (dla wysokich $f$),
  * *sprzężenie zwrotne:* pojemność złącza C–B $C_\mu$ (odpowiadająca za efekt Millera),
  * *wyjściowy:* sterowane źródło prądowe $g_m v_\pi$ (gdzie $g_m=\frac{I_C}{V_T}$, $v_\pi=v_{b'e}$) równolegle z rezystancją wyjściową wynikającą z efektu Early'ego $r_o=\frac{V_A+V_{CE}}{I_C}\approx\frac{V_A}{I_C}$.
* **Model T (małosygnałowy):** wygodny dla układu WB i WE z rezystorem emiterowym bez kondensatora bocznikującego; zawiera rezystancję dynamiczną emitera $r_e=\frac{V_T}{I_E}=\frac{\alpha}{g_m}$ włączoną szeregowo w emiterze oraz sterowane źródło prądowe $\alpha i_e$ (lub $g_m v_{be}$) między kolektorem a bazą.
* **Model czwórnikowy w parametrach $h$** (głównie dla małych częstotliwości w układzie WE): $h_{11}=h_{ie}=r_\pi$, $h_{12}=h_{re}$ (wewnętrzne napięciowe sprzężenie zwrotne, zwykle pomijane), $h_{21}=h_{fe}=\beta$, $h_{22}=h_{oe}=1/r_o$.

---

## 37. Podstawowe parametry decydujące o charakterystyce prądowo-napięciowej tranzystora MOS

W uproszczonym modelu Shichmana–Hodgesa (NMOS, kanał długi):
* obszar liniowy ($V_{DS}<V_{GS}-V_{th}$): $I_D=\mu_n C_{ox}\frac{W}{L}\left[(V_{GS}-V_{th})V_{DS}-\frac{V_{DS}^2}{2}\right]$
* obszar nasycenia ($V_{DS}\ge V_{GS}-V_{th}$): $I_D=\frac{1}{2}\mu_n C_{ox}\frac{W}{L}(V_{GS}-V_{th})^2(1+\lambda V_{DS})$

**Główne parametry i wyznaczanie eksperymentalne:**
* **Napięcie progowe $V_{th}$:** minimalne $V_{GS}$ tworzące kanał silnej inwersji. *Wyznaczanie:* pomiar charakterystyki $I_D(V_{GS})$ przy małym $V_{DS}$ (ekstrapolacja stycznej w punkcie maksymalnej transkonduktancji $g_m$ do przecięcia z osią $V_{GS}$ i korekta o $V_{DS}/2$) albo w nasyceniu (ekstrapolacja wykresu $\sqrt{I_D}$ względem $V_{GS}$).
* **Parametr przewodności / transkonduktancji $k_n'=\mu_n C_{ox}$ (lub $\beta_n=k_n'\frac{W}{L}$):** decyduje o wydajności prądowej. *Wyznaczanie:* ze współczynnika nachylenia prostej $I_D(V_{GS})$ w obszarze liniowym lub kwadratu nachylenia $\sqrt{I_D}(V_{GS})$ w nasyceniu (przy znanych $W/L$).
* **Współczynnik modulacji długości kanału $\lambda$:** opisuje niezerowe nachylenie charakterystyk wyjściowych w nasyceniu ($r_o\approx\frac{1}{\lambda I_D}$). *Wyznaczanie:* ekstrapolacja krzywych $I_D(V_{DS})$ w nasyceniu do punktu przecięcia z osią $V_{DS}$ w napięciu $-V_A=-1/\lambda$.
* **Współczynnik efektu podłoża $\gamma$:** zmiana $V_{th}$ przy niezerowym $V_{SB}$. *Wyznaczanie:* pomiar $V_{th}$ dla różnych wartości $V_{SB}$.
* **Nachylenie podprogowe $S$** ($\text{mV/dek}$): określa stromość wyłączania tranzystora poniżej progu (granica termiczna w $300\text{ K}$ to ok. $60\text{ mV/dek}$).

---

## 38. Małosygnałowy schemat zastępczy tranzystora MOS dla średnich częstotliwości

W zakresie **średnich częstotliwości** pomija się wszystkie pojemności pasożytnicze (międzyelektrodowe $C_{gs},C_{gd},C_{ds}$ traktuje się jako rozwarcia) oraz kondensatory sprzęgające/blokujące w obwodzie zewnętrznym (jako zwarcia).

W obszarze nasycenia schemat zastępczy tranzystora MOS składa się z:
* **Obwodu wejściowego (bramka–źródło):** idealne rozwarcie ($R_G\to\infty$, brak prądu bramki $i_g=0$).
* **Obwodu wyjściowego (dren–źródło):**
  * sterowane napięciowo źródło prądowe $g_m v_{gs}$, gdzie transkonduktancja:
  $$g_m=\left.\frac{\partial I_D}{\partial V_{GS}}\right|_{V_{DS}}=\frac{2I_D}{V_{GS}-V_{th}}=\sqrt{2\mu_n C_{ox}\frac{W}{L}I_D}$$
  * opcjonalnie drugie źródło prądowe $g_{mb}v_{bs}$ uwzględniające efekt podłoża (gdy $v_{bs}\neq 0$),
  * równoległa rezystancja wyjściowa $r_o$ (lub $r_{ds}$) wynikająca z modulacji długości kanału:
  $$r_o=\left(\frac{\partial I_D}{\partial V_{DS}}\right)^{-1}\approx\frac{1}{\lambda I_D}$$

---

## 39. Wpływ zmian temperatury na charakterystyki złącza p-n

Prąd złącza opisuje równanie Shockleya: $I=I_S(T)\left[\exp\left(\frac{qV}{nkT}\right)-1\right]$.

* **Prąd nasycenia / wsteczny $I_S$:** rośnie bardzo szybko (wykładniczo) ze wzrostem temperatury, ponieważ zależy od $n_i^2\propto T^3\exp\left(-\frac{E_g}{kT}\right)$. W praktyce dla krzemu **$I_S$ podwaja się co ok. $7\text{–}10\text{ K}$** (wraz z nim rośnie prąd upływu w polaryzacji zaporowej).
* **Kierunek przewodzenia:** przy stałym prądzie $I_F$ napięcie przewodzenia $V_F$ **maleje niemal liniowo** ze wzrostem temperatury (dla Si współczynnik wynosi ok. **$-2\text{ mV/K}$**). Zjawisko to wykorzystuje się w układach pomiaru temperatury i źródłach odniesienia *bandgap*. (Przy stałym napięciu $V_F$ prąd rośnie).
* **Napięcie przebicia:**
  * *przebicie lawinowe* (dominuje powyżej $\sim 6\text{ V}$): ma **dodatni** współczynnik temperaturowy (wzrost $T$ skraca drogę swobodną nośników przez rozpraszanie na fononach),
  * *przebicie Zenera (tunelowe)* (dominuje poniżej $\sim 5\text{ V}$): ma **ujemny** współczynnik temperaturowy (szerokość przerwy energetycznej $E_g$ maleje ze wzrostem $T$). Ok. $5{,}1\text{–}5{,}6\text{ V}$ oba efekty niemal się znoszą (diody referencyjne o minimalnym dryfcie).

---

## 40. Napięcie progowe struktury MOS

**Definicja:** napięcie bramka–źródło $V_{th}$ (lub $V_T$), przy którym na powierzchni półprzewodnika pod tlenkiem bramkowym osiągany jest stan **silnej inwersji** (potencjał powierzchniowy $\phi_s=2\phi_F$, gdzie $\phi_F=\frac{kT}{q}\ln\frac{N_A}{n_i}$), czyli koncentracja nośników mniejszościowych przy powierzchni zrównuje się z koncentracją domieszek w podłożu.

**Zależność od parametrów materiałowo-konstrukcyjnych (dla NMOS):**

$$V_{th}=V_{FB}+2\phi_F+\frac{\sqrt{2q\varepsilon_s N_A(2\phi_F+V_{SB})}}{C_{ox}}$$

gdzie napięcie pasm płaskich $V_{FB}=\phi_{MS}-\frac{Q_{ox}}{C_{ox}}$. Napięcie progowe zależy od:
* różnicy prac wyjścia materiału bramki i podłoża $\phi_{MS}$,
* ładunku zgromadzonego w tlenku i na granicy $\text{Si–SiO}_2$ ($Q_{ox}$),
* koncentracji domieszek w podłożu $N_A$ (sterowane fabrycznie implantacją jonów),
* pojemności jednostkowej tlenku $C_{ox}=\varepsilon_{ox}/t_{ox}$ (grubość $t_{ox}$ i przenikalność dielektryka $\varepsilon_{ox}$),
* napięcia źródło–podłoże $V_{SB}$ (**efekt podłoża / *body effect***),
* temperatury (zwykle maleje o ok. $1\text{–}2\text{ mV/K}$).

**Znaczenie:** determinuje fundamentalny kompromis projektowy: **niskie $V_{th}$** daje większy prąd nasycenia $I_D$ i szybsze przełączanie (pozwala też obniżyć zasilanie $V_{DD}$), ale drastycznie (wykładniczo) zwiększa prąd upływu podprogowego $I_{\text{off}}$ w stanie wyłączenia. Stąd w nowoczesnych układach SoC stosuje się tranzystory multi-$V_{th}$ (LVT na ścieżkach krytycznych, HVT do oszczędzania mocy statycznej).

---

## 41. Budowa i zasada działania diod półprzewodnikowych, rodzaje, zastosowania, parametry

* **Budowa i zasada działania:** dwuelektrodowy element zawierający najczęściej złącze p-n (lub złącze metal–półprzewodnik w diodzie Schottky'ego). Przy polaryzacji w kierunku przewodzenia (anoda $+$, katoda $-$) bariera potencjału maleje i prąd rośnie wykładniczo; w kierunku zaporowym bariera rośnie, warstwa zubożona się poszerza i płynie jedynie znikomy prąd wsteczny $I_R$ (do napięcia przebicia).
* **Rodzaje i zastosowania:**
  * *prostownicze* (prostowniki zasilaczy sieciowych),
  * *Schottky'ego* (małe $V_F\approx 0{,}2\text{–}0{,}4\text{ V}$, brak ładunku nośników mniejszościowych – ultraszybkie przełączanie, zasilacze impulsowe SMPS),
  * *Zenera i TVS* (stabilizacja napięcia, ochrona przed przepięciami),
  * *pojemnościowe (warikapy)* (zmienna pojemność złączowa $C_j(V_R)$ – przestrajanie obwodów rezonansowych VCO),
  * *sygnałowe/impulsowe* (mała pojemność, detekcja, logika diodowa),
  * *optoelektroniczne:* LED, diody laserowe, fotodiody,
  * *specjalne:* PIN (przełączniki/tłumiki w.cz.), tunelowe (generatory mikrofalowe).
* **Najważniejsze parametry:** maksymalny średni prąd przewodzenia $I_{F(\text{AV})}$, napięcie przewodzenia $V_F$, maksymalne powtarzalne napięcie wsteczne $V_{RRM}$, prąd wsteczny $I_R$, czas odzyskiwania zdolności zaporowej $t_{rr}$ (kluczowy w zasilaczach impulsowych), pojemność złącza $C_j$, napięcie Zenera $V_Z$ i dopuszczalna moc strat $P_{\text{tot}}$.

---

## 42. Budowa i zasada działania tranzystora bipolarnego (BJT)

* **Budowa:** trójwarstwowa struktura półprzewodnikowa **NPN** lub **PNP** z dwoma blisko położonymi złączami p-n (emiter–baza E–B oraz baza–kolektor C–B). Emiter jest domieszkowany najsilniej, baza jest bardzo cienka i słabo domieszkowana, kolektor ma dużą powierzchnię i średnie/słabe domieszkowanie.
* **Zasada działania (zakres aktywny normalny dla NPN):** złącze E–B jest spolaryzowane w kierunku przewodzenia, a C–B w kierunku zaporowym. Emiter wstrzykuje elektrony do cienkiej bazy, przez którą dyfundują one (w większości bez rekombinacji) do złącza C–B, gdzie silne pole elektryczne zagarnia je do kolektora ($I_C\approx\beta I_B$).
* **Charakterystyki wyjściowe (układ WE):** rodzina krzywych $I_C(V_{CE})$ dla stałych wartości $I_B$:
  * *obszar odcięcia* ($I_B\approx 0$, oba złącza zaporowo – tranzystor wyłączony),
  * *obszar aktywny* (krzywe niemal płaskie, lekkie nachylenie od efektu Early'ego – praca wzmacniająca),
  * *obszar nasycenia* (małe $V_{CE}<V_{CE(\text{sat})}\approx 0{,}2\text{ V}$, oba złącza przewodzą – praca jako zamknięty klucz).
* **Zastosowania:** wzmacniacze analogowe i RF (niski szum $1/f$, duże $g_m$), układy zasilania, źródła prądowe, przełączniki prądowe.
* **Najważniejsze parametry:** wzmocnienie prądowe $\beta$ ($h_{FE}$), napięcie przebicia $V_{CEO}$, maksymalny prąd $I_{C,\max}$, moc maksymalna $P_{\text{tot}}$, napięcie nasycenia $V_{CE(\text{sat})}$, częstotliwość graniczna $f_T$.

---

## 43. Rodzaje, budowa i zasada działania tranzystorów polowych

W tranzystorach polowych (unipolarnych) przepływ prądu nośników większościowych (kanał n lub p) między źródłem ($S$) a drenem ($D$) sterowany jest polem elektrycznym wywoływanym napięciem na bramce ($G$).

* **Rodzaje:**
  * **JFET:** bramką jest złącze p-n spolaryzowane zaporowo; reguluje szerokość warstwy zubożonej ściskającej kanał (praca wyłącznie zubożana).
  * **MESFET:** bramka jako bariera Schottky'ego (głównie GaAs/GaN do układów mikrofalowych i mocy).
  * **MOSFET:** bramka odizolowana od kanału cienkim dielektrykiem ($\text{SiO}_2$ lub *high-k*); występuje w wersji **wzbogacanej** (*enhancement*, brak kanału przy $V_{GS}=0$) i **zubożanej** (*depletion*, kanał istnieje przy $V_{GS}=0$). Nowoczesne realizacje to struktury 3D **FinFET** i **GAA** (*Gate-All-Around*) oraz tranzystory mocy **VDMOS/SJ-MOSFET** (Si, SiC).
* **Przykładowe charakterystyki (NMOS wzbogacany):** dla małego $V_{DS}$ rezystancja kanału zależy od $V_{GS}-V_{th}$ (obszar liniowy); dla $V_{DS}\ge V_{GS}-V_{th}$ następuje odcięcie kanału przy drenie (*pinch-off*) i prąd $I_D$ nasyca się.
* **Zastosowania:** cyfrowe układy scalone VLSI/CMOS, klucze elektroniczne i przetwornice impulsowe (niskie straty przewodzenia i łatwe sterowanie napięciowe), wzmacniacze małosygnałowe o ogromnej $R_{\text{in}}$, RF (GaN HEMT).
* **Najważniejsze parametry:** $V_{th}$ (lub $V_{GS(\text{off})}$ w JFET), $I_{DSS}$, $g_m$, rezystancja kanału w stanie załączenia $R_{DS(\text{on})}$, napięcie przebicia $V_{DSS}$, maksymalny prąd $I_D$, ładunek bramki $Q_g$.

---

## 44. Uproszczony model obwodowy tranzystora MOS jako klucza

W układach cyfrowych oraz energoelektronice tranzystor MOS pracuje w dwóch skrajnych stanach:

* **Stan otwarty (OFF, odcięcie: $V_{GS}<V_{th}$):** kanał nie istnieje; modelowany jako rozwarcie lub bardzo duża rezystancja $R_{\text{off}}\to\infty$ (ewentualnie z równoległym małym źródłem prądu upływu $I_{\text{off}}$).
* **Stan zamknięty (ON, obszar liniowy/triodowy dla małego $V_{DS}$):** kanał działa jak liniowy rezystor o małej wartości:
$$R_{\text{on}}=\frac{1}{\mu C_{ox}\frac{W}{L}(V_{GS}-V_{th})}$$
  *(W przeciwieństwie do BJT nie występuje stałe napięcie progowe/offsetu kolektor–emiter).*
* **Elementy dynamiczne (kluczowe w przełączaniu):** pojemności pasożytnicze $C_{gs},C_{gd},C_{ds}$ (w energoelektronice definiowane przez $C_{iss},C_{oss},C_{rss}$ i ładunek bramki $Q_g$). Czas ładowania i rozładowywania tych pojemności ogranicza maksymalną szybkość/częstotliwość kluczowania i generuje straty przełączania.

---

## 45. Rodziny wyjściowych i przejściowych charakterystyk prądowo-napięciowych tranzystora MOS

Dla tranzystora **NMOS typu wzbogacanego** ($V_{th}>0$):

* **Charakterystyki wyjściowe $I_D=f(V_{DS})$ przy $V_{GS}=\text{const}$:**
  1. **Obszar odcięcia ($V_{GS}<V_{th}$):** kanał nie jest uformowany, $I_D\approx 0$ (płynie tylko znikomy prąd podprogowy).
  2. **Obszar liniowy / triodowy ($V_{GS}\ge V_{th}$ oraz $V_{DS}<V_{GS}-V_{th}$):** przy bardzo małych $V_{DS}$ prąd rośnie liniowo z $V_{DS}$, następnie krzywa zagina się parabolicznie wskutek zwężania kanału przy drenie. Tranzystor zachowuje się jak sterowany rezystor.
  3. **Obszar nasycenia ($V_{GS}\ge V_{th}$ oraz $V_{DS}\ge V_{GS}-V_{th}$):** na końcu drenowym następuje przewężenie (*pinch-off*). Prąd przestaje silnie zależeć od $V_{DS}$ (krzywe stają się niemal poziome; lekkie narastanie wynika z modulacji długości kanału – współczynnik $\lambda$). Miejsce przejścia między obszarem liniowym a nasycenia wyznacza parabola $I_D=\frac{1}{2}k_n'(W/L)V_{DS}^2$.
* **Charakterystyki przejściowe $I_D=f(V_{GS})$ przy $V_{DS}=\text{const}$:**
  * dla $V_{GS}<V_{th}$: $I_D\approx 0$ (na skali logarytmicznej widoczny liniowy spadek prądu podprogowego),
  * dla $V_{GS}\ge V_{th}$: przy stałym małym $V_{DS}$ (obszar liniowy) prąd rośnie liniowo z $V_{GS}$; przy dużym $V_{DS}$ (obszar nasycenia) rośnie kwadratowo: $I_D\propto (V_{GS}-V_{th})^2$.

---

## 46. Schemat elektryczny, zasada działania i charakterystyka przejściowa inwertera CMOS

* **Schemat:** szeregowe połączenie tranzystora **PMOS** (źródło do $V_{DD}$) i **NMOS** (źródło do GND). Bramki obu tranzystorów są połączone razem jako wejście $V_{\text{in}}$, a dreny połączone razem jako wyjście $V_{\text{out}}$.
* **Zasada działania:**
  * dla $V_{\text{in}}=0$ (stan niski): NMOS jest wyłączony (odcięty), PMOS w pełni przewodzi $\implies V_{\text{out}}=V_{DD}$ (stan wysoki),
  * dla $V_{\text{in}}=V_{DD}$ (stan wysoki): PMOS jest wyłączony, NMOS w pełni przewodzi $\implies V_{\text{out}}=0$ (stan niski).
  W obu stanach ustalonych jeden z tranzystorów jest zatkany, więc brak jest statycznej ścieżki prądowej z $V_{DD}$ do GND ($P_{\text{stat}}\approx 0$, pomijając upływy).
* **Charakterystyka przejściowa $V_{\text{out}}(V_{\text{in}})$** składa się z **5 obszarów**:
  1. $V_{\text{in}}<V_{tn}$: NMOS odcięty, PMOS liniowy $\implies V_{\text{out}}=V_{DD}$.
  2. $V_{tn}\le V_{\text{in}}<V_M$: NMOS w nasyceniu, PMOS liniowy (łagodny spadek $V_{\text{out}}$).
  3. $V_{\text{in}}\approx V_M$ (próg przełączania, dla symetrycznego inwertera $V_M=V_{DD}/2$): **oba tranzystory w nasyceniu** – bardzo strome zbocze przejścia (duże wzmocnienie napięciowe).
  4. $V_M<V_{\text{in}}\le V_{DD}-|V_{tp}|$: NMOS liniowy, PMOS w nasyceniu.
  5. $V_{\text{in}}>V_{DD}-|V_{tp}|$: NMOS liniowy, PMOS odcięty $\implies V_{\text{out}}=0$.
  Strome zbocze i pełny zakres napięć (*rail-to-rail*) zapewniają wysokie marginesy szumów $NM_H,NM_L$.

---

## 47. Warunki uzyskiwania akcji laserowej i podstawowe właściwości światła laserowego

**Warunki uzyskania akcji laserowej:**
1. **Inwersja obsadzeń:** osiągnięcie sytuacji, w której więcej atomów/nośników znajduje się na górnym poziomie laserowym niż na dolnym ($N_2>N_1$), aby prawdopodobieństwo emisji wymuszonej przewyższało absorpcję. Wymaga zewnętrznego **pompowania** oraz układu co najmniej 3- lub 4-poziomowego (w stanie równowagi termicznej inwersja jest niemożliwa).
2. **Dodatnie sprzężenie zwrotne (rezonator optyczny):** np. rezonator Fabry–Pérota utworzony z dwóch zwierciadeł ($R_1,R_2$) o długości $L$, utrzymujący fotony wewnątrz ośrodka czynnego.
3. **Warunek progowy (wzmocnienie $\ge$ straty):** po pełnym obiegu światła w rezonatorze wzmocnienie optyczne $g$ musi zrównoważyć straty wewnętrzne $\alpha$ oraz straty na transmisję przez zwierciadła:
$$g_{\text{th}}=\alpha+\frac{1}{2L}\ln\left(\frac{1}{R_1 R_2}\right)$$
   *(oraz warunek rezonansu fazowego fali stojącej: $L=m\frac{\lambda}{2n}$).*

**Podstawowe właściwości światła laserowego:**
* **Monochromatyczność:** bardzo wąskie widmo częstotliwości/długości fali.
* **Spójność (koherencja):** czasowa (stała różnica faz w czasie – duża droga koherencji) i przestrzenna (stała różnica faz w przekroju wiązki).
* **Kierunkowość:** znikoma rozbieżność kątowa wiązki (ograniczona dyfrakcją).
* **Duża jasność i gęstość mocy:** możliwość skupienia energii w plamce rzędu długości fali oraz generacji ultrakrótkich impulsów o ogromnej mocy szczytowej.

---

## 48. Modulacja światła: mechanizmy fizyczne, przykładowe konstrukcje modulatorów

Modulacja polega na zmianie amplitudy (intensywności), fazy, częstotliwości lub polaryzacji fali świetlnej sygnałem informacyjnym.

* **Modulacja bezpośrednia:** zmiana prądu zasilającego diodę laserową (tania i prosta, ale powoduje niepożądane przesunięcie częstotliwości – *chirp*, ograniczający zasięg transmisyjny).
* **Modulacja zewnętrzna** (stałe świecenie lasera CW + modulator):
  * **Efekt elektrooptyczny (Pockelsa – liniowy z $E$, Kerra – kwadratowy z $E^2$):** pole elektryczne zmienia współczynnik załamania kryształu (np. $\text{LiNbO}_3$, KTP). *Konstrukcja:* modulator fazy oraz **interferometr Macha–Zehndera (MZM)** (przekształca modulację fazy na intensywność; standard w szybkiej telekomunikacji 100G–800G, umożliwia modulację amplitudowo-fazową QAM).
  * **Efekt elektroabsorpcyjny (Franza–Keldysha / QCSE w studniach kwantowych):** pole elektryczne przesuwa krawędź absorpcji półprzewodnika. *Konstrukcja:* **EAM** (*Electro-Absorption Modulator*), łatwy do integracji na jednym chipie z laserem DFB (tzw. EML).
  * **Efekt akustooptyczny:** fala ultradźwiękowa tworzy ruchomą siatkę dyfrakcyjną (zmianę $n$) w krysztale. *Konstrukcja:* **modulator AOM** (przełącznik Q-switch, przesuwnik częstotliwości).
  * **Efekt magnetooptyczny (Faradaya):** skręcenie płaszczyzny polaryzacji przez pole magnetyczne (głównie izolatory optyczne i przełączniki).
  * **Efekt termooptyczny:** zmiana $n(T)$ pod wpływem mikrogrzałki w PIC (wolny – kHz, stosowany do przestrajania filtrów/przełączników).

---

## 49. Podstawowe mechanizmy oddziaływania światła z materią

* **Absorpcja:** pochłonięcie fotonu z przekazaniem energii układowi (w półprzewodnikach: międzypasmowa dla $h\nu\ge E_g$, domieszkowa, przez swobodne nośniki, ekscytonowa).
* **Emisja spontaniczna:** losowe przejście wzbudzonego elektronu na niższy poziom z wypromieniowaniem niespójnego fotonu (zasada działania LED).
* **Emisja wymuszona (stymulowana):** padający foton wywołuje przejście z emisją identycznego (spójnego) fotonu (lasery, wzmacniacze optyczne).
* **Odbicie i załamanie:** zmiana kierunku propagacji na granicy ośrodków o różnych $n$ (prawo Snella, wzory Fresnela, całkowite wewnętrzne odbicie w światłowodach).
* **Rozpraszanie:** sprężyste (Rayleigha, Mie) oraz niesprężyste z wymianą energii z drganiami sieci/cząsteczek (Ramana, Brillouina).
* **Interferencja i dyfrakcja:** nakładanie fal i uginanie na przeszkodach/siatkach o wymiarach porównywalnych z $\lambda$.
* **Efekty nieliniowe** (przy dużych natężeniach światła): generacja drugiej harmonicznej (SHG), mieszanie czterofalowe (FWM), efekt Kerra (samomodulacja fazy SPM).

---

## 50. Podstawowe półprzewodnikowe elementy fotoniczne

* **Źródła światła:** diody elektroluminescencyjne (**LED**), diody laserowe krawędziowe (**LD** – Fabry–Pérota, DFB, DBR), lasery o emisji powierzchniowej (**VCSEL**).
* **Detektory optyczne:** fotodiody **PN, PIN**, lawinowe **APD**, fototranzystory, matryce obrazowe CMOS/CCD, fotodiody SPAD.
* **Ogniwa fotowoltaiczne (słoneczne):** konwersja energii promieniowania na prąd stały.
* **Wzmacniacze i modulatory:** półprzewodnikowe wzmacniacze optyczne (**SOA**), modulatory elektroabsorpcyjne (**EAM**), krzemowe modulatory MZM oparte na złączu p-n (efekt dyspersji plazmowej).
* **Elementy prowadzenia i kierowania światła (w układach PIC):** falowody (pasmowe, żebrowe), sprzęgacze kierunkowe i MMI, demultipleksery widmowe (AWG, rezonatory pierścieniowe), przełączniki optyczne, sprzęgacze siatkowe (*grating couplers*).
* **Optoizolatory (transoptory):** zintegrowany emiter (LED) i detektor izolujący galwanicznie dwa obwody.

---

## 51. Podstawowe mechanizmy transportu ciepła, przykłady występowania, znaczenie

1. **Przewodzenie (kondukcja):** przekazywanie energii kinetycznej drgań sieci (fononów) i swobodnych elektronów w ciele stałym lub nieruchomym płynie. Opisane **prawem Fouriera**:
$$q=-k\frac{dT}{dx}$$
   gdzie $k\text{ [W/(m}\cdot\text{K)]}$ to przewodność cieplna. *Przykład:* przepływ ciepła z krzemu przez lut/pastę termoprzewodzącą do podstawy radiatora.
2. **Konwekcja:** transport ciepła poprzez makroskopowy ruch płynu (powietrza, wody, oleju). Opisana **prawem Newtona**:
$$q=h(T_s-T_\infty)$$
   gdzie $h$ to współczynnik przejmowania ciepła. *Przykład:* unoszenie powietrza wokół radiatora (naturalna) lub wymuszony nawiew wentylatorem.
3. **Promieniowanie termiczne:** wymiana energii za pomocą fal elektromagnetycznych (niewymagająca ośrodka). Opisane **prawem Stefana–Boltzmanna**:
$$q=\varepsilon\sigma(T_s^4-T_\infty^4)$$
   gdzie $\varepsilon$ to emisyjność powierzchni, $\sigma=5{,}67\cdot 10^{-8}\text{ W/(m}^2\text{K}^4)$. *Przykład:* chłodzenie urządzeń kosmicznych i wkład ciemnych, anodowanych radiatorów.

**Znaczenie w elektronice:** temperatura złącza $T_j$ rośnie wraz ze stratami mocy ($T_j=T_a+P\cdot R_{\text{th},ja}$). Nadmierne nagrzewanie wykładniczo przyspiesza degradację układów (prawo Arrheniusa), obniża parametry (dryft termiczny, spadek $\mu$, wzrost upływów) i prowadzi do nieodwracalnych uszkodzeń (rozwarstwienie, topnienie spoin).

---

## 52. Materiały magnetyczne (krzywa magnesowania, przenikalność, klasyfikacja)

* **Zależność i przenikalność magnetyczna:** indukcja magnetyczna $B$ wiąże się z natężeniem pola $H$ poprzez:
$$B=\mu H=\mu_0\mu_r H$$
  gdzie $\mu_0=4\pi\cdot 10^{-7}\text{ H/m}$, a $\mu_r$ to względna przenikalność magnetyczna. Dla ferromagnetyków zależność jest nieliniowa i wykazuje **pętlę histerezy** (cechy: **indukcja nasycenia $B_s$**, **remanencja $B_r$** – indukcja pozostałościowa dla $H=0$, **koercja $H_c$** – pole potrzebne do rozmagnesowania; pole pętli odpowiada stratom na histerezę w cyklu).
* **Klasyfikacja:**
  * **Diamagnetyki ($\mu_r<1$, np. $\text{Cu,Bi,Si,Ag}$):** słabo osłabiają pole zewnętrzne (wrażliwość $\chi<0$).
  * **Paramagnetyki ($\mu_r>1$, np. $\text{Al,Pt,O}_2$):** słabo wzmacniają pole ($\chi>0$, bardzo małe).
  * **Ferromagnetyki ($\mu_r\gg 1$, np. $\text{Fe,Ni,Co}$, stopy):** domeny magnetyczne zapewniające silne namagnesowanie i histerezę:
    * *magnetycznie miękkie* (wąska pętla, małe $H_c$, duże $\mu_r$, małe straty – rdzenie transformatorów, dławików, ekrany),
    * *magnetycznie twarde* (szeroka pętla, duże $H_c$ i $B_r$ – magnesy trwałe np. NdFeB, AlNiCo).
  * **Ferrimagnetyki (ferryty):** materiały ceramiczne o bardzo dużej rezystywności elektrycznej (minimalne straty na prądy wirowe) – rdzenie do przetwornic impulsowych i układów w.cz.
  * **Antyferromagnetyki:** momenty magnetyczne sąsiednich atomów znoszą się wzajemnie (np. MnO).

---

## 53. Kryteria doboru szerokości ścieżek i odległości między ścieżkami w obwodzie drukowanym (PCB)

**Szerokość ścieżki:**
* **Obciążalność prądowa i przyrost temperatury $\Delta T$:** dobierana na podstawie normy **IPC-2152** (zależy od prądu $I$, grubości miedzi np. $35\text{ }\mu\text{m}$ = $1\text{ oz}$, tego czy ścieżka jest zewnętrzna czy wewnętrzna, oraz obecności płaszczyzn masy).
* **Dopuszczalny spadek napięcia** ($V=I\cdot R$) i straty mocy dla linii zasilających.
* **Kontrola impedancji falowej** ($Z_0$, np. $50\text{ }\Omega$ dla linii pojedynczych RF lub $90/100\text{ }\Omega$ dla par różnicowych) – zależy od szerokości ścieżki, grubości i $\varepsilon_r$ dielektryka do najbliższej płaszczyzny odniesienia.
* **Możliwości technologiczne fabryki PCB** (minimalna szerokość ścieżki w danej klasie wykonania).

**Odległość między ścieżkami:**
* **Bezpieczeństwo elektryczne i napięcie przebicia:** minimalny odstęp w powietrzu (*clearance*) i po powierzchni izolatora (*creepage*) zgodnie z normami **IPC-2221 / IEC 62368-1** (zależy od napięcia roboczego, stopnia zanieczyszczenia i pokrycia maską lutowniczą).
* **Integralność sygnałów / redukcja przesłuchów (*crosstalk*):** zwiększenie separacji (np. praktyczna **reguła 3W** – odstęp między środkami ścieżek $\ge 3\times$ szerokość ścieżki) dla sygnałów szybkich i zegarowych.
* **Ograniczenia technologiczne wytwarzania i lutowania** (unikanie zwarć podczas trawienia i mostków lutowniczych).

---

## 54. Prawa Kirchhoffa i zasada Tellegena

* **I prawo Kirchhoffa (prądowe, KCL):** algebraiczna suma prądów wpływających i wypływających z dowolnego węzła obwodu jest równa zeru (wynika z zasady zachowania ładunku elektrycznego):
$$\sum_{k=1}^{m}I_k=0$$
* **II prawo Kirchhoffa (napięciowe, KVL):** algebraiczna suma napięć na wszystkich gałęziach wzdłuż dowolnego oczka zamkniętego obwodu jest równa zeru (wynika z zachowawczości pola elektrostatycznego w obwodach o stałych skupionych):
$$\sum_{k=1}^{n}U_k=0$$
* **Zasada (twierdzenie) Tellegena:** dla dowolnego obwodu skupionego o $b$ gałęziach, jeśli zbiór prądów $\{I_k\}$ spełnia KCL, a zbiór napięć $\{U_k\}$ spełnia KVL dla tej samej topologii grafu (nawet jeśli pochodzą z różnych chwil czasu lub różnych elementów o tej samej strukturze połączeń), to:
$$\sum_{k=1}^{b}U_k I_k=0$$
  W szczególnym przypadku dla jednego obwodu w tej samej chwili czasu jest to **zasada zachowania mocy** (suma mocy pobieranych równa sumie mocy dostarczanych przez źródła). Jest niezależna od liniowości czy pasywności elementów.

---

## 55. Rodzaje i podstawowe parametry laminatów stosowanych do wytwarzania PCB

* **Rodzaje laminatów:**
  * **FR-4:** najpopularniejszy laminat z włókna szklanego przesyconego trudnopalną żywicą epoksydową (tani, dobra wytrzymałość mechaniczna, ograniczenia dla mikrofal).
  * **CEM-1 / CEM-3:** tańsze kompozyty papierowo-szklano-epoksydowe (zwykle płytki jednostronne/proste dwustronne).
  * **Laminaty w.cz. (np. Rogers, PTFE/Teflon):** bardzo małe straty dielektryczne i stabilne $\varepsilon_r$ w zakresie GHz.
  * **Poliimid (PI):** stosowany w obwodach elastycznych (**FPC**) oraz do pracy w wysokich temperaturach.
  * **Podłoża metalowe (IMS/MCPCB, rdzeń Al lub Cu):** doskonałe odprowadzanie ciepła (moduły LED dużej mocy, energoelektronika).
  * **Ceramiczne ($\text{Al}_2\text{O}_3,\text{AlN}$):** ekstremalna stabilność termiczna i bardzo wysokie częstotliwości.
* **Podstawowe parametry:**
  * temperatura zeszklenia $T_g$ (typowo $130\text{–}170^\circ\text{C}$, dla lutowania bezołowiowego zaleca się High-$T_g$),
  * stała dielektryczna $\varepsilon_r$ ($D_k$, dla FR-4 ok. $4{,}2\text{–}4{,}6$),
  * tangens kąta strat dielektrycznych $\tan\delta$ ($D_f$, im mniejszy, tym mniejsze straty w.cz.; FR-4 $\approx 0{,}02$, Rogers $\approx 0{,}001\text{–}0{,}004$),
  * współczynnik rozszerzalności cieplnej **CTE** (szczególnie w osi Z – ryzyko pękania przelotek),
  * temperatura rozkładu $T_d$, wytrzymałość napięciowa, odporność na prądy pełzające **CTI**, klasa palności (UL 94 V-0), chłonność wilgoci oraz grubość folii miedzi ($18/35/70\text{ }\mu\text{m}$).

---

## 56. Czwórniki – opis macierzowy i łączenie czwórników

**Czwórnik** to obwód elektryczny posiadający dwie pary zacisków (port wejściowy $U_1,I_1$ oraz wyjściowy $U_2,I_2$).

**Opisy macierzowe (dla układów liniowych):**
* **Impedancyjny ($Z$):** $\begin{bmatrix}U_1\\U_2\end{bmatrix}=\begin{bmatrix}Z_{11}&Z_{12}\\Z_{21}&Z_{22}\end{bmatrix}\begin{bmatrix}I_1\\I_2\end{bmatrix}$
* **Admitancyjny ($Y$):** $\begin{bmatrix}I_1\\I_2\end{bmatrix}=\begin{bmatrix}Y_{11}&Y_{12}\\Y_{21}&Y_{22}\end{bmatrix}\begin{bmatrix}U_1\\U_2\end{bmatrix}$
* **Hybrydowy ($H$):** $\begin{bmatrix}U_1\\I_2\end{bmatrix}=\begin{bmatrix}H_{11}&H_{12}\\H_{21}&H_{22}\end{bmatrix}\begin{bmatrix}I_1\\U_2\end{bmatrix}$ (klasycznie do opisu tranzystorów)
* **Odwrotnie hybrydowy ($G$):** wyraża $I_1,U_2$ przez $U_1,I_2$.
* **Łańcuchowy ($A$ / $ABCD$):** $\begin{bmatrix}U_1\\I_1\end{bmatrix}=\begin{bmatrix}A&B\\C&D\end{bmatrix}\begin{bmatrix}U_2\\-I_2\end{bmatrix}$ (prąd wyjściowy liczony jako wypływający).
* **Macierz rozproszenia ($S$):** wiąże fale padające i odbite mocy – standard w technice w.cz. i mikrofalowej.

**Sposoby łączenia i odpowiednia operacja na macierzach** (przy zachowaniu warunku regularności Brune'a):
* połączenie **szeregowe** (we i wy): dodawanie macierzy **$Z$** ($Z=Z'+Z''$),
* połączenie **równoległe** (we i wy): dodawanie macierzy **$Y$** ($Y=Y'+Y''$),
* połączenie **szeregowo–równoległe**: dodawanie macierzy **$H$**,
* połączenie **równoległo–szeregowe**: dodawanie macierzy **$G$**,
* połączenie **kaskadowe (łańcuchowe)**: mnożenie macierzy łańcuchowych **$A$** ($A=A'\cdot A''$).

---

## 57. Lutowanie na fali a lutowanie rozpływowe – porównanie

| Cecha | Lutowanie na fali (*wave soldering*) | Lutowanie rozpływowe (*reflow soldering*) |
|---|---|---|
| **Główne przeznaczenie** | Elementy przewlekane **THT** (oraz ew. klejone SMD od spodu) | Elementy powierzchniowe **SMT** (w tym drobny raster, QFN, BGA) |
| **Technologia procesu** | Nanoszenie topnika, podgrzewanie wstępne, przesuw płytki nad falą stopionego lutowia w tyglu | Nakładanie pasty lutowniczej przez szablon, ułożenie komponentów (*pick & place*), przejazd przez piec strefowy |
| **Profil temperaturowy** | Krótkotrwały kontakt spodu PCB ze stopem ($250\text{–}265^\circ\text{C}$), duży szok termiczny | Precyzyjnie kontrolowany profil wielostrefowy (*preheat, soak, reflow, cooling*) |
| **Ograniczenia i ryzyka** | Zjawisko zacieniania wysokich SMD, mostki lutownicze, duży stres termiczny elementów | Wyższe wymagania na czystość i precyzję sitodruku pasty, wady typu *tombstoning* lub *voids* pod padami termicznymi |
| **Obustronne SMD** | Wymaga klejenia od spodu | Naturalnie obsługiwane w dwóch przejściach przez piec |

---

## 58. Pojęcie błędu pomiaru, klasyfikacja błędów i ich źródła

**Błąd bezwzględny pomiaru** to różnica między wynikiem pomiaru $x_m$ a wartością rzeczywistą (lub umownie prawdziwą) $x_r$: $\Delta x=x_m-x_r$. **Błąd względny:** $\delta=\frac{\Delta x}{x_r}\cdot 100\%$.

**Klasyfikacja błędów i źródła:**
* **Błędy grube (pomyłki):** wynikają z nieuwagi lub błędu operatora (zły odczyt, błędny zakres, wadliwy układ pomiarowy) – należy je wykryć i odrzucić.
* **Błędy systematyczne:** mają stałą wartość lub zmieniają się według określonego prawa w powtarzanych pomiarach. *Źródła:* wady kalibracji i klasa przyrządu, wpływ metody pomiarowej (np. obciążenie układu rezystancją woltomierza), warunki środowiskowe (temperatura, wilgotność). Można je minimalizować lub skorygować poprawkami.
* **Błędy przypadkowe (losowe):** zmieniają się w sposób nieprzewidywalny co do wartości i znaku. *Źródła:* szumy termiczne i śrutowe, dryft, zakłócenia zewnętrzne, luzy mechaniczne, skończona rozdzielczość. Minimalizuje się je przez wielokrotny pomiar i uśrednianie (ocena statystyczna – odchylenie standardowe).

*(Współczesna metrologia zgodnie z GUM posługuje się pojęciem **niepewności pomiaru**: typu A – szacowanej statystycznie oraz typu B – szacowanej na podstawie specyfikacji, certyfikatów itp.).*

---

## 59. Istota pojęć: aproksymacja, interpolacja, ekstrapolacja

* **Interpolacja:** wyznaczanie funkcji (np. wielomianu, funkcji sklejanej *spline*), która przechodzi **dokładnie przez wszystkie znane punkty pomiarowe** (węzły) i służy do szacowania wartości pomiędzy nimi (wewnątrz przedziału danych). Stosowana dla danych bez szumów lub tablicowych (wrażliwa na szum pomiarowy – ryzyko oscylacji, np. zjawisko Rungego).
* **Aproksymacja:** znalezienie stosunkowo prostej funkcji modelu, która **nie musi przechodzić dokładnie przez żaden z punktów**, ale najlepiej oddaje ogólny trend danych (minimalizując błąd globalny, najczęściej **metodą najmniejszych kwadratów – MNK**). Doskonała do dopasowania prawa fizycznego i wygładzania zaszumionych danych pomiarowych.
* **Ekstrapolacja:** szacowanie wartości funkcji **poza zakresem znanych danych pomiarowych** (np. przewidywanie przyszłych wartości na podstawie historycznych). Jest obarczona bardzo dużym ryzykiem błędu, ponieważ rzeczywisty układ może zmienić swoje zachowanie poza zbadanym przedziałem.

---

## 60. Zasada działania oscyloskopu cyfrowego (DSO)

Oscyloskop cyfrowy rejestruje przebieg czasowy sygnału napięciowego w postaci dyskretnych próbek cyfrowych i prezentuje go na ekranie:

1. **Tor wejściowy (analogowy *front-end*):** dzielnik napięcia / tłumik, przełącznik sprzężenia AC/DC/GND i wzmacniacz o regulowanym wzmocnieniu, dopasowujący sygnał do zakresu przetwornika A/C.
2. **Próbkowanie i przetwornik A/C (ADC):** próbkuje sygnał z określoną częstotliwością $f_s$ i kwantuje amplitudę na wartość cyfrową (np. 8, 10 lub 12 bitów).
3. **Pamięć akwizycji:** przechowuje ciąg próbek z szybkością próbkowania sięgającą nawet GS/s–TS/s.
4. **Układ wyzwalania (*trigger*):** wykrywa zadane zdarzenie (zbocze, szerokość impulsu, protokół) i stabilizuje obraz oraz synchronizuje moment zapisu próbek względem chwili wyzwolenia (umożliwia obserwację sygnału sprzed wyzwalania – *pre-trigger*).
5. **Procesor / DSP i wyświetlacz:** rekonstruuje przebieg (interpolacja $\sin x/x$ lub liniowa), wylicza pomiary automatyczne, analizę FFT i dekodowanie magistral (SPI, I2C, UART).

**Kluczowe parametry:** pasmo analogowe $(-3\text{ dB})$, maksymalna częstotliwość próbkowania $f_s$ (wymóg Nyquista–Shannona), głębokość pamięci (decyduje o utrzymaniu wysokiego $f_s$ przy długiej podstawie czasu), rozdzielczość pionowa (ENOB).

---

## 61. Paradygmaty programowania: strukturalny, obiektowy i funkcyjny

* **Strukturalny (imperatywny):** opiera się na sekwencyjnym wykonywaniu instrukcji modyfikujących stan pamięci (zmienne) z wykorzystaniem trzech podstawowych konstrukcji: sekwencji, wyboru (`if/switch`) i pętli (`for/while`), oraz dzieleniu programu na funkcje/podprogramy (bez instrukcji `goto`). *Przykłady:* C, Pascal.
* **Obiektowy (OOP):** organizuje program wokół **obiektów**, łączących dane (stan) z metodami (zachowaniem) operującymi na tych danych. Wykorzystuje abstrakcję, hermetyzację, dziedziczenie i polimorfizm. *Przykłady:* C++, Java, C#, Python.
* **Funkcyjny (deklaratywny):** traktuje obliczenia jako ewaluację **czystych funkcji** matematycznych (ten sam argument zawsze daje ten sam wynik, brak efektów ubocznych), promuje niemutowalność danych (*immutability*), rekurencję oraz funkcje wyższego rzędu (`map`, `filter`, `reduce`). *Przykłady:* Haskell, Erlang, Clojure (elementy także w nowoczesnym C++, Pythonie, JS, Rust).

---

## 62. Wzorce projektowe (w programowaniu) – dwa wybrane przykłady

**Wzorzec projektowy** to ogólny, sprawdzony i wielokrotnie używalny schemat rozwiązania powtarzającego się problemu projektowego w inżynierii oprogramowania (klasyfikacja GoF dzieli je na *kreacyjne*, *strukturalne* i *behawioralne*).

1. **Singleton (wzorzec kreacyjny):** gwarantuje, że dana klasa ma w aplikacji **dokładnie jedną instancję** oraz udostępnia globalny punkt dostępu do niej (prywatny konstruktor + statyczna metoda `getInstance()`). *Zastosowanie:* menedżer logowania (*logger*), współdzielona pula zasobów, obiekt reprezentujący konfigurację aplikacji lub unikatowy sterownik magistrali sprzętowej (np. jedyny kontroler wyświetlacza w systemie).
2. **Observer / Obserwator (wzorzec behawioralny):** definiuje zależność jeden-do-wielu między obiektami. Gdy obiekt obserwowany (*Subject*) zmienia swój stan, automatycznie powiadamia wszystkie zarejestrowane obiekty obserwujące (*Observers*), co zapewnia luźne powiązanie (*loose coupling*). *Zastosowanie:* obsługa zdarzeń w interfejsach graficznych (kliknięcie przycisku aktualizuje wiele komponentów) lub powiadamianie modułów aplikacji o nowym odczycie z czujnika / zmianie modelu w architekturze MVC.

---

## 63. Prawo Amdahla i jego konsekwencje dla obliczeń współbieżnych

**Prawo Amdahla** określa maksymalne teoretyczne przyspieszenie (*speedup*) $S$ wykonania zadania przy użyciu $N$ procesorów (rdzeni), gdy część programu $P$ ($0\le P\le 1$) można zrównoleglić, a część $(1-P)$ musi być wykonywana ściśle sekwencyjnie:

$$S(N)=\frac{1}{(1-P)+\frac{P}{N}}$$

W granicy dla nieskończonej liczby procesorów ($N\to\infty$):

$$S_{\max}=\frac{1}{1-P}$$

**Konsekwencje:**
* Nawet niewielka część sekwencyjna drastycznie ogranicza skalowalność. Przykładowo: jeśli tylko $10\%$ programu jest sekwencyjne ($P=0{,}9$), maksymalne przyspieszenie przy dowolnie dużej liczbie rdzeni nigdy nie przekroczy $10\times$!
* W praktyce dochodzą jeszcze narzuty synchronizacji, komunikacji między rdzeniami i dostępu do wspólnej pamięci, więc realne przyspieszenie jest jeszcze mniejsze. Projektowanie wydajnych systemów wielordzeniowych wymaga przede wszystkim minimalizacji sekcji krytycznych i sekwencyjnych.

---

## 64. Koncepcje programowania obiektowego: abstrakcja, hermetyzacja, dziedziczenie, polimorfizm

* **Abstrakcja:** wyodrębnienie kluczowych cech i zachowań modelowanego obiektu przy jednoczesnym ukryciu zbędnych szczegółów implementacyjnych (np. klasy abstrakcyjne, interfejsy – użytkownik korzysta z metody `send()`, nie wiedząc, jak działa protokół fizyczny).
* **Hermetyzacja (enkapsulacja):** grupowanie danych (pól) oraz metod w jednej klasie i kontrolowanie dostępu do wewnętrznego stanu (modyfikatory `private`/`protected`/`public`). Chroni spójność obiektu (walidacja w setterach) i ułatwia późniejszą zmianę implementacji bez psucia reszty kodu.
* **Dziedziczenie:** mechanizm tworzenia nowych klas (pochodnych) na bazie istniejących (bazowych), które przejmują ich atrybuty i metody oraz mogą je rozszerzać lub nadpisywać (relacja *jest-rodzajem*, ponowne użycie kodu).
* **Polimorfizm:** zdolność traktowania obiektów różnych klas pochodnych w jednolity sposób poprzez wspólny interfejs lub klasę bazową. *Polimorfizm dynamiczny* (późne wiązanie, metody wirtualne) wywołuje implementację właściwą dla rzeczywistego typu obiektu w czasie działania programu; *statyczny* obejmuje przeciążanie funkcji i szablony.

---

## 65. Podstawowe operacje na różnych typach kolekcji i ich złożoność obliczeniowa

*(Złożoności średnie w notacji dużego $O$ dla $n$ elementów; wartości w nawiasach oznaczają przypadek pesymistyczny).*

| Kolekcja / implementacja | Dostęp po indeksie | Wyszukiwanie po wartości/kluczu | Wstawianie / usuwanie na końcu | Wstawianie / usuwanie na początku lub w środku |
|---|---|---|---|---|
| **Tablica dynamiczna** (np. `std::vector`, `ArrayList`) | $O(1)$ | $O(n)$ (lub $O(\log n)$ dla posortowanej) | $O(1)$ zamortyzowane ($O(n)$ przy realokacji) | $O(n)$ (wymaga przesuwania elementów) |
| **Lista dwukierunkowa** (np. `std::list`, `LinkedList`) | $O(n)$ | $O(n)$ | $O(1)$ | $O(1)$ (jeśli mamy iterator/wskaźnik; samo dotarcie $O(n)$) |
| **Tablica haszująca** (`unordered_map`, `HashMap`, `HashSet`) | brak | $O(1)$ ($O(n)$ przy kolizjach) | $O(1)$ ($O(n)$ przy rehashingu) | $O(1)$ ($O(n)$ przy kolizjach) |
| **Zrównoważone drzewo BST** (`std::map`, `TreeMap` – np. RB-Tree) | brak | $O(\log n)$ | $O(\log n)$ | $O(\log n)$ (zachowuje porządek kluczy) |

*(Stosy LIFO i kolejki FIFO realizowane np. na tablicy cyklicznej lub liście oferują operacje `push`/`pop` w czasie $O(1)$).*

---

## 66. Wzorzec Model–Widok–Kontroler (MVC) w projektowaniu aplikacji z GUI

Wzorzec architektoniczny rozdzielający odpowiedzialności w aplikacji na trzy niezależne warstwy:

* **Model:** reprezentuje dane aplikacji, jej stan oraz logikę biznesową (np. dostęp do bazy danych, walidacja reguł domenowych). Nie wie nic o tym, jak dane będą wyświetlane.
* **Widok (View):** warstwa prezentacji – interfejs graficzny (GUI/HTML), który pobiera dane z Modelu i wizualizuje je użytkownikowi. Nie zawiera logiki biznesowej.
* **Kontroler (Controller):** odbiera zdarzenia/akcje użytkownika z Widoku (kliknięcia, żądania HTTP), interpretuje je, wywołuje odpowiednie modyfikacje w Modelu i decyduje o odświeżeniu lub wyborze Widoku.

**Zalety:** przejrzysta separacja warstw (rozwój równoległy przez projektantów UI i programistów backendu), łatwe testowanie jednostkowe logiki (Model niezależny od GUI), możliwość podłączenia wielu różnych widoków (np. tabela i wykres) do jednego modelu.

---

## 67. Wady, zalety i zastosowania formatów: CSV, XML, YAML, JSON, Markdown

| Format | Zalety | Wady | Zastosowania |
|---|---|---|---|
| **CSV** | Bardzo mały narzut, prostota, idealny do danych tabelarycznych | Brak natywnej hierarchii/zagnieżdżeń, brak typów danych i standardu kodowania/separatora | Eksport danych pomiarowych, arkusze kalkulacyjne, bazy danych |
| **XML** | Bogata walidacja schematów (XSD), atrybuty, przestrzenie nazw, komentarze | Duża rozwlekłość (ogromny narzut tagów), wolniejsze parsowanie | Usługi SOAP, dokumenty biurowe (DOCX/SVG), konfiguracje *enterprise* |
| **JSON** | Lekki, zwięzły, natywnie mapowany na obiekty w niemal każdym języku, typy danych | Brak komentarzy i dat, mniej czytelny przy bardzo głębokich konfiguracjach | API REST, komunikacja IoT/web, pliki konfiguracyjne |
| **YAML** | Wyjątkowo czytelny dla człowieka, komentarze, kotwice/aliasy | Wrażliwość na wcięcia (spacje), niejednoznaczności typów (np. *Norway problem*), wolniejsze parsowanie | Pliki konfiguracyjne DevOps/CI-CD (Docker, Kubernetes, Ansible) |
| **Markdown** | Bardzo prosta, lekka składnia, czytelny nawet w postaci surowego tekstu | Brak jednego ścisłego standardu dla rozszerzeń (tabele, wzory matematyczne), nie służy do danych strukturalnych | Dokumentacja techniczna (`README`), bazy wiedzy, notatki, generowanie stron/PDF |

---

## 68. Standard Unicode wraz z używanymi sposobami kodowania znaków

**Unicode** to międzynarodowy standard kodowania znaków dążący do objęcia wszystkich systemów pisma świata, symboli technicznych oraz emoji (ponad $1{,}1\text{ mln}$ możliwych pozycji). Każdemu znakowi przypisuje unikatowy **punkt kodowy** (*code point*), np. `U+0041` (`A`), `U+0104` (`Ą`). Unicode definiuje zbiór znaków, natomiast **UTF** (*Unicode Transformation Format*) określa sposób zapisu tych punktów jako ciągów bajtów:

* **UTF-8:** kodowanie o zmiennej długości ($1\text{–}4$ bajty na znak). W pełni wstecznie kompatybilne z 7-bitowym ASCII ($1$ bajt); polskie znaki zajmują $2$ bajty. Nie wymaga BOM (*Byte Order Mark*), brak problemu kolejności bajtów (*endianness*). Dominujący standard w internecie i systemach uniksowych.
* **UTF-16:** używa $2$ bajtów (dla planu BMP) lub $4$ bajtów (pary surogatów). Stosowane wewnętrznie m.in. w Windows, Javie, JavaScript/C#. Wymaga określenia kolejności bajtów (UTF-16LE / UTF-16BE).
* **UTF-32:** kodowanie o stałej długości $4$ bajtów na każdy znak. Proste indeksowanie znaków w $O(1)$, ale bardzo duże zużycie pamięci (rzadko używane do transmisji/zapisu plików).

---

## 69. Rodzaje interfejsów użytkownika we współczesnych systemach operacyjnych: wady i zalety

* **CLI (wiersz poleceń, np. Bash, PowerShell):** *Zalety:* błyskawiczna praca doświadczonych użytkowników, łatwa automatyzacja (skrypty), minimalne zużycie zasobów, idealne do zdalnej administracji (SSH). *Wady:* wysoki próg wejścia (wymaga znajomości poleceń i składni), słaba intuicyjność dla laików.
* **TUI (tekstowy interfejs pseudo-graficzny, np. `htop`, `mc`):** *Zalety:* lekki jak CLI, ale pozwala na nawigację menu/oknami w terminalu przez SSH. *Wady:* ograniczone możliwości graficzne i multimedialne.
* **GUI (graficzny interfejs użytkownika – WIMP: okna, ikony, menu, wskaźnik):** *Zalety:* bardzo intuicyjny i łatwy do opanowania, bogata wizualizacja danych i multimediów. *Wady:* większe zużycie pamięci/CPU, trudniejsza powtarzalna automatyzacja niż w CLI.
* **NUI (naturalny interfejs – dotyk, gesty, głos, AR/VR):** *Zalety:* naturalna obsługa urządzeń mobilnych, brak konieczności myszy/klawiatury (smartfony, samochody, dostępność). *Wady:* niższa precyzja niż mysz/klawiatura przy zaawansowanej edycji, wrażliwość na hałas/oświetlenie (głos/gesty), problemy z prywatnością.

---

## 70. Podstawowe elementy składowe mikrokontrolera oraz jego cechy

**Mikrokontroler (MCU)** to kompletny system mikrokomputerowy zintegrowany na jednym układzie scalonym (tzw. *single-chip computer*).

* **Elementy składowe:**
  * rdzeń procesora (**CPU**) wykonujący rozkazy,
  * nieulotna pamięć programu (**Flash**) oraz pamięć danych (**SRAM**, opcjonalnie **EEPROM**),
  * system taktowania (oscylator RC/kwarcowy, pętla **PLL**),
  * układy peryferyjne: porty **GPIO**, układy czasowo-licznikowe (**Timery/PWM**), interfejsy komunikacyjne (**UART, SPI, I2C, CAN, USB, Ethernet**), przetworniki analogowo-cyfrowe (**ADC**) i cyfrowo-analogowe (**DAC**), komparatory,
  * kontroler przerwań (np. **NVIC**), kontroler **DMA** (bezpośredni dostęp do pamięci bez obciążania CPU),
  * układy nadzorcze i zasilania: **Watchdog (WDT)**, układ resetu/Brown-Out Detector (**BOR**), regulatory napięcia, interfejs debugowania (**SWD/JTAG**).
* **Główne cechy:** wysoka integracja (małe wymiary i niski koszt całego urządzenia), niskie zużycie energii (tryby uśpienia *sleep/stop/standby*), determinizm czasowy (obsługa zdarzeń w czasie rzeczywistym), stosunkowo niewielkie zasoby pamięci i mocy obliczeniowej względem mikroprocesorów aplikacyjnych (MPU).

---

## 71. Tryby pracy układów czasowo-licznikowych (timerów) w mikrokontrolerach

* **Podstawowe zliczanie / podstawa czasu:** generowanie okresowych przerwań po przepełnieniu licznika.
* **Zliczanie zdarzeń zewnętrznych:** inkrementacja licznika na zboczach sygnału z pinu GPIO.
* **Input Capture (przechwytywanie wejścia):** zapis bieżącej wartości licznika do rejestru CCR przy pojawieniu się zbocza na wejściu (pomiar okresu, częstotliwości, szerokości impulsu).
* **Output Compare (porównywanie wyjściowe):** przełączenie pinu/przerwanie, gdy wartość licznika zrówna się z rejestrem porównania.
* **Tryb enkodera kwadraturowego:** sprzętowe dekodowanie kierunku i liczby kroków z kanałów A/B enkodera.
* **One-Pulse Mode:** wygenerowanie pojedynczego impulsu o zadanej szerokości i opóźnieniu.
* **PWM (Pulse Width Modulation) – omówienie przykładu:** timer zlicza impulsy zegara podzielonego przez **preskaler (`PSC`)** od $0$ do wartości w rejestrze okresu **`ARR`** (auto-reload). Wartość w rejestrze **`CCR`** określa punkt przełączenia stanu na wyjściu:
$$f_{\text{PWM}}=\frac{f_{\text{CLK}}}{(\text{PSC}+1)(\text{ARR}+1)},\qquad D\text{ (wypełnienie)}=\frac{\text{CCR}}{\text{ARR}+1}$$
  Umożliwia to regulację jasności LED, sterowanie prędkością silników DC/BLDC czy położeniem serwomechanizmów bez obciążania CPU.

---

## 72. Znaczenie metod minimalizacji funkcji boolowskich

Metody minimalizacji (algebraiczne, **tablice Karnaugha** dla małej liczby zmiennych, algorytmiczne **Quine'a–McCluskeya** i **Espresso** dla wielu zmiennych) przekształcają funkcję logiczną do postaci równoważnej o minimalnej liczbie termów (implikantów) i literałów (np. minimalna postać kanoniczna SOP/POS).

**Znaczenie inżynierskie:**
* mniejsza liczba bramek logicznych i wejść $\implies$ mniejsza powierzchnia układu scalonego (ASIC/FPGA) i niższy koszt,
* skrócenie ścieżek krytycznych (mniejsza liczba stopni bramek) $\implies$ mniejsze opóźnienia propagacji i wyższa maksymalna częstotliwość zegara,
* mniejsza liczba przełączanych pojemności $\implies$ niższy dynamiczny i statyczny pobór mocy,
* wyższa niezawodność i łatwiejsza weryfikacja/testowalność,
* *(uwaga: w układach asynchronicznych celowo dodaje się czasem nadmiarowe implikanty konsensusu, aby wyeliminować zjawisko hazardu)*.

---

## 73. Różnice w działaniu zatrzasków (latch) i przerzutników synchronicznych (flip-flop)

| Cecha | Zatrzask (*Latch*) | Przerzutnik synchroniczny (*Flip-Flop*) |
|---|---|---|
| **Sposób wyzwalania** | Wrażliwy na **poziom** sygnału zezwalającego/zegarowego (`EN`/`CLK` = 1 lub 0 – *level-triggered*) | Wrażliwy na **zbocze** sygnału zegarowego (narastające lub opadające – *edge-triggered*) |
| **Zachowanie podczas aktywnego zegara** | Przezroczysty (*transparent*) – każda zmiana wejścia natychmiast przenosi się na wyjście | Zamknięty przez cały okres poza krótkim oknem (*setup* / *hold*) wokół zbocza |
| **Budowa i zasoby** | Prostsza (np. 1 stopień – mniejsza powierzchnia w ASIC) | Bardziej złożona (np. struktura *Master–Slave* z dwóch zatrzasków) |
| **Zastosowanie i analiza czasowa** | W układach ASIC *high-speed* (pożyczanie czasu), częściej jednak traktowany jako błąd w syntezie FPGA (niezamierzony *latch* z niepełnego `if`/`case`) | Podstawowy element rejestrowy w projektowaniu synchronicznym (przewidywalna statyczna analiza czasowa STA, brak pętli wyścigów) |

---

## 74. Automat sekwencyjny synchroniczny: pojęcie oraz porównanie automatów Moore'a i Mealy'ego

**Automat skończony synchroniczny (FSM – Finite State Machine)** to model układu cyfrowego posiadający skończoną liczbę stanów wewnętrznych przechowywanych w rejestrze przerzutników synchronicznych. Przejście do kolejnego stanu następuje wyłącznie na aktywnym zboczu zegara na podstawie bieżącego stanu i sygnałów wejściowych.

| Cecha | Automat Moore'a | Automat Mealy'ego |
|---|---|---|
| **Zależność wyjść** | **Wyłącznie od bieżącego stanu** ($Y=g(S)$) | **Od bieżącego stanu i bieżących wejść** ($Y=g(S,X)$) |
| **Szybkość reakcji** | Reaguje na zmianę wejścia dopiero po następnym zboczu zegara (opóźnienie o 1 cykl) | Reaguje natychmiast po zmianie wejścia (w tym samym cyklu zegarowym) |
| **Liczba stanów** | Zwykle większa | Zwykle mniejsza (bardziej zwarty opis) |
| **Odporność na zakłócenia** | Bezpieczniejszy – zmiany wejść nie przenikają bezpośrednio jako zakłócenia (*glitche*) na wyjście | Podatny na przenikanie zakłóceń asynchronicznych z wejść na wyjście kombinacyjne |

---

## 75. Zjawisko hazardu w układach cyfrowych: istota i zagrożenia

**Hazard** to powstawanie krótkotrwałych, niepożądanych impulsów (szpilek / *glitchy*) na wyjściu układu kombinacyjnego w momencie przełączania sygnałów wejściowych. Wynika z **nierównych opóźnień propagacji** w różnych gałęziach układu (sygnał dociera różnymi ścieżkami w niejednakowym czasie).

* **Rodzaje hazardu:**
  * *statyczny (0 lub 1)* – wyjście powinno pozostać stałe ($0$ lub $1$), a chwilowo zmienia stan ($0\to 1\to 0$ lub $1\to 0\to 1$),
  * *dynamiczny* – wyjście powinno zmienić stan jednokrotnie, a oscyluje wielokrotnie (np. $0\to 1\to 0\to 1$).
* **Zagrożenia:** błędne ustawienie lub wyzerowanie przerzutników (szczególnie w układach asynchronicznych lub gdy wyjście kombinacyjne podawane jest na wejście zegarowe/asynchronicznego resetu), nieprawidłowe zliczanie w licznikach, zwiększony dynamiczny pobór mocy (niepotrzebne przeładowywanie pojemności) i emisja EMI.
* **Metody eliminacji:** w układach synchronicznych – rejestrowanie wyjść (hazard zanika przed nadejściem kolejnego zbocza zegara); w układach kombinacyjnych/asynchronicznych – dodawanie nadmiarowych implikantów logicznych (łączenie sąsiednich jedynek w tablicy Karnaugha).

---

## 76. Język opisu sprzętu HDL i jego rola w projektowaniu i weryfikacji

**HDL (Hardware Description Language, np. VHDL, Verilog, SystemVerilog)** służy do formalnego modelowania struktury i zachowania układów cyfrowych. W przeciwieństwie do języków programowania (C/Python) opisuje **rzeczywiste, współbieżnie działające połączenia i bloki sprzętowe**, a nie sekwencję instrukcji procesora.

**Rola na kolejnych etapach przepływu projektowego (*design flow*):**
1. **Specyfikacja i modelowanie behawioralne:** wysokopoziomowa symulacja algorytmu (często niesyntezowalna).
2. **Opis na poziomie RTL (*Register Transfer Level*):** kod syntezowalny opisujący przepływ danych między rejestrami.
3. **Weryfikacja funkcjonalna (symulacja):** pisanie środowisk testowych (*testbench* – niepodlegających syntezie), asercji i generacja bodźców w celu wykrycia błędów przed fizyczną realizacją.
4. **Synteza logiczna:** kompilator HDL tłumaczy kod RTL na sieć połączeń (*netlist*) bramek logicznych lub bloków FPGA (LUT, FF).
5. **Implementacja fizyczna (*Place & Route*):** rozmieszczenie i trasowanie połączeń oraz statyczna analiza czasowa (**STA**) i symulacja post-route uwzględniająca realne opóźnienia.

---

## 77. Bloki IP (Intellectual Property) w projektowaniu systemów SoC

**Blok IP (*IP core*)** to gotowy, zweryfikowany i wielokrotnie używalny moduł projektowy (stanowiący własność intelektualną dostawcy), realizujący złożoną funkcję w układzie scalonym lub FPGA (np. rdzenie procesorów ARM/RISC-V, kontrolery pamięci DDR, interfejsy USB/PCIe/Ethernet, przetworniki ADC, pętle PLL).

**Klasyfikacja bloków IP:**
* **Soft IP:** dostarczany jako syntezowalny kod źródłowy RTL (VHDL/Verilog). Największa elastyczność (niezależny od procesu technologicznego), ale trudniejsza gwarancja osiągów czasowych i mniejsza ochrona własności.
* **Firm IP:** zoptymalizowana *netlista* bramek dla konkretnej architektury/biblioteki (często z ograniczeniami rozmieszczenia). Kompromis między elastycznością a przewidywalnością.
* **Hard IP:** gotowy, zoptymalizowany fizyczny *layout* (maski GDSII) dla konkretnej fabryki i węzła technologicznego (np. $5\text{ nm}$). Dotyczy układów analogowych/RF, szybkich PHY i bloków krytycznych wydajnościowo.

**Znaczenie w SoC:** pozwala budować miliardowo-tranzystorowe systemy w rozsądnym czasie (krótszy *Time-to-Market*), znacząco obniża ryzyko projektowe oraz koszty weryfikacji.

---

## 78. Porównanie architektur Harvarda i von Neumanna oraz ich współczesna realizacja

| Cecha | Architektura von Neumanna | Architektura Harvarda |
|---|---|---|
| **Organizacja pamięci** | Jedna wspólna pamięć i jedna szyna dla instrukcji oraz danych | Oddzielne fizyczne pamięci i niezależne szyny dla instrukcji i danych |
| **Przepustowość** | **Wąskie gardło von Neumanna** – brak jednoczesnego pobrania rozkazu i dostępu do danych | Jednoczesny odczyt rozkazu i odczyt/zapis danych w jednym cyklu zegara |
| **Elastyczność i koszt** | Łatwe zarządzanie wolną pamięcią (kod może być traktowany jak dane – np. ładowanie programów), prostsze okablowanie | Wyższy koszt układów zewnętrznych, trudniejsze dynamiczne współdzielenie przestrzeni |

**Współczesna realizacja w CPU i SoC – zmodyfikowana architektura Harvarda (*Modified Harvard*):**
* Na zewnątrz (główna pamięć DRAM) i w **modelu programowym (ISA)** prezentuje zwykle **jednolitą przestrzeń adresową** jak von Neumann (łatwość ładowania programów i pracy systemów operacyjnych).
* Wewnątrz rdzenia procesora (blisko ALU) posiada **oddzielne pamięci podręczne pierwszego poziomu: I-cache (instrukcje) i D-cache (dane)** z niezależnymi szynami jak w architekturze Harvarda, co eliminuje wąskie gardło podczas pracy potokowej. *(W małych mikrokontrolerach np. AVR zachowana jest klasyczna rozdzielność Flash – program, SRAM – dane).*

---

## 79. Model programowy (ISA): porównanie architektur CISC i RISC

**ISA (*Instruction Set Architecture*)** to kontrakt między sprzętem a oprogramowaniem definiujący zestaw rozkazów, rejestry, tryby adresowania i typy danych widoczne dla programisty/kompilatora.

| Cecha | CISC (np. x86 / x86-64) | RISC (np. ARM, RISC-V, MIPS) |
|---|---|---|
| **Złożoność i długość rozkazów** | Rozbudowane rozkazy (często wykonujące złożone operacje wielocyklowe) o **zmiennej długości** | Proste, jednorodne rozkazy o **stałej długości** (np. 32 bity; ew. rozszerzenia 16-bit jak Thumb/C) |
| **Dostęp do pamięci** | Operacje arytmetyczne mogą operować bezpośrednio na pamięci (*register–memory*) | Model ***load–store*** (tylko dedykowane rozkazy `LDR`/`STR` dotykają pamięci, ALU działa wyłącznie na rejestrach) |
| **Rejestry i dekoder** | Mniej rejestrów ogólnych (historycznie), skomplikowany dekoder/mikrokod | Duża liczba rejestrów ogólnego przeznaczenia, prosty dekoder sprzętowy |
| **Potokowanie i kod** | Większa gęstość kodu (historycznie oszczędzało drogi RAM), trudniejsze potokowanie | Bardzo łatwe i wydajne potokowanie (*pipelining*), niższy pobór mocy i mniejsza powierzchnia rdzenia |

*Współczesna konwergencja:* procesory x86 sprzętowo rozbijają złożone rozkazy CISC na proste, stałej długości **mikrooperacje ($\mu$ops)** przypominające RISC, a architektury RISC (ARM/RISC-V) rozbudowują rozkazy o wektorowe rozszerzenia (NEON, SVE, RVV).

---

## 80. Systemy Internetu Rzeczy (IoT): architektura, wyzwania, technologie

* **Architektura warstwowa i elementy składowe:**
  1. **Warstwa percepcji (brzegowa):** węzły końcowe wyposażone w czujniki, aktuatory, mikrokontrolery *ultra-low-power* i źródło zasilania (bateria/harvester).
  2. **Warstwa komunikacyjna / sieciowa:** bramki (*gateways*) i protokoły transmisji (krótki zasięg: **BLE, Zigbee, Thread, Wi-Fi**; daleki zasięg/LPWAN: **LoRaWAN, NB-IoT, LTE-M**; warstwa aplikacji: lekkie protokoły **MQTT, CoAP**).
  3. **Warstwa przetwarzania (Edge / Cloud):** serwery chmurowe, bazy szeregów czasowych, potoki przetwarzania, analiza danych i modele ML (*Edge AI*).
  4. **Warstwa aplikacji:** dashboardy webowe/mobilne, alerty, automatyzacja i sterowanie.
* **Wyzwania projektowe i użytkowe:** ultra-niskie zużycie energii (lata pracy na baterii), **cyberbezpieczeństwo i prywatność** (szyfrowanie TLS/AES, bezpieczny rozruch *Secure Boot*, aktualizacje **OTA**), ogromna skalowalność (miliardy urządzeń), niezawodność łącza radiowego i interoperacyjność standardów.
* **Technologie umożliwiające rozwój:** tanie czujniki **MEMS**, zintegrowane układy SoC (MCU + radio w jednym chipie), sieci 5G/LPWAN, miniaturowe systemy operacyjne (Zephyr, FreeRTOS) oraz chmura obliczeniowa i *edge computing*.

---

## 81. Organizacja oprogramowania wbudowanego: nieskończona pętla + przerwania (Foreground–Background)

Popularny w prostych urządzeniach IoT model zwany **superloop**:
* **Zadania drugoplanowe (*background*):** nieskończona pętla `while(1)` w funkcji `main()` realizuje kolejno przetwarzanie danych, maszyny stanów, obsługę logiki komunikacji oraz usypia procesor (`WFI`), gdy nie ma pracy.
* **Zadania pierwszoplanowe (*foreground*):** procedury obsługi przerwań (**ISR**), które natychmiast wywłaszczają pętlę główną na sygnał sprzętowy (timer, odebrany bajt UART, przycisk/czujnik). ISR powinna być **maksymalnie krótka** – odczytuje rejestr, ustawia flagę `volatile` lub zapisuje dane do bufora kołowego i natychmiast wraca, zlecając ciężką obróbkę pętli głównej.

* **Zalety:** prostota i pełna przejrzystość, zerowy narzut pamięci RAM (jeden wspólny stos) i czasu CPU (brak harmonogramowania/przełączania kontekstu), deterministyczna i szybka reakcja przerwań.
* **Wady:** brak wywłaszczania między zadaniami tła (długa/blokująca operacja w jednym bloku opóźnia wszystkie pozostałe), trudna skalowalność i utrzymanie kodu przy integracji rozbudowanych stosów sieciowych (BLE/Wi-Fi/TLS/GUI).

---

## 82. System operacyjny czasu rzeczywistego (RTOS): wielozadaniowość, zalety, wady, ograniczenia

**RTOS (np. FreeRTOS, Zephyr, ThreadX)** gwarantuje deterministyczne spełnienie ograniczeń czasowych (*hard real-time* – przekroczenie terminu to awaria systemu; *soft real-time* – pogorszenie jakości).

* **Realizacja wielu zadań:** każde zadanie (*task/thread*) ma własny stos i priorytet. **Planista (*scheduler*) z wywłaszczaniem** (*preemptive priority-based*) uruchamia zawsze zadanie gotowe o najwyższym priorytecie (przełączanie kontekstu przez przerwanie systemowe np. `SysTick` lub zwolnienie zasobu). Do bezpiecznej komunikacji i synchronizacji między zadaniami (IPC) służą **kolejki, semafory, muteksy** (często z dziedziczeniem priorytetu) i grupy zdarzeń.
* **Zalety:** wysoka modularność kodu (łatwa praca zespołowa), natychmiastowa responsywność na zdarzenia krytyczne niezależnie od obciążenia zadań tła, wygodna integracja gotowych stosów sieciowych i bibliotek.
* **Wady i ograniczenia:** większe zużycie pamięci RAM (oddzielny stos dla każdego wątku + struktury jądra) oraz narzut czasowy na przełączanie kontekstu (*context switch*), ryzyko błędów współbieżności: **zakleszczenia (*deadlock*)**, **wyścigu danych (*race condition*)**, **inwersji priorytetów** oraz przepełnienia stosu.

---

## 83. Architektura ARM z uwzględnieniem podstawowych układów peryferyjnych

**ARM** to dominująca rodzina 32- i 64-bitowych architektur **RISC** projektowana i licencjonowana jako bloki IP. Dzieli się na profile: **Cortex-A** (aplikacyjne z MMU pod Linux/Android), **Cortex-R** (krytyczne systemy czasu rzeczywistego – automotive, dyski) oraz **Cortex-M** (mikrokontrolery, np. STM32).

**Na przykładzie rdzenia Cortex-M:**
* **Rdzeń i pamięć:** zmodyfikowana architektura Harvarda, potok (np. 3-stopniowy w M3/M4), zestaw instrukcji **Thumb/Thumb-2** (mieszane 16/32 bity dla dużej gęstości kodu), 16 rejestrów 32-bitowych (`R0–R12` ogólne, `R13=SP`, `R14=LR`, `R15=PC`), opcjonalna jednostka FPU i instrukcje DSP (M4F/M7/M33).
* **Kluczowe peryferia zintegrowane z rdzeniem:** **NVIC** (zagnieżdżony wektorowy kontroler przerwań o niskich opóźnieniach z mechanizmem *tail-chaining*), **SysTick** (timer systemowy pod RTOS), **MPU** (jednostka ochrony pamięci).
* **Szyny systemowe:** architektura AMBA (szybka **AHB/AXI** do pamięci i DMA oraz wolniejsza **APB** do rejestrów peryferii).
* **Peryferia układów zewnętrznych (SoC/MCU):** kontroler **DMA**, porty **GPIO**, **Timery/PWM**, przetworniki **ADC/DAC**, kontrolery **UART, SPI, I2C, CAN, USB, Ethernet**, moduły kryptograficzne i kontroler zasilania (tryby *Sleep/Stop/Standby*).

---

## 84. Wybrane języki programowania i środowiska dla systemów wbudowanych

* **Języki programowania:**
  * **C:** bezdyskusyjny standard branżowy. *Zalety:* bliski sprzętowi, pełna kontrola nad rejestrami/pamięcią, bardzo mały narzut i wysoka przenośność. *Wady:* brak wbudowanej ochrony przed wyciekami pamięci, przepełnieniem buforów i błędami wskaźników.
  * **C++ (współczesny):** *Zalety:* abstrakcje o zerowym koszcie (*zero-cost abstractions*), silniejsze typowanie, szablony, RAII. *Wady:* wymaga świadomego ograniczania cech (wyłączanie wyjątków, RTTI, ostrożność ze stertą).
  * **Rust:** *Zalety:* gwarancja bezpieczeństwa pamięci i współbieżności na etapie kompilacji bez *Garbage Collectora* (model *ownership/borrowing*). *Wady:* mniejszy ekosystem bibliotek dostawców niż C, bardziej stroma krzywa uczenia.
  * **MicroPython / CircuitPython:** *Zalety:* błyskawiczne prototypowanie. *Wady:* duże zużycie RAM/Flash, wolne działanie, brak ścisłego determinizmu czasowego.
  * **Assembler:** używany sporadycznie (kod startowy *startup*, krytyczne pętle DSP, przełączanie kontekstu RTOS).
* **Środowiska i narzędzia:** kompilatory (`arm-none-eabi-gcc`, Clang, kompilatory ARM/IAR), IDE (STM32CubeIDE, Keil MDK, IAR Embedded Workbench, **VS Code + PlatformIO / CMake**), debuggery sprzętowe (**J-Link, ST-Link**, OpenOCD, GDB).

---

## 85. Analiza operatorowa (Laplace'a) dla prostych obwodów pierwszego i drugiego rzędu

Jednostronna **transformata Laplace'a** przekształca równania różniczkowo-całkowe w dziedzinie czasu $t$ na łatwiejsze równania algebraiczne w dziedzinie zmiennej zespolonej $s=\sigma+j\omega$:

$$F(s)=\mathcal{L}\{f(t)\}=\int_{0^-}^{\infty}f(t)e^{-st}\,dt$$

**Modele elementów liniowych w dziedzinie $s$ (z warunkami początkowymi):**
* rezystor: $Z_R(s)=R$,
* cewka: $U_L(s)=sL\,I_L(s)-L\,i_L(0^-)$ (szeregowe źródło napięcia początkowego),
* kondensator: $U_C(s)=\frac{1}{sC}I_C(s)+\frac{u_C(0^-)}{s}$.

**Przykład obwodu I rzędu (szeregowy RC z pobudzeniem skokowym $U_0$, zerowy warunek $u_C(0^-)=0$):**
$$U_C(s)=\frac{\frac{1}{sC}}{R+\frac{1}{sC}}\cdot\frac{U_0}{s}=\frac{U_0}{s(1+sRC)}=\frac{U_0}{s}-\frac{U_0}{s+\frac{1}{RC}}$$
Transformata odwrotna daje:
$$u_C(t)=U_0\left(1-e^{-t/RC}\right)\cdot\mathbf{1}(t)$$

**Obwód II rzędu (np. szeregowy RLC, zerowe warunki początkowe):**
$$I(s)=\frac{U(s)}{R+sL+\frac{1}{sC}}=\frac{s\,U(s)}{L\left(s^2+\frac{R}{L}s+\frac{1}{LC}\right)}$$
Mianownik zawiera wielomian charakterystyczny drugiego stopnia – jego bieguny (rzeczywiste różne, podwójny rzeczywisty lub sprzężone zespolone) wyznaczają charakter odpowiedzi czasowej po rozkładzie na ułamki proste.

---

## 86. Języki opisu sprzętu VHDL i Verilog – porównanie

| Cecha | VHDL | Verilog (IEEE 1364) |
|---|---|---|
| **Geneza** | Powstał na zlecenie Departamentu Obrony USA (DoD), wzorowany na języku **Ada** | Powstał w branży komercyjnej (Gateway Design), składnia wzorowana na języku **C** |
| **Typowanie** | **Silnie typowany** (wymaga jawnych konwersji typów – np. `std_logic`, `unsigned`, `integer`) | **Słabo typowany** (łatwe, niejawne konwersje – szybsze pisanie, ale większe ryzyko ukrytych błędów szerokości bitów) |
| **Składnia** | Rozbudowana, rygorystyczna, rozdziela `entity` (interfejs) od `architecture` (wnętrze) | Zwięzła, krótszy kod (`module`), szybsza krzywa uczenia dla osób znających C |
| **Weryfikacja i rozwój** | Dobre wsparcie wielokrotnego użycia (*generyki*, konfiguracje); weryfikacja wspierana przez OSVVM/UVVM | W nowoczesnym wydaniu **SystemVerilog** stał się dominującym standardem weryfikacji (OOP, asercje SVA, losowanie z ograniczeniami, UVM) |
| **Popularność regionalna/branżowa** | Częstszy w Europie, lotnictwie, wojsku i systemach o wysokim rygorze niezawodności | Dominuje w USA, Azji oraz w branży ASIC/SoC |

---

## 87. Transformata Fouriera – definicja, obszary zastosowań

**Transformata Fouriera** przekształca sygnał z dziedziny czasu $t$ (lub przestrzeni) do dziedziny częstotliwości $f$ (lub $\omega=2\pi f$), rozkładając go na sumę (całkę) składowych harmonicznych (widmo amplitudowe $|X(f)|$ i fazowe $\arg X(f)$):

$$X(f)=\int_{-\infty}^{\infty}x(t)e^{-j2\pi ft}\,dt$$

Transformata odwrotna:

$$x(t)=\int_{-\infty}^{\infty}X(f)e^{j2\pi ft}\,df$$

*(W systemach cyfrowych stosuje się dyskretną transformatę Fouriera **DFT**, obliczaną szybkim algorytmem **FFT** o złożoności $O(N\log N)$).*

**Obszary zastosowań:**
* analiza widmowa sygnałów i wyznaczanie charakterystyk częstotliwościowych obwodów/filtrów,
* cyfrowe przetwarzanie sygnałów audio i mowy (usuwanie szumów, korekcja barwy, rozpoznawanie),
* telekomunikacja (modulacje, filtracja kanałów, **OFDM** w Wi-Fi / 4G / 5G),
* przetwarzanie obrazów i kompresja (filtrowanie 2D, pokrewna DCT w JPEG/MPEG),
* optyka (optyka Fouriera, dyfrakcja Fraunhofera), spektroskopia (FTIR), medycyna (rekonstrukcja obrazów MRI).

---

## 88. Układy I i II rzędu (RC, RL, RLC) i ich cechy

Rząd układu liniowego odpowiada liczbie niezależnych elementów magazynujących energię (cewek i kondensatorów), co przekłada się na rząd równania różniczkowego opisującego układ.

* **Układy I rzędu (RC, RL):** zawierają 1 niezależny element reaktywny.
  * Parametr kluczowy: **stała czasowa** $\tau=RC$ (lub $\tau=L/R$).
  * *Odpowiedź czasowa:* monotoniczna funkcja wykładnicza (ładowanie/rozładowywanie; po czasie $5\tau$ układ osiąga ok. $99{,}3\%$ stanu ustalonego).
  * *Charakterystyka częstotliwościowa:* nachylenie zbocza **$-20\text{ dB/dek}$** (lub $-6\text{ dB/okt}$) poza częstotliwością graniczną $f_g=\frac{1}{2\pi\tau}$, maksymalne przesunięcie fazy $\pm 90^\circ$. Brak zjawiska rezonansu.
* **Układy II rzędu (RLC):** zawierają 2 niezależne elementy magazynujące energię (wymiana energii między polem elektrycznym $C$ a magnetycznym $L$).
  * Parametry kluczowe: **pulsacja rezonansowa (drgań własnych)** $\omega_0=\frac{1}{\sqrt{LC}}$ oraz **współczynnik tłumienia** $\zeta$ (odwrotnie proporcjonalny do dobroci $Q$; np. dla szeregowego RLC: $\zeta=\frac{R}{2}\sqrt{\frac{C}{L}}=\frac{1}{2Q}$).
  * *Trzy przypadki odpowiedzi impulsowej/skokowej:*
    * $\zeta>1$ (**przetłumiony / aperiodyczny**): brak oscylacji, powolne ustalanie,
    * $\zeta=1$ (**krytycznie tłumiony**): najszybsze dojście do stanu ustalonego bez przeregulowań,
    * $0<\zeta<1$ (**niedotłumiony / oscylacyjny**): tłumione drgania harmoniczne z przeregulowaniem.
  * *Charakterystyka częstotliwościowa:* nachylenie **$-40\text{ dB/dek}$**, przesunięcie fazy do $\pm 180^\circ$, występowanie **rezonansu** (szeregowy: minimum impedancji równe $R$; równoległy: maksimum impedancji).

---

## 89. Twierdzenie Nyquista–Shannona i jego zastosowanie w próbkowaniu sygnałów

**Treść twierdzenia (Kotielnikowa–Nyquista–Shannona):** sygnał ciągły $x(t)$ o widmie ściśle ograniczonym do pasma $[0,f_{\max}]$ można **bezstratnie i jednoznacznie odtworzyć** z ciągu jego równomiernie rozłożonych próbek, jeżeli częstotliwość próbkowania $f_s$ spełnia warunek:

$$f_s>2f_{\max}$$

Połowa częstotliwości próbkowania $f_N=\frac{f_s}{2}$ nazywa się **częstotliwością Nyquista** (a minimalna wartość $2f_{\max}$ – tempem Nyquista).

* **Zjawisko aliasingu:** jeśli warunek nie jest spełniony ($f_s\le 2f_{\max}$), powielone w procesie próbkowania kopie widma sygnału nakładają się na siebie. Składowe o częstotliwości wyższej niż $f_N$ pojawiają się po odtworzeniu jako nieusuwalne fałszywe sygnały o niższych częstotliwościach.
* **Praktyczna realizacja:** przed przetwornikiem A/C zawsze umieszcza się analogowy **filtr antyaliasingowy** (dolnoprzepustowy wycinający częstotliwości powyżej $f_s/2$), a po przetworniku C/A – **filtr rekonstrukcyjny** (wygładzający). Z uwagi na skończoną stromość filtrów w praktyce stosuje się nadpróbkowanie (np. dla pasma audio $20\text{ kHz}$ standard CD używa $f_s=44{,}1\text{ kHz}$, a sprzęt studyjny $48/96\text{ kHz}$).
* **Zastosowania:** cyfrowe przetwarzanie sygnałów (DSP), akwizycja danych i oscyloskopy cyfrowe, systemy audio/wideo, radiokomunikacja cyfrowa i radia programowalne (SDR).