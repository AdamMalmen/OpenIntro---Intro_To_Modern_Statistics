# OLS-estimatorerna härledda steg för steg

Först med vanlig algebra och summationer, sedan med matriser. Samma exempel genom hela sidan. Varje gång en räkneregel används står det vilken, vad den säger och varför den får användas just där, med siffror från exemplet. Alla summor skrivs med explicita gränser, och ett eget avsnitt förklarar hur man läser dem.

**Färgkod:** gul = regel eller tankesätt, grön = resultat med siffror, röd = vanligt fel. "Visa svar" döljer facit till övningarna.

[Data](#data)[Summatecknet](#sigma)[Regler](#regler)[1. Summor](#s1)[2. Linjär algebra](#s2)[3. Sambandet](#sam)[Blad: linjär algebra ↗](https://claude.ai/artifact/8HbdFLiSXbDiZFa2b76aTt)

## Exemplet: lön, utbildning och erfarenhet

Fem personer. \\(y\\) = månadslön (tkr), \\(x_1\\) = utbildning (år), \\(x_2\\) = erfarenhet (år). Indexet \\(i\\) är personens nummer.

| i | \\(x_1\\) | \\(x_2\\) | \\(y\\) | \\(x_1-\\bar x_1\\) | \\(x_2-\\bar x_2\\) | \\(y-\\bar y\\) |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 9 | 2 | 24 | −4 | −3 | −6 |
| 2 | 12 | 8 | 33 | −1 | 3 | 3 |
| 3 | 12 | 4 | 28 | −1 | −1 | −2 |
| 4 | 15 | 6 | 31 | 2 | 1 | 1 |
| 5 | 17 | 5 | 34 | 4 | 0 | 4 |
| Σ | 65 | 25 | 150 | 0 | 0 | 0 |

Summationsindex \\(i\\) pekar ut personen (1–5) och \\(n=5\\). Medelvärden: \\(\\bar x_1=13,\\ \\bar x_2=5,\\ \\bar y=30\\), antal \\(n=5\\). I avsnitt 1 använder vi bara \\(x=x_1\\).

## Summatecknet Σ: vad som står över, under och bredvid

Nästan hela härledningen i avsnitt 1 består av summor. Ett summatecken är ingen magi: det är en **förkortning för en lång addition**. Läs det här avsnittet noga en gång, så blir resten lättare.

### Anatomin

$$\\sum\_{i=1}^{n}x_i$$

| Del | Var | Betydelse |
| --- | --- | --- |
| \\(\\sum\\) (sigma) | mitten | "addera alla termer som följer" |
| \\(i=1\\) | **under** tecknet | **indexvariabeln** \\(i\\) och dess **startvärde**: vi börjar med \\(i=1\\) |
| \\(n\\) | **över** tecknet | **slutvärdet**: sista värdet \\(i\\) får anta (här antalet personer, \\(n=5\\)) |
| \\(x_i\\) | **till höger** | **termen**: receptet som räknas ut en gång för varje \\(i\\), och sedan adderas |

Att läsa: "låt \\(i\\) gå från undre till övre gräns i steg om 1, räkna ut termen för varje \\(i\\), och addera alla." $$\\sum\_{i=1}^{n}x_i=x_1+x_2+\\dots+x_n,\\qquad\\text{med siffror: }\\sum\_{i=1}^{5}x_i=9+12+12+15+17=65$$ **Antal termer = övre gräns − undre gräns + 1.** Övre och undre gräns behöver inte vara 1 och \\(n\\): $$\\sum\_{i=2}^{4}x_i=x_2+x_3+x_4=12+12+15=39\\quad(4-2+1=3\\text{ termer})$$ $$\\sum\_{i=1}^{3}i^2=1^2+2^2+3^2=14\\quad(\\text{termen kan bero på }i\\text{ själv})$$ $$\\sum\_{i=3}^{5}7=7+7+7=21\\quad(\\text{3 termer, inte }n=5!)$$

### Indexvariabeln finns bara inuti summan

\\(i\\) är en hjälpvariabel, ett "löpande nummer" som bara lever inuti summan. Därför spelar namnet ingen roll: \\(\\sum\_{i=1}^{n}x_i=\\sum\_{j=1}^{n}x_j\\). Resultatet (65) innehåller inget \\(i\\) alls. Man kan inte använda \\(i\\) utanför summan, och inte "derivera efter \\(i\\)". När flera summor ligger i varandra måste de ha olika bokstäver.

### Räckvidd: vad hör till summan?

Summatecknet gäller termen direkt efter det, fram till nästa \\(+\\) eller \\(-\\) utanför parentes. Vill du summera ett helt uttryck, använd parentes: $$\\sum\_{i=1}^{5}x_i+3=65+3=68\\qquad\\text{men}\\qquad\\sum\_{i=1}^{5}(x_i+3)=65+5\\cdot3=80$$ Parentesen i \\((x_i+3)\\) gör att 3 läggs till i *varje* term, fem gånger. På samma sätt gäller \\(\\sum\_{i=1}^{n}(y_i-\\hat\\beta_0-\\hat\\beta_1x_i)\\) hela parentesen.

### Vad är en konstant sett från summan?

Det avgörande för alla räkneregler: **beror termen på \\(i\\) eller inte?**

| Uttryck | Beror på \\(i\\)? | Behandlas som |
| --- | --- | --- |
| \\(x_i,\\ y_i,\\ e_i\\) | ja | varierar, finns kvar inuti summan |
| \\(n\\) | nej | konstant (antalet personer, lika med övre gränsen) |
| \\(\\bar x,\\ \\bar y\\) | nej | konstant: medelvärdet räknas ut *en gång* av alla observationer och är sedan ett vanligt tal |
| \\(\\hat\\beta_0,\\ \\hat\\beta_1\\) | nej | konstanter: vi tänker oss att de är valda *före* summeringen |

Konstanter får tas ut ur summan (S1), och en konstant som summeras ensam läggs ihop lika många gånger som det finns termer (S3): $$\\sum\_{i=1}^{5}\\bar x\\,y_i=\\bar x\\sum\_{i=1}^{5}y_i=13\\cdot150=1950,\\qquad\\sum\_{i=1}^{5}\\bar x\\bar y=5\\cdot13\\cdot30=1950$$ (lika, eftersom \\(\\sum\_{i=1}^{n} y_i=n\\bar y\\)).

### Dela upp och slå ihop

Två summor kan slås ihop (S2) bara om de har **samma gränser**: $$\\sum\_{i=1}^{5}(x_i+y_i)=\\sum\_{i=1}^{5}x_i+\\sum\_{i=1}^{5}y_i=65+150=215$$ (kontroll: \\(33+45+40+46+51=215\\)). Ett intervall kan också delas (S0): $$\\sum\_{i=1}^{5}x_i=\\sum\_{i=1}^{2}x_i+\\sum\_{i=3}^{5}x_i=(9+12)+(12+15+17)=21+44=65$$

### Dubbelsummor

Två summatecken efter varandra: **den inre** (närmast termen) räknas först, för varje värde på den yttre. Med \\(A=\\begin{pmatrix}1&2&0\\\\3&1&2\\end{pmatrix}\\): $$\\sum\_{i=1}^{2}\\sum\_{j=1}^{3}a\_{ij}=\\underbrace{(1+2+0)}\_{i=1}+\\underbrace{(3+1+2)}\_{i=2}=3+6=9$$ Ordningen får bytas (kolumn för kolumn: \\((1+3)+(2+1)+(0+2)=9\\)). Dubbelsummor behövs i matrisavsnittet, för \\(\\beta'A\\beta\\) och matrisprodukter.

### Medelvärde, varians och kovarians med gränser

$$\\bar x=\\frac1n\\sum\_{i=1}^{n}x_i,\\qquad\\mathrm{Var}(x)=\\frac1n\\sum\_{i=1}^{n}(x_i-\\bar x)^2,\\qquad\\mathrm{Cov}(x,y)=\\frac1n\\sum\_{i=1}^{n}(x_i-\\bar x)(y_i-\\bar y)$$ Här är \\(n\\) både övre gräns och antalet termer, så \\(\\frac1n\\) är en vanlig medelvärdesdivision.

**Fem klassiska fel:**

- \\(\\sum\_{i=1}^{n} x_iy_i\\neq(\\sum\_{i=1}^{n} x_i)(\\sum\_{i=1}^{n} y_i)\\): \\(1991\\) mot \\(65\\cdot150=9750\\).
- \\(\\sum\_{i=1}^{n} x_i^2\\neq(\\sum\_{i=1}^{n} x_i)^2\\): \\(883\\) mot \\(65^2=4225\\).
- \\(\\sum\_{i=1}^{n}(x_i-\\bar x)^2=\\sum\_{i=1}^{n} x_i^2-n\\bar x^2\\), inte \\(-\\bar x^2\\): \\(883-5\\cdot169=38\\), medan det felaktiga ger \\(883-169=714\\).
- Glömma att \\(\\sum\_{i=1}^{n}c=nc\\), och att antalet termer styrs av gränserna.
- Skriva \\(i\\) utanför summan.

Övning: läs och räkna summorna

(a) \\(\\sum\_{i=1}^{5}y_i\\), (b) \\(\\sum\_{i=2}^{4}(y_i-\\bar y)\\), (c) \\(\\sum\_{i=1}^{5}(x_i-\\bar x)^2\\). (d) Skriv om \\(\\sum\_{i=1}^{n}(y_i-\\hat\\beta_0-\\hat\\beta_1x_i)\\) med bara \\(\\sum\_{i=1}^{n} y_i\\), \\(\\sum\_{i=1}^{n} x_i\\) och \\(n\\).

**Svar:** (a) \\(150\\). (b) \\(3+(-2)+1=2\\) (tre termer). (c) \\(16+1+1+4+16=38\\). (d) Dela med S2, ta ut konstanterna med S1, summera \\(\\hat\\beta_0\\) med S3: \\(\\sum\_{i=1}^{n}y_i-n\\hat\\beta_0-\\hat\\beta_1\\sum\_{i=1}^{n}x_i\\).

## Regelreferens

Här är alla regler samlade. I stegen längre ned hänvisas det till dem med kod (S1, D2 …), och regeln förklaras ändå på plats. Alla exempel använder tabellen ovan.

| Summor. Läs \\(\\sum\_{i=1}^{n}\\) som "addera termen för i = 1, 2, …, n". Se avsnittet om summatecknet ovan. Reglerna gäller med **samma gränser** överallt. |  |  |
| --- | --- | --- |
| S0 | \\(\\sum\_{i=1}^{n}f_i=\\sum\_{i=1}^{m}f_i+\\sum\_{i=m+1}^{n}f_i\\) | Intervallet kan delas upp. Ex: \\((9+12)+(12+15+17)=21+44=65\\). |
| S1 | \\(\\sum\_{i=1}^{n} a x_i=a\\sum\_{i=1}^{n} x_i\\) | Konstanten \\(a\\) har inget \\(i\\), så den får tas utanför. Ex: \\(\\sum\_{i=1}^{n} 2x_i=18+24+24+30+34=130=2\\cdot65\\). |
| S2 | \\(\\sum\_{i=1}^{n}(x_i+y_i)=\\sum\_{i=1}^{n} x_i+\\sum\_{i=1}^{n} y_i\\) | Addition kan ordnas om. Ex: \\((9+24)+(12+33)+\\dots=215=65+150\\). |
| S3 | \\(\\sum\_{i=1}^{n} c=n\\,c\\) | En konstant utan \\(i\\) läggs ihop lika många gånger som antalet termer (övre − undre gräns + 1). Ex: \\(\\sum\_{i=1}^{5}7=35=5\\cdot7\\), men \\(\\sum\_{i=3}^{5}7=21\\) (3 termer). |
| S4 | \\(\\sum\_{i=1}^{n} x_i=n\\bar x\\) | Definitionen \\(\\bar x=\\frac{\\sum\_{i=1}^{n} x_i}{n}\\) omskriven. Ex: \\(65=5\\cdot13\\). |
| S5 | \\(\\sum\_{i=1}^{n}(x_i-\\bar x)=0\\) | Bevis: \\(\\sum\_{i=1}^{n} x_i-\\sum\_{i=1}^{n}\\bar x=n\\bar x-n\\bar x=0\\) (S2, S4, S3). Ex: \\(-4-1-1+2+4=0\\). |
| S6 | \\(\\sum\_{i=1}^{n}(x_i-\\bar x)(y_i-\\bar y)=\\sum\_{i=1}^{n}x_iy_i-n\\bar x\\bar y\\) | Följd av S1–S5, bevisas i steg 8. Ex: \\(41=1991-5\\cdot13\\cdot30\\). |
| Derivata |  |  |
| D1 | \\(\\frac{d}{d\\beta}\\big\[u(\\beta)\\big\]^2=2u(\\beta)\\cdot u'(\\beta)\\) | Kedjeregeln: derivera det yttre (kvadraten) och multiplicera med derivatan av det inre. Ex: \\(\\frac{d}{dx}(3-2x)^2=2(3-2x)\\cdot(-2)\\). |
| D2 | derivatan av en summa = summan av derivatorna | Ex: \\(\\frac{d}{dx}(x^2+5x)=2x+5\\). Gäller även \\(\\sum\_{i=1}^{n}\\), som bara är en lång addition. |
| D3 | termer utan variabeln ger 0, och \\(\\frac{d}{d\\beta}(\\beta k)=k\\) | När vi deriverar efter \\(\\hat\\beta_1\\) är \\(y_i\\) och \\(\\hat\\beta_0\\) konstanter. Ex: \\(\\frac{\\partial}{\\partial\\hat\\beta_1}(y_i-\\hat\\beta_0-\\hat\\beta_1x_i)=-x_i\\). |
| Varians och kovarians. \\(\\mathrm{Var}(x)=\\frac1n\\sum\_{i=1}^{n}(x_i-\\bar x)^2\\), \\(\\mathrm{Cov}(x,y)=\\frac1n\\sum\_{i=1}^{n}(x_i-\\bar x)(y_i-\\bar y)\\). Ex: \\(\\mathrm{Var}(x_1)=\\frac{16+1+1+4+16}{5}=7{,}6\\). |  |  |
| V1 | \\(\\mathrm{Var}(ax)=a^2\\mathrm{Var}(x)\\) | Bevis: medelvärdet blir \\(a\\bar x\\), alla avvikelser blir \\(a(x_i-\\bar x)\\) och kvadreras till \\(a^2(\\cdot)^2\\). Ex: \\(\\mathrm{Var}(2x_1)=4\\cdot7{,}6=30{,}4\\). |
| V2 | \\(\\mathrm{Var}(x+c)=\\mathrm{Var}(x)\\) | Medelvärdet flyttas lika mycket som varje värde, så avvikelserna är oförändrade. |
| V3 | \\(\\mathrm{Cov}(ax,y)=a\\,\\mathrm{Cov}(x,y)\\) | Faktorn \\(a\\) sitter i varje avvikelse \\(a(x_i-\\bar x)\\) och bryts ut med S1. |
| V4 | \\(\\mathrm{Cov}(x+c,y)=\\mathrm{Cov}(x,y)\\) | Samma skäl som V2. |
| V5 | \\(\\mathrm{Cov}(x,x)=\\mathrm{Var}(x)\\) | Sätt \\(y=x\\) i definitionen. |
| Matriser. \\(A'\\) är transponatet (rader och kolumner byter plats). Förklaras från grunden i [bladet om linjär algebra ↗](https://claude.ai/artifact/8HbdFLiSXbDiZFa2b76aTt). |  |  |
| M1 | \\((A\\pm B)'=A'\\pm B'\\) | Transponera term för term. |
| M2 | \\((AB)'=B'A'\\) | Ordningen vänds. Måtten går ihop: \\((n\\times k)(k\\times m)\\) ger \\((m\\times k)(k\\times n)\\) efter transponering. Följd: \\((X'X)'=X'X\\), alltså är \\(X'X\\) symmetrisk. |
| M3 | en skalär (1×1) är sin egen transponat | Rad×kolumn ger ett tal, och ett tal ändras inte av att transponeras. |
| M4 | \\(\\frac{\\partial\\, \\beta'a}{\\partial\\beta}=a\\) | \\(\\beta'a=a_1\\beta_1+a_2\\beta_2+\\dots\\). Derivatan efter \\(\\beta_j\\) är \\(a_j\\), och staplade ger det vektorn \\(a\\). |
| M5 | \\(\\frac{\\partial\\, \\beta'A\\beta}{\\partial\\beta}=2A\\beta\\) om \\(A\\) är symmetrisk | Ex: \\(A=\\begin{pmatrix}2&1\\\\1&3\\end{pmatrix}\\). Då är \\(\\beta'A\\beta=2\\beta_1^2+2\\beta_1\\beta_2+3\\beta_2^2\\), med derivatorna \\((4\\beta_1+2\\beta_2,\\ 2\\beta_1+6\\beta_2)\\), vilket är precis \\(2A\\beta\\). |
| M6 | \\(\\begin{pmatrix}p&q\\\\r&s\\end{pmatrix}^{-1}=\\frac1{ps-qr}\\begin{pmatrix}s&-q\\\\-r&p\\end{pmatrix}\\) | Byt plats på diagonalen, byt tecken på övriga, dela med determinanten. Kontroll med exemplet \\(A\\) ovan: \\(A^{-1}=\\frac15\\begin{pmatrix}3&-1\\\\-1&2\\end{pmatrix}\\) och \\(A A^{-1}=I\\). |

## 1. Summametoden: en förklaringsvariabel

**Idén.** Vi vill ha den linje \\(\\hat y_i=\\hat\\beta_0+\\hat\\beta_1x_i\\) som passar punkterna bäst. Misstaget för person \\(i\\) är residualen \\(e_i=y_i-\\hat\\beta_0-\\hat\\beta_1x_i\\). Vi kvadrerar (så att plus och minus inte tar ut varandra) och adderar: $$SSR(\\hat\\beta_0,\\hat\\beta_1)=\\sum\_{i=1}^n (y_i-\\hat\\beta_0-\\hat\\beta_1x_i)^2$$ SSR är en funktion av två tal. Funktionen har sitt minimum där lutningen (derivatan) är noll i båda riktningarna, så vi deriverar efter \\(\\hat\\beta_0\\) och \\(\\hat\\beta_1\\) och sätter båda lika med 0.

### Intuitionen: prova tre linjer

Med utbildning som enda variabel kan vi pröva olika linjer \\(\\hat y_i=\\hat\\beta_0+\\hat\\beta_1x_i\\) och se hur stort SSR blir:

| Linje | Prognoser \\(\\hat y_i\\) | Residualer \\(e_i=y_i-\\hat y_i\\) | \\(SSR=\\sum\_{i=1}^{5}e_i^2\\) |
| --- | --- | --- | --- |
| A: \\(15+1\\cdot x\\) | 24, 27, 27, 30, 32 | 0, 6, 1, 1, 2 | \\(0+36+1+1+4=42\\) |
| B: \\(10+1{,}5\\cdot x\\) | 23,5; 28; 28; 32,5; 35,5 | 0,5; 5; 0; −1,5; −1,5 | \\(0{,}25+25+0+2{,}25+2{,}25=29{,}75\\) |
| C: \\(15{,}97+1{,}079\\cdot x\\) | 25,68; 28,92; 28,92; 32,16; 34,32 | −1,68; 4,08; −0,92; −1,16; −0,32 | \\(\\approx21{,}76\\) |

Linje C, som härleds nedan, har lägst SSR av alla möjliga linjer. **Varför kvadrera?** Utan kvadrat tar positiva och negativa fel ut varandra (+3 och −3 summerar till 0 fast linjen missar båda gångerna). Kvadraten gör alla fel positiva och straffar stora fel hårdare. **Varför derivera och sätta lika med noll?** Som en funktion av en koefficient är SSR en dalformad parabel, och botten är där lutningen är noll (som \\(f(x)=(x-3)^2+2\\) har minimum där \\(f'(x)=2(x-3)=0\\)). Med två koefficienter blir det en skål, och botten är där lutningen är noll i *båda* riktningarna.

**Receptet i fyra rader:** (1) derivera SSR efter \\(\\hat\\beta_0\\) och \\(\\hat\\beta_1\\), (2) sätt båda derivatorna lika med noll, (3) lös de två ekvationerna, (4) skriv svaret med avvikelser och Cov/Var.

### 1a. Derivera

1

**Derivera efter \\(\\hat\\beta_0\\).**

Vi deriverar summan term för term, och varje term är en kvadrat av något som innehåller \\(\\hat\\beta_0\\).

$$\\frac{\\partial SSR}{\\partial\\hat\\beta_0}=\\sum\_{i=1}^{n} 2(y_i-\\hat\\beta_0-\\hat\\beta_1x_i)\\cdot(-1)=-2\\sum\_{i=1}^{n}(y_i-\\hat\\beta_0-\\hat\\beta_1x_i)$$

**D2**: derivera varje term i summan för sig. **D1**: yttre funktion \\(u^2\\to2u\\), inre funktion \\(u=y_i-\\hat\\beta_0-\\hat\\beta_1x_i\\) har derivatan \\(-1\\) efter \\(\\hat\\beta_0\\) (**D3**: \\(y_i\\) och \\(\\hat\\beta_1x_i\\) är konstanter här). Faktorn \\(-2\\) är konstant och bryts ut med **S1**.

2

**Sätt lika med noll och dela upp.** Faktorn \\(-2\\) försvinner när vi dividerar: $$\\sum\_{i=1}^{n} y_i-\\sum\_{i=1}^{n}\\hat\\beta_0-\\sum\_{i=1}^{n}\\hat\\beta_1x_i=0\\ \\Rightarrow\\ \\sum\_{i=1}^{n} y_i-n\\hat\\beta_0-\\hat\\beta_1\\sum\_{i=1}^{n} x_i=0$$

**S2**: alla tre summor har samma gränser \\(i=1\\) till \\(n\\), så summan av en differens delas i tre. **S3**: \\(\\hat\\beta_0\\) beror inte på \\(i\\), så \\(\\sum\_{i=1}^{n}\\hat\\beta_0=\\hat\\beta_0+\\dots+\\hat\\beta_0\\) (\\(n\\) termer) \\(=n\\hat\\beta_0\\). **S1**: \\(\\hat\\beta_1\\) tas utanför i \\(\\sum\_{i=1}^{n}\\hat\\beta_1x_i=\\hat\\beta_1\\sum\_{i=1}^{n}x_i\\). Med siffror: \\(150-5\\hat\\beta_0-65\\hat\\beta_1=0\\).

3

**Lös ut \\(\\hat\\beta_0\\).** Dela med \\(n\\) och byt \\(\\sum\_{i=1}^{n} y_i/n\\) mot \\(\\bar y\\), \\(\\sum\_{i=1}^{n} x_i/n\\) mot \\(\\bar x\\): $$\\bar y-\\hat\\beta_0-\\hat\\beta_1\\bar x=0\\ \\Rightarrow\\ \\boxed{\\hat\\beta_0=\\bar y-\\hat\\beta_1\\bar x}$$

**S4**: \\(\\sum\_{i=1}^{n} x_i=n\\bar x\\), dvs. \\(\\frac{\\sum\_{i=1}^{n} x_i}{n}=\\bar x\\). Tolkning: linjen går alltid genom punkten \\((\\bar x,\\bar y)\\). Med siffror: \\(\\hat\\beta_0=30-13\\hat\\beta_1\\).

4

**Derivera efter \\(\\hat\\beta_1\\).** Samma metod, men den inre derivatan blir nu \\(-x_i\\) i stället för \\(-1\\): $$\\frac{\\partial SSR}{\\partial\\hat\\beta_1}=\\sum\_{i=1}^{n} 2(y_i-\\hat\\beta_0-\\hat\\beta_1x_i)\\cdot(-x_i)=-2\\sum\_{i=1}^{n} x_i(y_i-\\hat\\beta_0-\\hat\\beta_1x_i)$$

**D1, D2, D3**: \\(\\frac{\\partial}{\\partial\\hat\\beta_1}(-\\hat\\beta_1x_i)=-x_i\\), medan \\(y_i\\) och \\(\\hat\\beta_0\\) är konstanter och ger 0.

5

**Sätt lika med noll och multiplicera in \\(x_i\\).** $$\\sum\_{i=1}^{n} x_iy_i-\\hat\\beta_0\\sum\_{i=1}^{n} x_i-\\hat\\beta_1\\sum\_{i=1}^{n} x_i^2=0$$

**S2** delar upp summan, **S1** tar ut \\(\\hat\\beta_0\\) respektive \\(\\hat\\beta_1\\). Steg 2 och 5 kallas *normalekvationerna*: två ekvationer, två okända.

✓

**Kontroll med siffror: lös normalekvationerna direkt.** Med \\(n=5\\), \\(\\sum\_{i=1}^{n} x_i=65\\), \\(\\sum\_{i=1}^{n} y_i=150\\), \\(\\sum\_{i=1}^{n} x_i^2=883\\), \\(\\sum\_{i=1}^{n} x_iy_i=1991\\): $$150-5\\hat\\beta_0-65\\hat\\beta_1=0,\\qquad1991-65\\hat\\beta_0-883\\hat\\beta_1=0$$ Första ekvationen ger \\(\\hat\\beta_0=30-13\\hat\\beta_1\\). Insatt i andra: \\(1991-65(30-13\\hat\\beta_1)-883\\hat\\beta_1=0\\), dvs. \\(1991-1950+845\\hat\\beta_1-883\\hat\\beta_1=0\\), alltså \\(41-38\\hat\\beta_1=0\\) och \\(\\hat\\beta_1=\\tfrac{41}{38}\\). Det är exakt vad steg 6–7 ger i allmän form.

### 1b. Lös ekvationssystemet

6

**Sätt in \\(\\hat\\beta_0=\\bar y-\\hat\\beta_1\\bar x\\) i steg 5.** $$\\sum\_{i=1}^{n} x_iy_i-(\\bar y-\\hat\\beta_1\\bar x)\\sum\_{i=1}^{n} x_i-\\hat\\beta_1\\sum\_{i=1}^{n} x_i^2=0$$ Multiplicera in parentesen: $$\\sum\_{i=1}^{n} x_iy_i-\\bar y\\sum\_{i=1}^{n} x_i+\\hat\\beta_1\\bar x\\sum\_{i=1}^{n} x_i-\\hat\\beta_1\\sum\_{i=1}^{n} x_i^2=0$$ Byt \\(\\sum\_{i=1}^{n} x_i\\) mot \\(n\\bar x\\): $$\\sum\_{i=1}^{n} x_iy_i-n\\bar x\\bar y+\\hat\\beta_1n\\bar x^2-\\hat\\beta_1\\sum\_{i=1}^{n} x_i^2=0$$

**S4** två gånger: \\(\\bar y\\sum\_{i=1}^{n} x_i=\\bar y\\cdot n\\bar x\\) och \\(\\bar x\\sum\_{i=1}^{n} x_i=\\bar x\\cdot n\\bar x=n\\bar x^2\\).

7

**Flytta \\(\\hat\\beta_1\\)-termerna till ena sidan och dela.** $$\\sum\_{i=1}^{n} x_iy_i-n\\bar x\\bar y=\\hat\\beta_1\\Big(\\sum\_{i=1}^{n} x_i^2-n\\bar x^2\\Big)\\ \\Rightarrow\\ \\boxed{\\hat\\beta_1=\\frac{\\sum\_{i=1}^{n} x_iy_i-n\\bar x\\bar y}{\\sum\_{i=1}^{n} x_i^2-n\\bar x^2}}$$ Detta går redan att räkna med: \\(\\frac{1991-5\\cdot13\\cdot30}{883-5\\cdot13^2}=\\frac{41}{38}\\).

### 1c. Skriv om till avvikelser och Cov/Var

8

**Täljaren är en kovarians i förklädnad.** Multiplicera ut \\(\\sum\_{i=1}^{n}(x_i-\\bar x)(y_i-\\bar y)\\) term för term: $$\\sum\_{i=1}^{n}(x_i-\\bar x)(y_i-\\bar y)=\\sum\_{i=1}^{n} x_iy_i-\\bar y\\sum\_{i=1}^{n} x_i-\\bar x\\sum\_{i=1}^{n} y_i+\\sum\_{i=1}^{n}\\bar x\\bar y$$ $$=\\sum\_{i=1}^{n} x_iy_i-n\\bar x\\bar y-n\\bar x\\bar y+n\\bar x\\bar y=\\sum\_{i=1}^{n} x_iy_i-n\\bar x\\bar y$$

**S2, S1**: dela upp och ta ut konstanter (\\(\\bar y\\) och \\(\\bar x\\) är konstanter). **S4**: \\(\\sum\_{i=1}^{n} x_i=n\\bar x\\) och \\(\\sum\_{i=1}^{n} y_i=n\\bar y\\). **S3**: \\(\\sum\_{i=1}^{n}\\bar x\\bar y=n\\bar x\\bar y\\). Kontroll med siffror: \\(24+(-3)+2+2+16=41\\), samma som \\(1991-1950\\).

9

**Samma sak i nämnaren** (sätt \\(y_i=x_i\\)): \\(\\sum\_{i=1}^{n}(x_i-\\bar x)^2=\\sum\_{i=1}^{n} x_i^2-n\\bar x^2\\). Därmed $$\\hat\\beta_1=\\frac{\\sum\_{i=1}^{n}(x_i-\\bar x)(y_i-\\bar y)}{\\sum\_{i=1}^{n}(x_i-\\bar x)^2}$$

10

**Dela täljare och nämnare med \\(n\\).** $$\\boxed{\\hat\\beta_1=\\frac{\\frac1n\\sum\_{i=1}^{n}(x_i-\\bar x)(y_i-\\bar y)}{\\frac1n\\sum\_{i=1}^{n}(x_i-\\bar x)^2}=\\frac{\\mathrm{Cov}(x,y)}{\\mathrm{Var}(x)}}$$

**Definitionerna av Cov och Var** och **V5** (nämnaren är Cov(x,x) = Var(x)). Dividerar man med \\(n-1\\) i stället försvinner det också, eftersom samma faktor står i både täljare och nämnare.

### 1d. Vad V1–V4 betyder i praktiken

**Byte av enhet.** Mät utbildning i månader: \\(x'=12x\\). Då är $$\\hat\\beta_1'=\\frac{\\mathrm{Cov}(12x,y)}{\\mathrm{Var}(12x)}=\\frac{12\\,\\mathrm{Cov}(x,y)}{12^2\\,\\mathrm{Var}(x)}=\\frac{\\hat\\beta_1}{12}$$ Täljaren använder **V3** (faktorn 12 bryts ut), nämnaren **V1** (faktorn blir \\(12^2\\)). Rimligt: effekten per månad är en tolftedel av effekten per år.

**Flytta nollpunkten.** Mät utbildning som år över 9: \\(x'=x-9\\). Då gäller **V2** och **V4**, så \\(\\hat\\beta_1'=\\hat\\beta_1\\), men \\(\\hat\\beta_0'=\\bar y-\\hat\\beta_1(\\bar x-9)\\) ändras. Lutningen påverkas inte av var man placerar nollpunkten.

### 1e. Siffror

$$\\hat\\beta_1=\\frac{41}{38}\\approx1{,}079,\\qquad\\hat\\beta_0=30-1{,}079\\cdot13\\approx15{,}97$$

Tolkning: ett extra utbildningsår hör ihop med ca 1,08 tkr högre månadslön.

| i | \\(x_i\\) | \\(\\hat y_i\\) | \\(e_i\\) | \\(x_ie_i\\) | \\(e_i^2\\) |
| --- | --- | --- | --- | --- | --- |
| 1 | 9 | 25,68 | −1,68 | −15,16 | 2,84 |
| 2 | 12 | 28,92 | 4,08 | 48,95 | 16,64 |
| 3 | 12 | 28,92 | −0,92 | −11,05 | 0,85 |
| 4 | 15 | 32,16 | −1,16 | −17,37 | 1,34 |
| 5 | 17 | 34,32 | −0,32 | −5,37 | 0,10 |
| \\(\\sum\_{i=1}^{5}\\) |  |  | 0,00 | 0,00 | ≈21,76 |

Tabellen bekräftar villkoren: \\(\\sum\_{i=1}^{5}e_i=0\\) (steg 2) och \\(\\sum\_{i=1}^{5}x_ie_i=0\\) (steg 4). Kvadratsumman är \\(66-41^2/38\\approx21{,}76\\) (tabellens avrundade värden ger 21,77), där \\(66=\\sum\_{i=1}^{n}(y_i-\\bar y)^2\\). Förklaringsgraden blir \\(R^2=1-21{,}76/66\\approx0{,}67\\).

Är det ett minimum och inte ett maximum? Andraderivatan \\(\\partial^2SSR/\\partial\\hat\\beta_0^2=2n>0\\), och avsnitt 2 visar generellt att SSR är konvex.

## 2. Linjär algebra

### 2a. Från summor till matriser

Nytt med matriser? Öppna [bladet om linjär algebra ↗](https://claude.ai/artifact/8HbdFLiSXbDiZFa2b76aTt) bredvid.

**Idén.** I stället för att skriva \\(\\sum\_{i=1}^{n}\\) för varje ekvation staplar vi alla observationer i en vektor och en matris. Kolumn 1 i \\(X\\) är bara ettor (för konstanten \\(\\hat\\beta_0\\)), de övriga kolumnerna är variablerna. Raden för person \\(i\\) multiplicerad med \\(\\hat\\beta\\) ger exakt \\(\\hat\\beta_0+\\hat\\beta_1x\_{1i}+\\hat\\beta_2x\_{2i}\\). Med vårt exempel (\\(k=3\\) kolumner): $$y=\\begin{pmatrix}24\\\\33\\\\28\\\\31\\\\34\\end{pmatrix},\\quad X=\\begin{pmatrix}1&9&2\\\\1&12&8\\\\1&12&4\\\\1&15&6\\\\1&17&5\\end{pmatrix},\\quad\\bh=\\begin{pmatrix}\\bh_0\\\\\\bh_1\\\\\\bh_2\\end{pmatrix}$$ Residualvektorn är \\(e=y-X\\bh\\), och eftersom \\(e'e=e_1^2+\\dots+e_n^2\\) (rad × kolumn) är \\(SSR=e'e\\).

### Så blir summorna matrisprodukter

Skillnaden mellan **fria index** (pekar ut vilket element vi räknar ut) och **summationsindex** (försvinner när summan är räknad) gör matrisräkning begriplig:

- \\(e'e=\\sum\_{i=1}^{n}e_i^2\\): summan löper över raderna (personerna).
- \\((X'X)\_{jl}=\\sum\_{i=1}^{n}x\_{ij}x\_{il}\\): \\(j,l\\) är fria index och \\(i\\) summeras över alla \\(n\\) personer. T.ex. \\((X'X)\_{23}=\\sum\_{i=1}^{5}x\_{i2}x\_{i3}=9\\cdot2+12\\cdot8+12\\cdot4+15\\cdot6+17\\cdot5=337\\).
- \\((X'y)\_j=\\sum\_{i=1}^{n}x\_{ij}y_i\\): t.ex. \\((X'y)\_2=\\sum\_{i=1}^{5}x\_{i2}y_i=1991\\).
- Allmänt \\((AB)\_{ij}=\\sum\_{l=1}^{k}a\_{il}b\_{lj}\\): summan löper över det **inre måttet** \\(k\\), därför måste det vara lika i båda matriserna. Ex (blad, 2×3 · 3×2): \\((AB)\_{12}=\\sum\_{l=1}^{3}a\_{1l}b\_{l2}=1\\cdot0+2\\cdot1+0\\cdot3=2\\).

Tumregel: **summationsindexet är det som försvinner, de fria indexen är det som finns kvar.** I \\(\\beta'A\\beta=\\sum\_{j=1}^{k}\\sum\_{l=1}^{k}a\_{jl}\\beta_j\\beta_l\\) summeras både \\(j\\) och \\(l\\) över alla \\(k\\) koefficienter, och resultatet är ett tal.

### 2b. Härledningen

1

**Skriv ut \\(e'e\\).** $$SSR=(y-X\\bh)'(y-X\\bh)=(y'-\\bh'X')(y-X\\bh)=y'y-y'X\\bh-\\bh'X'y+\\bh'X'X\\bh$$

**M1**: transponatet av en differens är differensen av transponaten. **M2**: \\((X\\bh)'=\\bh'X'\\) (ordningen vänds). Sedan multipliceras parenteserna ut som vanligt, men utan att byta ordning på faktorerna.

2

**Slå ihop de två mittentermerna.** \\(y'X\\bh\\) är (1×n)(n×k)(k×1) = en 1×1-matris, alltså ett vanligt tal. Då gäller $$y'X\\bh=(y'X\\bh)'=\\bh'X'y\\quad\\Rightarrow\\quad SSR=y'y-2\\bh'X'y+\\bh'X'X\\bh$$

**M3**: ett tal är sin egen transponat. **M2**: \\((y'X\\bh)'=\\bh'X'y\\), samma vändregel som ovan.

3

**Derivera efter hela vektorn \\(\\bh\\).** Sätt \\(a=X'y\\) (en vektor) och \\(A=X'X\\). Termen \\(y'y\\) innehåller inte \\(\\bh\\) och ger 0. $$\\frac{\\partial SSR}{\\partial\\bh}=0-2X'y+2X'X\\bh$$

**M4** för \\(-2\\bh'a\\) (derivatan av \\(\\bh'a\\) är \\(a\\)). **M5** för \\(\\bh'A\\bh\\): \\(A=X'X\\) är symmetrisk eftersom \\((X'X)'=X'X\\) enligt **M2**, så derivatan är \\(2A\\bh\\). Varför M5 gäller visas med ett litet fall i regeltabellen (\\(2\\beta_1^2+2\\beta_1\\beta_2+3\\beta_2^2\\)). I allmänhet är \\(\\bh'A\\bh=\\sum\_{j=1}^{k}\\sum\_{l=1}^{k}a\_{jl}\\bh_j\\bh_l\\), och derivatan efter \\(\\bh_m\\) är \\(\\sum\_{l=1}^{k}a\_{ml}\\bh_l+\\sum\_{j=1}^{k}a\_{jm}\\bh_j=2\\sum\_{l=1}^{k}a\_{ml}\\bh_l\\) när \\(a\_{jm}=a\_{mj}\\). Det är rad \\(m\\) i \\(2A\\bh\\).

4

**Sätt lika med noll: normalekvationerna.** $$X'X\\bh=X'y$$ Skriv man ut raderna får man exakt summaekvationerna från avsnitt 1 (en rad per koefficient). Omskrivet: \\(X'(y-X\\bh)=X'e=0\\), dvs. residualerna är ortogonala (okorrelerade) mot varje kolumn i \\(X\\).

5

**Lös ut \\(\\bh\\).** Om kolumnerna i \\(X\\) är linjärt oberoende (ingen variabel är en exakt kombination av de andra) finns inversen \\((X'X)^{-1}\\), och vi multiplicerar båda sidor från vänster: $$\\boxed{\\bh=(X'X)^{-1}X'y}$$

6

**Är det ett minimum?** Andraderivatan (Hessianen) är \\(2X'X\\). För varje vektor \\(v\\) gäller $$v'X'Xv=(Xv)'(Xv)=\\|Xv\\|^2\\ge0$$

**M2**: \\((Xv)'=v'X'\\). Kvadratlängden av en vektor är aldrig negativ, och är positiv om \\(Xv\\ne0\\), vilket gäller vid linjärt oberoende kolumner. Därför är SSR konvex och stationära punkten ett minimum.

### 2c. En förklaringsvariabel: matriserna ger samma svar som summorna

7

Här är \\(X=(\\mathbf 1\\ \\ x)\\). Varje element i \\(X'X\\) och \\(X'y\\) är en summa: $$X'X=\\begin{pmatrix}n&\\sum\_{i=1}^{n} x_i\\\\\\sum\_{i=1}^{n} x_i&\\sum\_{i=1}^{n} x_i^2\\end{pmatrix},\\qquad X'y=\\begin{pmatrix}\\sum\_{i=1}^{n} y_i\\\\\\sum\_{i=1}^{n} x_iy_i\\end{pmatrix}$$ Determinanten är \\(n\\sum\_{i=1}^{n} x_i^2-(\\sum\_{i=1}^{n} x_i)^2=n\\big(\\sum\_{i=1}^{n} x_i^2-n\\bar x^2\\big)=nS\_{xx}\\) (S4). Inversen enligt **M6**: $$\\bh=\\frac1{nS\_{xx}}\\begin{pmatrix}\\sum\_{i=1}^{n} x_i^2&-\\sum\_{i=1}^{n} x_i\\\\-\\sum\_{i=1}^{n} x_i&n\\end{pmatrix}\\begin{pmatrix}\\sum\_{i=1}^{n} y_i\\\\\\sum\_{i=1}^{n} x_iy_i\\end{pmatrix}$$ Andra raden: \\(\\bh_1=\\dfrac{n\\sum\_{i=1}^{n} x_iy_i-\\sum\_{i=1}^{n} x_i\\sum\_{i=1}^{n} y_i}{nS\_{xx}}=\\dfrac{n\\,S\_{xy}}{nS\_{xx}}=\\dfrac{S\_{xy}}{S\_{xx}}\\), precis som i avsnitt 1.

Siffror: \\(X'X=\\begin{pmatrix}5&65\\\\65&883\\end{pmatrix}\\), \\(\\det=4415-4225=190\\), \\(X'y=\\begin{pmatrix}150\\\\1991\\end{pmatrix}\\).

$$\\bh_1=\\frac{-65\\cdot150+5\\cdot1991}{190}=\\frac{205}{190}\\approx1{,}079,\\qquad\\bh_0=\\frac{883\\cdot150-65\\cdot1991}{190}=\\frac{3035}{190}\\approx15{,}97$$

### 2d. Två förklaringsvariabler

Nu tar vi med erfarenhet. Matrisformeln \\(\\bh=(X'X)^{-1}X'y\\) är oförändrad, bara \\(X\\) har en kolumn till (den vi skrev upp i 2a). Räknar vi ut produkterna rad för rad får vi tal från tabellen:

$$X'X=\\begin{pmatrix}n&\\sum\_{i=1}^{n} x_1&\\sum\_{i=1}^{n} x_2\\\\\\sum\_{i=1}^{n} x_1&\\sum\_{i=1}^{n} x_1^2&\\sum\_{i=1}^{n} x_1x_2\\\\\\sum\_{i=1}^{n} x_2&\\sum\_{i=1}^{n} x_1x_2&\\sum\_{i=1}^{n} x_2^2\\end{pmatrix}=\\begin{pmatrix}5&65&25\\\\65&883&337\\\\25&337&145\\end{pmatrix},\\quad X'y=\\begin{pmatrix}150\\\\1991\\\\780\\end{pmatrix}$$

T.ex. \\(\\sum\_{i=1}^{n} x_1x_2=18+96+48+90+85=337\\).

En 3×3-invers är jobbig för hand. Men normalekvationerna \\(X'X\\bh=X'y\\) är tre vanliga ekvationer, och vi kan lösa dem som vi lärde oss, genom insättning:

8

**Rad 1 ger \\(\\bh_0\\).** $$5\\bh_0+65\\bh_1+25\\bh_2=150\\ \\Rightarrow\\ \\bh_0=30-13\\bh_1-5\\bh_2$$ (allmänt \\(\\bh_0=\\bar y-\\bar x_1\\bh_1-\\bar x_2\\bh_2\\), efter division med \\(n\\) och S4).

9

**Sätt in i rad 2 och rad 3.** $$65(30-13\\bh_1-5\\bh_2)+883\\bh_1+337\\bh_2=1991\\ \\Rightarrow\\ (883-845)\\bh_1+(337-325)\\bh_2=1991-1950$$ $$25(30-13\\bh_1-5\\bh_2)+337\\bh_1+145\\bh_2=780\\ \\Rightarrow\\ (337-325)\\bh_1+(145-125)\\bh_2=780-750$$

Siffrorna \\(883-845\\), \\(337-325\\) osv. är de **centrerade summorna**: \\(\\sum\_{i=1}^{n} x\_{1}^2-n\\bar x_1^2=38\\), \\(\\sum\_{i=1}^{n} x_1x_2-n\\bar x_1\\bar x_2=12\\), \\(\\sum\_{i=1}^{n} x_2^2-n\\bar x_2^2=20\\), samt \\(41\\) och \\(30\\) i högerleden. Samma identiteter som i steg 6–8 i avsnitt 1.

10

**Ett 2×2-system i matrisform.** Nu räcker **M6**: $$\\underbrace{\\begin{pmatrix}38&12\\\\12&20\\end{pmatrix}}\_{S}\\begin{pmatrix}\\bh_1\\\\\\bh_2\\end{pmatrix}=\\begin{pmatrix}41\\\\30\\end{pmatrix},\\qquad\\det S=38\\cdot20-12^2=616$$ $$\\begin{pmatrix}\\bh_1\\\\\\bh_2\\end{pmatrix}=\\frac1{616}\\begin{pmatrix}20&-12\\\\-12&38\\end{pmatrix}\\begin{pmatrix}41\\\\30\\end{pmatrix}=\\frac1{616}\\begin{pmatrix}460\\\\648\\end{pmatrix}\\approx\\begin{pmatrix}0{,}747\\\\1{,}052\\end{pmatrix}$$ Tillbaka i steg 8: \\(\\bh_0=30-13\\cdot0{,}747-5\\cdot1{,}052\\approx15{,}03\\).

Prognos för 16 års utbildning och 5 års erfarenhet: \\(15{,}03+0{,}747\\cdot16+1{,}052\\cdot5\\approx32{,}2\\) tkr.

Allmänt: \\(S=\\) matrisen av centrerade summor \\(=n\\cdot\\)(Var/Cov-matrisen för \\(x_1,x_2\\)). Så \\(\\bh\_{\\text{lutningar}}=\[\\mathrm{Var}(X_2)\]^{-1}\\mathrm{Cov}(X_2,y)\\), den flervariabla versionen av \\(\\mathrm{Cov}(x,y)/\\mathrm{Var}(x)\\).

## 3. Sambandet mellan metoderna

- **Samma ekvationer.** Summaderivatorna \\(\\sum\_{i=1}^{n} e_i=0\\), \\(\\sum\_{i=1}^{n} x\_{ji}e_i=0\\) är rad för rad matrisekvationen \\(X'e=0\\).
- **Samma svar.** Siffrorna i 1e och 2c är identiska: \\(\\hat\\beta_1=41/38\\), \\(\\hat\\beta_0\\approx15{,}97\\).
- **Varför 1,079 blev 0,747.** Regressera \\(x_2\\) på \\(x_1\\): lutningen är \\(\\delta=12/38\\approx0{,}316\\) (högutbildade har lite mer erfarenhet). Då gäller $$\\hat\\beta_1^{\\text{enkel}}=\\bh_1+\\bh_2\\,\\delta=0{,}747+1{,}052\\cdot0{,}316\\approx1{,}079\\ \\checkmark$$ Den enkla skattningen tar även med erfarenhetens effekt. Det kallas *utelämnad variabel-bias*.

Nästa steg: variansen \\(\\mathrm{Var}(\\bh)=\\sigma^2(X'X)^{-1}\\) (där V1 och M2 används igen) och Gauss–Markov-satsen.