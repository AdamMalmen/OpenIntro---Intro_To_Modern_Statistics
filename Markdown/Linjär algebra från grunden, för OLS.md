# Linjär algebra från grunden

Ett blad att ha öppet bredvid OLS-sidan. Allt som behövs för \\(X'X\\bh=X'y\\) byggs upp från noll: små exempel först, sedan större (3×3, 2×3 × 3×2 och vår egen 5×3-datamatris). Gula rutor = regler och tankesätt, röda = vanliga fel. Facit till övningar finns under "Visa svar".

[1 Vektorer, matriser](#d1)[2 + − ·tal](#d2)[3 Transponat](#d3)[4 Multiplikation](#d4)[5 Invers, ekvationer](#d5)[6 Derivering](#d6)[7 Oberoende, rang](#d7)[8 Karta](#d8)

## 1. Vektorer och matriser

**Skalär** = ett vanligt tal, t.ex. \\(5\\). **Vektor** = en kolumn (eller rad) av tal. Lönerna för våra fem personer är en vektor med fem element: $$y=\\begin{pmatrix}24\\\\33\\\\28\\\\31\\\\34\\end{pmatrix}\\qquad y_3=28\\ \\ (\\text{element nummer 3})$$ **Matris** = en tabell av tal ordnade i rader och kolumner. Vår datamatris \\(X\\): en rad per person, en kolumn per variabel. Första kolumnen är ettor (för konstanten), sedan utbildning och erfarenhet: $$X=\\begin{pmatrix}1&9&2\\\\1&12&8\\\\1&12&4\\\\1&15&6\\\\1&17&5\\end{pmatrix}$$

### Mått och index

En matris med \\(n\\) rader och \\(k\\) kolumner är \\(n\\times k\\) ("n gånger k", rader först). \\(X\\) är \\(5\\times3\\), \\(y\\) är \\(5\\times1\\). Elementet på **rad \\(i\\), kolumn \\(j\\)** skrivs \\(x\_{ij}\\). Ett mindre exempel där man lätt ser mönstret: $$A=\\begin{pmatrix}a\_{11}&a\_{12}&a\_{13}\\\\a\_{21}&a\_{22}&a\_{23}\\\\a\_{31}&a\_{32}&a\_{33}\\\\a\_{41}&a\_{42}&a\_{43}\\end{pmatrix}\\ (4\\times3),\\qquad\\text{t.ex. i }X:\\ x\_{32}=12,\\ x\_{23}=8,\\ x\_{51}=1$$ **Diagonalen** är elementen \\(a\_{11},a\_{22},\\dots\\) (uppe till vänster ned till höger).

Läs alltid ett mått som **rader × kolumner**. Nästan alla fel i matrisräkning är fel mått, så skriv gärna måtten under varje matris.

### Några särskilda matriser

| Namn | Exempel | Egenskap |
| --- | --- | --- |
| Kvadratisk | \\(\\begin{pmatrix}2&1&0\\\\1&3&1\\\\0&1&4\\end{pmatrix}\\) (3×3) | lika många rader som kolumner |
| Symmetrisk | samma matris | speglad över diagonalen: \\(a\_{ij}=a\_{ji}\\) |
| Diagonal | \\(\\begin{pmatrix}2&0&0\\\\0&3&0\\\\0&0&4\\end{pmatrix}\\) | nollor utanför diagonalen |
| Enhetsmatris \\(I\\) | \\(\\begin{pmatrix}1&0&0\\\\0&1&0\\\\0&0&1\\end{pmatrix}\\) | ettor på diagonalen; är matrisernas "tal 1" |
| Nollvektor | \\(\\begin{pmatrix}0\\\\0\\\\0\\end{pmatrix}\\) | skrivs \\(0\\) (alla element noll) |

Övning: vilka mått och vilka element?

Matrisen \\(M=\\begin{pmatrix}4&7\\\\1&0\\\\5&2\\\\3&9\\end{pmatrix}\\). Mått? Vad är \\(m\_{31}\\) och \\(m\_{42}\\)?

**Svar:** \\(4\\times2\\) (4 rader, 2 kolumner). \\(m\_{31}=5\\) (rad 3, kolumn 1), \\(m\_{42}=9\\).

## 2. Addition, subtraktion och multiplikation med tal

Matriser av **samma mått** adderas element för element. Är måtten olika går det inte. Ett tal multiplicerar varje element. $$\\begin{pmatrix}1&2&0\\\\3&1&2\\\\0&4&1\\end{pmatrix}+\\begin{pmatrix}2&0&1\\\\1&1&1\\\\3&0&2\\end{pmatrix}=\\begin{pmatrix}3&2&1\\\\4&2&3\\\\3&4&3\\end{pmatrix},\\qquad 3\\begin{pmatrix}1&2&0\\\\3&1&2\\\\0&4&1\\end{pmatrix}=\\begin{pmatrix}3&6&0\\\\9&3&6\\\\0&12&3\\end{pmatrix}$$ Subtraktion fungerar likadant (\\(A-B\\) = element minus element).

**Användning i OLS.** Residualvektorn \\(e=y-X\\bh\\) är en vektor minus en vektor, rad för rad. Med \\(X\\bh=(26,35,31,36,37)'\\) (se 4b) blir $$e=\\begin{pmatrix}24\\\\33\\\\28\\\\31\\\\34\\end{pmatrix}-\\begin{pmatrix}26\\\\35\\\\31\\\\36\\\\37\\end{pmatrix}=\\begin{pmatrix}-2\\\\-2\\\\-3\\\\-5\\\\-3\\end{pmatrix}$$ (för den gissade koefficientvektorn \\((15,1,1)'\\); OLS väljer den som gör \\(\\sum e_i^2\\) minst).

## 3. Transponat

\\(A'\\) fås genom att byta plats på rader och kolumner: rad 1 blir kolumn 1, rad 2 blir kolumn 2 osv. Elementet \\(a\_{ij}\\) hamnar på plats \\(ji\\), och måtten vänds: \\(n\\times k\\) blir \\(k\\times n\\). $$A=\\begin{pmatrix}1&2&3\\\\4&5&6\\end{pmatrix}\_{2\\times3}\\ \\Rightarrow\\ A'=\\begin{pmatrix}1&4\\\\2&5\\\\3&6\\end{pmatrix}\_{3\\times2}$$ Ett 3×3-exempel (diagonalen står kvar, resten speglas över den): $$B=\\begin{pmatrix}1&2&0\\\\3&1&2\\\\0&4&1\\end{pmatrix}\\Rightarrow B'=\\begin{pmatrix}1&3&0\\\\2&1&4\\\\0&2&1\\end{pmatrix}$$ En kolumnvektor blir en radvektor: \\(y'=(24\\ \\ 33\\ \\ 28\\ \\ 31\\ \\ 34)\\). Vår datamatris transponerad, som blir en \\(3\\times5\\): $$X'=\\begin{pmatrix}1&1&1&1&1\\\\9&12&12&15&17\\\\2&8&4&6&5\\end{pmatrix}$$ Rad 1 är fem ettor, rad 2 utbildningarna, rad 3 erfarenheterna: \\(X'\\) har *variablerna* som rader.

**Symmetrisk matris:** \\(A'=A\\). Exempel: \\(\\begin{pmatrix}2&1&0\\\\1&3&1\\\\0&1&4\\end{pmatrix}\\) (speglas till sig själv). \\(B\\) ovan är inte symmetrisk (\\(b\_{12}=2\\) men \\(b\_{21}=3\\)).

**Regler.** **M1:** \\((A+B)'=A'+B'\\) (transponera term för term). **M3:** en 1×1-matris är ett tal och ändras inte av transponering. **M2:** \\((AB)'=B'A'\\) visas med siffror i 4d.

## 4. Matrismultiplikation

### 4a. Rad × kolumn = ett tal

En radvektor gånger en kolumnvektor av samma längd: multiplicera elementen parvis och addera. $$(1\\ \\ 2\\ \\ 3\\ \\ 4)\\begin{pmatrix}4\\\\5\\\\6\\\\7\\end{pmatrix}=1\\cdot4+2\\cdot5+3\\cdot6+4\\cdot7=60$$ Mått: \\((1\\times4)(4\\times1)=1\\times1\\). En vektor gånger sig själv transponerad ger en kvadratsumma. Med utbildningens avvikelser från medelvärdet \\(a=(-4,-1,-1,2,4)'\\): $$a'a=(-4)^2+(-1)^2+(-1)^2+2^2+4^2=38$$ Det är \\(S\_{xx}\\) från OLS-sidan. På samma sätt är \\(e'e=\\sum e_i^2=SSR\\). Med residualerna ovan: \\(e'e=4+4+9+25+9=51\\).

### 4b. Matris × vektor

Varje rad i matrisen "rad × kolumn" med vektorn ger ett element i resultatet. Mått: \\((n\\times k)(k\\times1)=n\\times1\\). Först ett litet: $$\\begin{pmatrix}1&2&0\\\\3&1&2\\\\0&4&1\\end{pmatrix}\\begin{pmatrix}2\\\\1\\\\3\\end{pmatrix}=\\begin{pmatrix}1\\cdot2+2\\cdot1+0\\cdot3\\\\3\\cdot2+1\\cdot1+2\\cdot3\\\\0\\cdot2+4\\cdot1+1\\cdot3\\end{pmatrix}=\\begin{pmatrix}4\\\\13\\\\7\\end{pmatrix}$$ Nu vår \\(5\\times3\\)-matris med \\(\\bh=(15,1,1)'\\) (konstant 15, 1 tkr per utbildningsår, 1 tkr per erfarenhetsår): $$X\\bh=\\begin{pmatrix}1&9&2\\\\1&12&8\\\\1&12&4\\\\1&15&6\\\\1&17&5\\end{pmatrix}\\begin{pmatrix}15\\\\1\\\\1\\end{pmatrix}=\\begin{pmatrix}15+9+2\\\\15+12+8\\\\15+12+4\\\\15+15+6\\\\15+17+5\\end{pmatrix}=\\begin{pmatrix}26\\\\35\\\\31\\\\36\\\\37\\end{pmatrix}$$ Rad \\(i\\) blir \\(\\bh_0+\\bh_1x\_{1i}+\\bh_2x\_{2i}\\): regressionslinjens prognos för person \\(i\\). Därför skriver vi hela modellen som \\(y=X\\beta+u\\).

**Kolumnsynsätt.** Samma produkt kan läsas som en blandning av kolumnerna: \\(X\\bh=\\bh_0\\cdot(\\text{ettorna})+\\bh_1\\cdot(\\text{utbildning})+\\bh_2\\cdot(\\text{erfarenhet})\\). Bra att tänka på i avsnitt 7: om en kolumn är en blandning av de andra är kolumnerna *beroende*.

### 4c. Matris × matris

**Receptet:** elementet på plats \\((i,j)\\) i produkten = **rad \\(i\\)** i första matrisen × **kolumn \\(j\\)** i andra. Villkor: antalet *kolumner* i första = antalet *rader* i andra. Mått: \\((n\\times k)(k\\times m)=n\\times m\\) (de inre måtten tas bort).

**Ett fullt 3×3-exempel**, alla nio element: $$\\underbrace{\\begin{pmatrix}1&0&2\\\\0&1&1\\\\2&1&0\\end{pmatrix}}\_{A}\\underbrace{\\begin{pmatrix}1&1&0\\\\0&2&1\\\\1&0&1\\end{pmatrix}}\_{B}=\\begin{pmatrix}1\\cdot1+0\\cdot0+2\\cdot1&1\\cdot1+0\\cdot2+2\\cdot0&1\\cdot0+0\\cdot1+2\\cdot1\\\\0\\cdot1+1\\cdot0+1\\cdot1&0\\cdot1+1\\cdot2+1\\cdot0&0\\cdot0+1\\cdot1+1\\cdot1\\\\2\\cdot1+1\\cdot0+0\\cdot1&2\\cdot1+1\\cdot2+0\\cdot0&2\\cdot0+1\\cdot1+0\\cdot1\\end{pmatrix}=\\begin{pmatrix}3&1&2\\\\1&2&2\\\\2&4&1\\end{pmatrix}$$ Rad 1 i \\(A\\) × kolumn 1 i \\(B\\) ger elementet längst upp till vänster, rad 1 × kolumn 2 ger nästa osv.

**Vårt \\(X'X\\)** är \\((3\\times5)(5\\times3)=3\\times3\\). Varje element är en rad av \\(X'\\) (alltså en *variabel*) gånger en kolumn av \\(X\\) (samma eller annan variabel): $$(X'X)\_{11}=1\\cdot1+\\dots+1\\cdot1=5\\ (=n),\\qquad(X'X)\_{12}=1\\cdot9+1\\cdot12+1\\cdot12+1\\cdot15+1\\cdot17=65\\ (=\\textstyle\\sum x_1)$$ $$(X'X)\_{22}=9^2+12^2+12^2+15^2+17^2=883,\\qquad(X'X)\_{23}=9\\cdot2+12\\cdot8+12\\cdot4+15\\cdot6+17\\cdot5=337$$ $$(X'X)\_{33}=2^2+8^2+4^2+6^2+5^2=145,\\qquad(X'X)\_{13}=\\textstyle\\sum x_2=25$$ $$X'X=\\begin{pmatrix}5&65&25\\\\65&883&337\\\\25&337&145\\end{pmatrix}$$ Alla element är alltså summor (\\(n,\\ \\sum x_1,\\ \\sum x_1^2,\\dots\\)), och \\(X'X\\) samlar de summor som normalekvationerna behöver. Den är symmetrisk: (rad \\(i\\) av \\(X'\\))·(kolumn \\(j\\) av \\(X\\)) = (rad \\(j\\))·(kolumn \\(i\\)).

**\\(X'y\\)** är \\((3\\times5)(5\\times1)=3\\times1\\): $$X'y=\\begin{pmatrix}1\\cdot24+1\\cdot33+1\\cdot28+1\\cdot31+1\\cdot34\\\\9\\cdot24+12\\cdot33+12\\cdot28+15\\cdot31+17\\cdot34\\\\2\\cdot24+8\\cdot33+4\\cdot28+6\\cdot31+5\\cdot34\\end{pmatrix}=\\begin{pmatrix}150\\\\1991\\\\780\\end{pmatrix}$$

**Vanliga fel:** (1) multiplicera element för element (det är inte matrisprodukt); (2) glömma kolla att de inre måtten stämmer; (3) byta ordning, se 4d.

### 4d. Ordningen spelar roll, och transponat av en produkt

\\(AB\\ne BA\\) i allmänhet, ibland har de inte ens samma mått. Med \\(A=\\begin{pmatrix}1&2&0\\\\3&1&2\\end{pmatrix}\\) (2×3) och \\(B=\\begin{pmatrix}1&0\\\\2&1\\\\0&3\\end{pmatrix}\\) (3×2): $$AB=\\begin{pmatrix}1+4+0&0+2+0\\\\3+2+0&0+1+6\\end{pmatrix}=\\begin{pmatrix}5&2\\\\5&7\\end{pmatrix}\_{2\\times2},\\qquad BA=\\begin{pmatrix}1&2&0\\\\5&5&2\\\\9&3&6\\end{pmatrix}\_{3\\times3}$$ **M2: \\((AB)'=B'A'\\)** (ordningen vänds). Kontroll: \\((AB)'=\\begin{pmatrix}5&5\\\\2&7\\end{pmatrix}\\), och $$B'A'=\\begin{pmatrix}1&2&0\\\\0&1&3\\end{pmatrix}\\begin{pmatrix}1&3\\\\2&1\\\\0&2\\end{pmatrix}=\\begin{pmatrix}1+4+0&3+2+0\\\\0+2+0&0+1+6\\end{pmatrix}=\\begin{pmatrix}5&5\\\\2&7\\end{pmatrix}\\ \\checkmark$$ **Följder som används på OLS-sidan:** \\((X\\bh)'=\\bh'X'\\), och \\((X'X)'=X'(X')'=X'X\\), så \\(X'X\\) är alltid symmetrisk.

**Enhetsmatrisen:** \\(IA=AI=A\\). Den ändrar ingenting, precis som talet 1.

Övning: räkna ut

(a) \\(\\begin{pmatrix}1&2\\\\0&1\\end{pmatrix}\\begin{pmatrix}3\\\\4\\end{pmatrix}\\). (b) Går \\(\\begin{pmatrix}1&2&3\\end{pmatrix}\\begin{pmatrix}1&0\\\\2&1\\end{pmatrix}\\) att räkna ut?

**Svar:** (a) \\((1\\cdot3+2\\cdot4,\\ 0\\cdot3+1\\cdot4)'=(11,4)'\\). (b) Nej: 3 kolumner i första, men 2 rader i andra. Inre mått 3 ≠ 2.

## 5. Invers, determinant och ekvationssystem

### 5a. Varför inversen finns

Ekvationen \\(3x=12\\) löser vi med \\(x=3^{-1}\\cdot12=\\tfrac13\\cdot12=4\\). Talet \\(3^{-1}\\) har egenskapen \\(3^{-1}\\cdot3=1\\). Matrisversionen: för \\(A\\bh=c\\) letar vi en matris \\(A^{-1}\\) med \\(A^{-1}A=I\\). Då gäller $$A\\bh=c\\ \\Rightarrow\\ A^{-1}A\\bh=A^{-1}c\\ \\Rightarrow\\ I\\bh=A^{-1}c\\ \\Rightarrow\\ \\bh=A^{-1}c$$ (vi multiplicerar från vänster på båda sidor, eftersom ordningen spelar roll). Så fungerar \\(\\bh=(X'X)^{-1}X'y\\). Bara *kvadratiska* matriser kan ha invers.

### 5b. Ekvationssystem som matris

Systemet från OLS-sidan, \\(38\\bh_1+12\\bh_2=41\\) och \\(12\\bh_1+20\\bh_2=30\\), är produkten \\(S\\bh=s\\) med $$\\begin{pmatrix}38&12\\\\12&20\\end{pmatrix}\\begin{pmatrix}\\bh_1\\\\\\bh_2\\end{pmatrix}=\\begin{pmatrix}41\\\\30\\end{pmatrix}$$ (rad 1 × kolumn ger \\(38\\bh_1+12\\bh_2\\), rad 2 × kolumn ger \\(12\\bh_1+20\\bh_2\\)).

### 5c. Invers och determinant för 2×2 (regel M6)

$$\\begin{pmatrix}p&q\\\\r&s\\end{pmatrix}^{-1}=\\frac1{ps-qr}\\begin{pmatrix}s&-q\\\\-r&p\\end{pmatrix}$$ Talet \\(\\det=ps-qr\\) (huvuddiagonalen minus andra diagonalen) kallas **determinanten**. Receptet: byt plats på diagonalens element, byt tecken på de andra två, dela med determinanten. För \\(S\\): \\(\\det=38\\cdot20-12\\cdot12=616\\), och $$S^{-1}=\\frac1{616}\\begin{pmatrix}20&-12\\\\-12&38\\end{pmatrix}$$ **Kontroll** (\\(S^{-1}S\\) ska bli \\(I\\)): rad 1 × kolumn 1 = \\((20\\cdot38-12\\cdot12)/616=1\\); rad 1 × kolumn 2 = \\((20\\cdot12-12\\cdot20)/616=0\\). ✓

$$\\bh=S^{-1}s=\\frac1{616}\\begin{pmatrix}20&-12\\\\-12&38\\end{pmatrix}\\begin{pmatrix}41\\\\30\\end{pmatrix}=\\frac1{616}\\begin{pmatrix}820-360\\\\-492+1140\\end{pmatrix}=\\frac1{616}\\begin{pmatrix}460\\\\648\\end{pmatrix}\\approx\\begin{pmatrix}0{,}747\\\\1{,}052\\end{pmatrix}$$

**Determinant noll = ingen invers.** I \\(\\begin{pmatrix}1&2\\\\2&4\\end{pmatrix}\\) är rad 2 = 2 × rad 1, \\(\\det=4-4=0\\), och formeln skulle dividera med noll. Systemet \\(x+2y=3,\\ 2x+4y=6\\) säger samma sak två gånger och har oändligt många lösningar.

Övning: invertera

Invertera \\(\\begin{pmatrix}4&1\\\\2&3\\end{pmatrix}\\).

**Svar:** \\(\\det=12-2=10\\), inversen är \\(\\frac1{10}\\begin{pmatrix}3&-1\\\\-2&4\\end{pmatrix}\\). Kontroll rad 1 × kolumn 1: \\((4\\cdot3+1\\cdot(-2))/10=1\\).

### 5d. Större system: Gauss-eliminering på vår riktiga data

Formeln i 5c gäller bara 2×2. För större system använder man **radoperationer**: man får (1) byta plats på två ekvationer, (2) multiplicera en ekvation med ett tal ≠ 0, (3) addera en multipel av en ekvation till en annan. Lösningen ändras inte. Målet är trappstegsform. Skriv normalekvationerna \\(X'X\\bh=X'y\\) som en *utökad matris* (högerledet efter strecket): $$\\left(\\begin{array}{ccc|c}5&65&25&150\\\\65&883&337&1991\\\\25&337&145&780\\end{array}\\right)$$ **Steg 1:** dela rad 1 med 5: \\((1,\\ 13,\\ 5\\mid30)\\). **Steg 2:** rad 2 − 65·rad 1 och rad 3 − 25·rad 1 nollar första kolumnen: $$\\left(\\begin{array}{ccc|c}1&13&5&30\\\\0&38&12&41\\\\0&12&20&30\\end{array}\\right)\\qquad(883-845=38,\\ 337-325=12,\\ 1991-1950=41,\\ 145-125=20,\\ 780-750=30)$$ Siffrorna 38, 12, 20, 41, 30 är *centrerade summor*, och vi står kvar med ett 2×2-system för \\(\\bh_1,\\bh_2\\), precis \\(S\\bh=s\\) från 5b. **Steg 3:** lös det (som i 5c), \\(\\bh_1=460/616\\), \\(\\bh_2=648/616\\). **Steg 4:** baklänges i rad 1: \\(\\bh_0=30-13\\cdot0{,}747-5\\cdot1{,}052\\approx15{,}03\\).

### 5e. Determinant och invers för större matriser

**Determinanten av 3×3** räknas genom att expandera längs första raden: varje element gånger determinanten av 2×2-matrisen som blir kvar när elementets rad och kolumn tas bort, med växlande tecken \\(+,-,+\\). För \\(X'X\\): $$\\det\\begin{pmatrix}5&65&25\\\\65&883&337\\\\25&337&145\\end{pmatrix}=5\\begin{vmatrix}883&337\\\\337&145\\end{vmatrix}-65\\begin{vmatrix}65&337\\\\25&145\\end{vmatrix}+25\\begin{vmatrix}65&883\\\\25&337\\end{vmatrix}$$ $$=5(14466)-65(1000)+25(-170)=72330-65000-4250=3080\\neq0$$ Determinanten är inte noll, så \\((X'X)^{-1}\\) finns. (Tips: \\(3080=5\\cdot616=n\\cdot\\det S\\).)

**Invers med radoperationer (Gauss–Jordan).** Skriv \\((A\\mid I)\\) och räkna tills vänstra delen är \\(I\\). Då står \\(A^{-1}\\) till höger. Exempel \\(A=\\begin{pmatrix}2&1\\\\1&3\\end{pmatrix}\\): $$\\left(\\begin{array}{cc|cc}2&1&1&0\\\\1&3&0&1\\end{array}\\right)\\to\\left(\\begin{array}{cc|cc}1&0{,}5&0{,}5&0\\\\0&2{,}5&-0{,}5&1\\end{array}\\right)\\to\\left(\\begin{array}{cc|cc}1&0&0{,}6&-0{,}2\\\\0&1&-0{,}2&0{,}4\\end{array}\\right)$$ Alltså \\(A^{-1}=\\begin{pmatrix}0{,}6&-0{,}2\\\\-0{,}2&0{,}4\\end{pmatrix}=\\frac15\\begin{pmatrix}3&-1\\\\-1&2\\end{pmatrix}\\), samma som M6 ger. En **diagonal** matris inverteras enklast: ta inversen av varje diagonalelement, \\(\\mathrm{diag}(2,3,4)^{-1}=\\mathrm{diag}(\\tfrac12,\\tfrac13,\\tfrac14)\\). För stora matriser används dator, men idén är alltid densamma.

## 6. Derivera med vektorer, steg för steg

Vi ska derivera SSR efter hela koefficientvektorn. Det görs i små steg: vanlig derivata, flera variabler, sedan vektorer.

### 6a. Uppvärmning: en variabel

Regler: \\(\\frac{d}{dx}c=0\\), \\(\\frac{d}{dx}(ax)=a\\), \\(\\frac{d}{dx}(ax^2)=2ax\\), och kedjeregeln \\(\\frac{d}{dx}\[u(x)\]^2=2u(x)\\cdot u'(x)\\). Exempel: \\(f(x)=(x-3)^2+2\\) har \\(f'(x)=2(x-3)\\cdot1\\). **Minimum** hittas där lutningen är noll: \\(2(x-3)=0\\Rightarrow x=3\\).

### 6b. Flera variabler: partiell derivata

Om \\(f\\) beror på flera tal, \\(f(\\beta_1,\\beta_2)\\), deriverar man efter ett i taget och **behandlar de andra som konstanter** (som om de vore vanliga tal). Det kallas **partiell derivata** och skrivs \\(\\partial f/\\partial\\beta_1\\).

Exempel: \\(f(\\beta_1,\\beta_2)=3\\beta_1^2+2\\beta_1\\beta_2+\\beta_2^2+5\\beta_2\\).

Efter \\(\\beta_1\\): \\(3\\beta_1^2\\to6\\beta_1\\); \\(2\\beta_1\\beta_2\\to2\\beta_2\\) (\\(\\beta_2\\) är en konstant som står framför \\(\\beta_1\\)); \\(\\beta_2^2\\to0\\); \\(5\\beta_2\\to0\\). Alltså \\(\\dfrac{\\partial f}{\\partial\\beta_1}=6\\beta_1+2\\beta_2\\).

Efter \\(\\beta_2\\): \\(3\\beta_1^2\\to0\\); \\(2\\beta_1\\beta_2\\to2\\beta_1\\); \\(\\beta_2^2\\to2\\beta_2\\); \\(5\\beta_2\\to5\\). Alltså \\(\\dfrac{\\partial f}{\\partial\\beta_2}=2\\beta_1+2\\beta_2+5\\).

### 6c. Gradient: stapla de partiella derivatorna

**Gradienten** \\(\\dfrac{\\partial f}{\\partial\\beta}\\) är kolumnvektorn av alla partiella derivator: $$\\frac{\\partial f}{\\partial\\beta}=\\begin{pmatrix}\\partial f/\\partial\\beta_1\\\\\\partial f/\\partial\\beta_2\\end{pmatrix}=\\begin{pmatrix}6\\beta_1+2\\beta_2\\\\2\\beta_1+2\\beta_2+5\\end{pmatrix}$$ Gradienten pekar åt det håll där \\(f\\) växer snabbast. I ett minimum är lutningen noll *i alla riktningar*, så gradienten är nollvektorn: alla partiella derivator = 0 samtidigt. Det ger ett ekvationssystem, och det är just normalekvationerna i OLS.

Minimum \\(\\Rightarrow\\) gradient = \\(0\\) \\(\\Rightarrow\\) ekvationssystem \\(\\Rightarrow\\) lös med invers eller eliminering (avsnitt 5).

### 6d. M4: derivatan av \\(\\beta'a\\) (en linjär funktion)

Med \\(a=(2,5,-1)'\\) är $$\\beta'a=(\\beta_1\\ \\beta_2\\ \\beta_3)\\begin{pmatrix}2\\\\5\\\\-1\\end{pmatrix}=2\\beta_1+5\\beta_2-\\beta_3$$ Efter \\(\\beta_1\\): \\(2\\). Efter \\(\\beta_2\\): \\(5\\). Efter \\(\\beta_3\\): \\(-1\\). Staplat: \\((2,5,-1)'=a\\). **Allmänt:** \\(\\beta'a=a_1\\beta_1+\\dots+a_k\\beta_k\\), och derivatan efter \\(\\beta_m\\) är bara \\(a_m\\) (alla andra termer saknar \\(\\beta_m\\)). Alltså $$\\boxed{\\frac{\\partial(\\beta'a)}{\\partial\\beta}=a}$$ Samma sak som \\(\\frac{d}{dx}(ax)=a\\), fast med vektorer. Eftersom \\(\\beta'a=a'\\beta\\) (M3, ett tal) gäller det även för \\(a'\\beta\\).

### 6e. M5: derivatan av \\(\\beta'A\\beta\\) (en kvadratisk form)

**Steg 1, ett tal.** Om \\(\\beta\\) och \\(A\\) bara var tal vore \\(\\beta'A\\beta=A\\beta^2\\), med derivata \\(2A\\beta\\). Det är samma mönster i matrisform.

**Steg 2, 2×2.** Med \\(A=\\begin{pmatrix}2&1\\\\1&3\\end{pmatrix}\\): först \\(A\\beta=\\begin{pmatrix}2\\beta_1+\\beta_2\\\\\\beta_1+3\\beta_2\\end{pmatrix}\\), sedan $$\\beta'A\\beta=\\beta_1(2\\beta_1+\\beta_2)+\\beta_2(\\beta_1+3\\beta_2)=2\\beta_1^2+2\\beta_1\\beta_2+3\\beta_2^2$$ \\(\\partial/\\partial\\beta_1=4\\beta_1+2\\beta_2\\), \\(\\ \\partial/\\partial\\beta_2=2\\beta_1+6\\beta_2\\), som är precis \\(2A\\beta=\\begin{pmatrix}4\\beta_1+2\\beta_2\\\\2\\beta_1+6\\beta_2\\end{pmatrix}\\). ✓

**Steg 3, 3×3.** Med \\(A=\\begin{pmatrix}2&1&0\\\\1&3&1\\\\0&1&4\\end{pmatrix}\\) blir (diagonalelementen ger kvadrattermer, varje par utanför diagonalen \\(a\_{jk}\\) och \\(a\_{kj}\\) ger tillsammans \\(2a\_{jk}\\beta_j\\beta_k\\)): $$\\beta'A\\beta=2\\beta_1^2+3\\beta_2^2+4\\beta_3^2+2\\beta_1\\beta_2+2\\beta_2\\beta_3$$ $$\\frac{\\partial}{\\partial\\beta}=\\begin{pmatrix}4\\beta_1+2\\beta_2\\\\2\\beta_1+6\\beta_2+2\\beta_3\\\\2\\beta_2+8\\beta_3\\end{pmatrix}=2\\begin{pmatrix}2\\beta_1+\\beta_2\\\\\\beta_1+3\\beta_2+\\beta_3\\\\\\beta_2+4\\beta_3\\end{pmatrix}=2A\\beta\\ \\checkmark$$

**Steg 4, allmänt bevis.** Skriv \\(\\beta'A\\beta=\\sum_j\\sum_k a\_{jk}\\beta_j\\beta_k\\). Termen \\(\\beta_j\\beta_k\\) innehåller \\(\\beta_m\\) om \\(j=m\\) eller \\(k=m\\) (om båda, som \\(\\beta_m^2\\), räknas den två gånger av produktregeln). Därför är $$\\frac{\\partial}{\\partial\\beta_m}\\sum_j\\sum_ka\_{jk}\\beta_j\\beta_k=\\sum_ka\_{mk}\\beta_k+\\sum_ja\_{jm}\\beta_j$$ Om \\(A\\) är symmetrisk (\\(a\_{jm}=a\_{mj}\\)) är de två summorna lika, så resultatet är \\(2\\sum_ka\_{mk}\\beta_k=2(A\\beta)\_m\\), rad \\(m\\) i \\(2A\\beta\\). Alltså $$\\boxed{\\frac{\\partial(\\beta'A\\beta)}{\\partial\\beta}=2A\\beta\\quad(A\\text{ symmetrisk})}$$ Utan symmetri blir det \\((A+A')\\beta\\).

### 6f. Hela SSR, med riktiga tal

Härledningen på OLS-sidan gav \\(SSR=y'y-2\\beta'X'y+\\beta'X'X\\beta\\). Sätt in våra siffror (\\(y'y=24^2+33^2+28^2+31^2+34^2=4566\\)): $$SSR=4566-2(150\\beta_0+1991\\beta_1+780\\beta_2)+\\big(5\\beta_0^2+883\\beta_1^2+145\\beta_2^2+130\\beta_0\\beta_1+50\\beta_0\\beta_2+674\\beta_1\\beta_2\\big)$$ (kvadratformen: diagonalelementen en gång, varje par utanför diagonalen dubblerat: \\(2\\cdot65=130\\), \\(2\\cdot25=50\\), \\(2\\cdot337=674\\)). Derivera partiellt, precis som i 6b: $$\\frac{\\partial SSR}{\\partial\\beta_0}=-300+10\\beta_0+130\\beta_1+50\\beta_2$$ $$\\frac{\\partial SSR}{\\partial\\beta_1}=-3982+130\\beta_0+1766\\beta_1+674\\beta_2$$ $$\\frac{\\partial SSR}{\\partial\\beta_2}=-1560+50\\beta_0+674\\beta_1+290\\beta_2$$ Sätt alla tre lika med noll och dela med 2: $$5\\beta_0+65\\beta_1+25\\beta_2=150,\\quad65\\beta_0+883\\beta_1+337\\beta_2=1991,\\quad25\\beta_0+337\\beta_1+145\\beta_2=780$$ Det är exakt \\(X'X\\beta=X'y\\) med talen från 4c. Gradienten \\(-2X'y+2X'X\\beta\\) (M4 och M5) är alltså bara en kompakt skrivning av de tre derivatorna.

**Genväg med kedjeregeln.** Med \\(e=y-X\\beta\\) är \\(\\partial e/\\partial\\beta=-X\\), och SSR \\(=e'e\\) ger gradienten \\(2(-X)'e=-2X'e\\). Sätter man den lika med noll får man \\(X'e=0\\): residualerna är ortogonala mot varje kolumn.

### 6g. Minimum eller maximum? Andraderivatan

Andraderivatorna ordnas i en matris, **Hessianen**, med elementen \\(\\partial^2SSR/\\partial\\beta_j\\partial\\beta_k\\). Ur 6f: \\(\\partial^2/\\partial\\beta_0^2=10\\), \\(\\partial^2/\\partial\\beta_0\\partial\\beta_1=130\\), \\(\\partial^2/\\partial\\beta_1^2=1766\\) osv., alltså \\(2X'X\\). Ett minimum kräver att den är positivt definit. Det visas i avsnitt 7.

Övning: derivera

Beräkna gradienten av \\(f=\\beta_1^2+3\\beta_1\\beta_2+2\\beta_2^2\\), och skriv \\(f\\) som \\(\\beta'A\\beta\\).

**Svar:** \\(\\partial f/\\partial\\beta_1=2\\beta_1+3\\beta_2\\), \\(\\partial f/\\partial\\beta_2=3\\beta_1+4\\beta_2\\). Med \\(A=\\begin{pmatrix}1&1{,}5\\\\1{,}5&2\\end{pmatrix}\\) (symmetrisk, \\(a\_{12}+a\_{21}=3\\)) är \\(2A\\beta=(2\\beta_1+3\\beta_2,\\ 3\\beta_1+4\\beta_2)'\\). ✓

## 7. Linjärt oberoende, rang och varför \\(X'X\\) går att invertera

En kolumn är **linjärt beroende** av de andra om den kan skrivas som en blandning (en *linjärkombination*) av dem. Kolumnerna är **linjärt oberoende** om ingen kan det, dvs. om \\(Xv=0\\) bara gäller för \\(v=0\\). **Rang** = antalet linjärt oberoende kolumner. Vi vill ha full rang, \\(\\text{rang}(X)=k\\), vilket kräver \\(n\\ge k\\) (minst lika många observationer som koefficienter).

### 7a. Små exempel

Vektorerna \\(u=(1,2,3)'\\) och \\(w=(2,4,6)'\\) är beroende: \\(w=2u\\), så \\(2u-w=0\\). Ett 3×3-fall: $$C=\\begin{pmatrix}1&0&1\\\\0&1&1\\\\1&1&2\\end{pmatrix}:\\ \\text{kolumn 3}=\\text{kolumn 1}+\\text{kolumn 2},\\ \\text{så }Cv=0\\text{ för }v=(1,1,-1)'$$ Kontroll: \\(1\\cdot1+0\\cdot1+1\\cdot(-1)=0\\), \\(0+1-1=0\\), \\(1+1-2=0\\). Determinanten: \\(1(2-1)-0+1(0-1)=0\\). Radreduktion (rad 3 − rad 1 − rad 2) ger en nollrad, så rangen är 2, inte 3.

### 7b. Beroende kolumner i OLS

Lägg till en kolumn med erfarenhet i *månader*, \\(12x_2\\). Då är kolumn 4 = 12 × kolumn 3, och \\(Xv=0\\) för \\(v=(0,0,12,-1)'\\). Kolumnerna \\(x_2\\) och \\(12x_2\\) ger $$\\begin{pmatrix}\\sum x_2^2&\\sum12x_2^2\\\\\\sum12x_2^2&\\sum144x_2^2\\end{pmatrix}=\\begin{pmatrix}145&1740\\\\1740&20880\\end{pmatrix},\\quad\\det=145\\cdot20880-1740^2=0$$ Ingen invers finns och normalekvationerna saknar entydig lösning: regressionen kan inte avgöra om effekten tillhör "år" eller "månader". **Typfel:** två variabler som mäter samma sak, eller en dummy för varje kategori samtidigt som konstanten finns (dummyfällan: dummyvariablerna summerar till ettkolumnen). Och om \\(n

### 7c. Beviset: oberoende kolumner ⇒ \\(X'X\\) inverterbar

Anta \\(X'Xv=0\\). Multiplicera från vänster med \\(v'\\): \\(v'X'Xv=(Xv)'(Xv)=\\|Xv\\|^2=0\\) (M2, där \\(\\|\\cdot\\|^2\\) är kvadratsumman av elementen). En vektor med kvadratsumma 0 är nollvektorn, så \\(Xv=0\\). Oberoende kolumner ger då \\(v=0\\). Alltså har \\(X'Xv=0\\) bara den triviala lösningen, vilket är detsamma som \\(\\det(X'X)\\neq0\\), så \\((X'X)^{-1}\\) finns. Samma resonemang ger \\(v'X'Xv=\\|Xv\\|^2>0\\) för \\(v\\ne0\\): Hessianen \\(2X'X\\) är positivt definit, SSR har ett strikt minimum.

## 8. Karta: vilken regel används var på OLS-sidan

| Regel | Innebörd | Här |
| --- | --- | --- |
| M1 | \\((A\\pm B)'=A'\\pm B'\\) | 3 |
| M2 | \\((AB)'=B'A'\\), \\(X'X\\) symmetrisk | 4d |
| M3 | 1×1 är sin egen transponat | 3, 6d |
| M4 | \\(\\partial(\\beta'a)/\\partial\\beta=a\\) | 6d |
| M5 | \\(\\partial(\\beta'A\\beta)/\\partial\\beta=2A\\beta\\) | 6e |
| M6 | invers av 2×2 | 5c |
| Normalekvationer | gradient = 0 ger \\(X'X\\bh=X'y\\) | 6c, 6f |
| \\(X'X\\) inverterbar | linjärt oberoende kolumner | 7 |