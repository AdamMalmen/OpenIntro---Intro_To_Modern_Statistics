# Tre sätt en tredje variabel ställer till det

Du ser ett samband mellan X och Y. Men finns det en tredje variabel Z i närheten? Vad Z gör beror på *var den sitter* i orsakskedjan, och det avgör om du ska ta med den i din modell eller låta bli.

Pilarna nedan betyder “påverkar”. Under varje diagram kan du själv testa vad som händer i en regression, med data som simuleras direkt i din webbläsare. Sant effekt av X på Y är alltid känd, så du kan se när skattningen blir fel.

Modellen och två fakta vi behöver

Vi tänker oss att världen ser ut så här: \\\[ y=\\beta_0+\\beta_1x+\\beta_2z+u. \\\] Här är \\(\\beta_1\\) effekten av X på Y som vi är ute efter, och \\(u\\) är allt annat som påverkar Y. Regressionen ger rätt svar om \\(u\\) inte hänger ihop med \\(x\\) och \\(z\\).

**Fakta 1.** I en enkel regression av \\(y\\) på \\(x\\) är lutningen \\\[ \\hat\\beta=\\frac{\\operatorname{Cov}(x,y)}{\\operatorname{Var}(x)}. \\\] **Fakta 2.** “Hålla Z konstant” betyder att man först tar bort den del av \\(x\\) som \\(z\\) förklarar. Kalla det som blir kvar \\(\\tilde x\\). Lutningen på \\(x\\) i regressionen med både \\(x\\) och \\(z\\) är då \\\[ \\hat\\beta_1=\\frac{\\operatorname{Cov}(\\tilde x,y)}{\\operatorname{Var}(\\tilde x)}. \\\] Det här kallas Frisch–Waugh–Lovell-satsen (FWL). Beviset finns i rutan nedan.

Bevis av fakta 2 (FWL)

**Påstående.** Kör den långa regressionen av \\(y\\) på en konstant, \\(x\\) och \\(z\\): \\\[ y_i=\\hat\\beta_0+\\hat\\beta_1x_i+\\hat\\beta_2z_i+\\hat u_i. \\\] Kör också hjälpregressionen av \\(x\\) på en konstant och \\(z\\), och kalla dess residual \\(\\tilde x_i\\): \\\[ x_i=\\hat\\pi_0+\\hat\\pi_1z_i+\\tilde x_i. \\\] Då gäller \\\[ \\hat\\beta_1=\\frac{\\sum_i\\tilde x_i\\,y_i}{\\sum_i\\tilde x_i^{\\,2}}, \\\] förutsatt att \\(\\sum_i\\tilde x_i^{\\,2}>0\\), det vill säga att \\(x\\) inte är en exakt linjär funktion av \\(z\\).

**Steg 1: normalekvationerna.** OLS minimerar \\(\\sum_i\\hat u_i^{\\,2}\\) med \\(\\hat u_i=y_i-\\hat\\beta_0-\\hat\\beta_1x_i-\\hat\\beta_2z_i\\). Derivering med avseende på \\(\\hat\\beta_0\\), \\(\\hat\\beta_1\\) och \\(\\hat\\beta_2\\) och att sätta derivatorna lika med noll ger \\\[ \\sum_i\\hat u_i=0,\\qquad \\sum_i x_i\\hat u_i=0,\\qquad \\sum_i z_i\\hat u_i=0. \\\] Hjälpregressionen är också en OLS-regression med konstant, så på samma sätt gäller för dess residual \\\[ \\sum_i\\tilde x_i=0,\\qquad \\sum_i z_i\\tilde x_i=0. \\\]

**Steg 2: två följder.** Först, eftersom \\(x_i=\\hat\\pi_0+\\hat\\pi_1z_i+\\tilde x_i\\): \\\[ \\sum_i\\tilde x_ix_i=\\hat\\pi_0\\sum_i\\tilde x_i+\\hat\\pi_1\\sum_i z_i\\tilde x_i+\\sum_i\\tilde x_i^{\\,2}=\\sum_i\\tilde x_i^{\\,2}. \\\] Sedan, eftersom \\(\\tilde x_i=x_i-\\hat\\pi_0-\\hat\\pi_1z_i\\): \\\[ \\sum_i\\tilde x_i\\hat u_i=\\sum_i x_i\\hat u_i-\\hat\\pi_0\\sum_i\\hat u_i-\\hat\\pi_1\\sum_i z_i\\hat u_i=0. \\\]

**Steg 3: multiplicera den långa regressionen med \\(\\tilde x_i\\) och summera.** \\\[ \\sum_i\\tilde x_iy_i=\\hat\\beta_0\\underbrace{\\sum_i\\tilde x_i}\_{=0}+\\hat\\beta_1\\underbrace{\\sum_i\\tilde x_ix_i}\_{=\\sum_i\\tilde x_i^{\\,2}}+\\hat\\beta_2\\underbrace{\\sum_i\\tilde x_iz_i}\_{=0}+\\underbrace{\\sum_i\\tilde x_i\\hat u_i}\_{=0}=\\hat\\beta_1\\sum_i\\tilde x_i^{\\,2}. \\\]

**Steg 4: lös ut \\(\\hat\\beta_1\\).** Dela med \\(\\sum_i\\tilde x_i^{\\,2}\\): \\\[ \\hat\\beta_1=\\frac{\\sum_i\\tilde x_i\\,y_i}{\\sum_i\\tilde x_i^{\\,2}}.\\qquad\\square \\\]

**Koppling till kovarianser.** Eftersom \\(\\sum_i\\tilde x_i=0\\) är medelvärdet av \\(\\tilde x\\) noll. Då är \\(\\tfrac1n\\sum_i\\tilde x_iy_i=\\widehat{\\operatorname{Cov}}(\\tilde x,y)\\) och \\(\\tfrac1n\\sum_i\\tilde x_i^{\\,2}=\\widehat{\\operatorname{Var}}(\\tilde x)\\), så beviset ger precis formeln i fakta 2: \\(\\hat\\beta_1=\\widehat{\\operatorname{Cov}}(\\tilde x,y)/\\widehat{\\operatorname{Var}}(\\tilde x)\\).

**Om du vill rensa \\(y\\) också.** Låt \\(\\tilde y_i\\) vara residualen från regressionen av \\(y\\) på en konstant och \\(z\\), så att \\(\\tilde y_i=y_i-\\hat\\rho_0-\\hat\\rho_1z_i\\). Eftersom \\(\\sum\\tilde x_i=\\sum z_i\\tilde x_i=0\\) är \\(\\sum_i\\tilde x_i\\tilde y_i=\\sum_i\\tilde x_iy_i\\), och regressionen av \\(\\tilde y\\) på \\(\\tilde x\\) ger därför samma \\(\\hat\\beta_1\\).

Confounder · gemensam orsak

## Confounder: något som drar i båda

**Exempel:** Glassförsäljning (X) och båtolyckor (Y). Båda ökar när det är varmt (Z, temperatur). Glass orsakar inga olyckor, men eftersom de följs åt syns ett samband.

**Regel:** ta med Z. Då jämför du dagar med lika varmt väder, och sambandet försvinner.

[ ] Ta med temperatur (Z) i modellen

Visa matematiken

**Modell.** Temperatur \\(z\\) påverkar både glass och olyckor, men glass påverkar inte olyckor (\\(\\beta_1=0\\)): \\\[ x=\\gamma z+e_x,\\qquad y=\\beta_1x+\\beta_2z+e_y. \\\] **Utan Z.** Lutningen är \\(\\operatorname{Cov}(x,y)/\\operatorname{Var}(x)\\). Sätt in \\(y\\): \\\[ \\frac{\\operatorname{Cov}(x,y)}{\\operatorname{Var}(x)}=\\beta_1+\\beta_2\\,\\frac{\\operatorname{Cov}(x,z)}{\\operatorname{Var}(x)}. \\\] Med \\(\\gamma=\\beta_2=0{,}8\\) och varianser 1 är \\(\\operatorname{Cov}(x,z)=0{,}8\\) och \\(\\operatorname{Var}(x)=1{,}64\\), så skattningen blir \\(0{,}8\\cdot0{,}8/1{,}64\\approx0{,}39\\), trots att \\(\\beta_1=0\\).

**Med Z.** Den del av \\(x\\) som \\(z\\) inte förklarar är \\(\\tilde x=e_x\\). Den hänger inte ihop med \\(z\\) eller \\(e_y\\), så \\(\\operatorname{Cov}(\\tilde x,y)=\\beta_1\\operatorname{Var}(\\tilde x)\\), och enligt fakta 2 blir skattningen \\(\\beta_1\\), alltså rätt.

Mediator · mekanism

## Mediator: vägen som effekten tar

**Exempel:** Motion (X) ger bättre hälsa (Y), för att motion först sänker blodtrycket (Z). Blodtrycket är en del av *hur* motion verkar. Motion hjälper också på andra sätt, så en del av effekten går direkt från X till Y.

**Regel:** det beror på frågan. Vill du veta den totala effekten av motion, ta *inte* med blodtrycket, för då suddar du ut det du söker. Vill du veta vad motion gör utöver blodtrycket, ta med det.

[ ] Ta med blodtryck (Z) i modellen

Visa matematiken

**Modell.** Motion \\(x\\) påverkar blodtryck \\(z\\), som påverkar hälsa \\(y\\), och motion har också en direkt effekt: \\\[ z=a\\,x+e_z,\\qquad y=c'x+b\\,z+e_y,\\qquad a=b=0{,}8,\\; c'=0{,}4. \\\] Sätt in \\(z\\) i \\(y\\): \\\[ y=(c'+ab)\\,x+\\text{(felterm)}. \\\] *Totaleffekten* är \\(c=c'+ab=0{,}4+0{,}64=1{,}04\\). Delen \\(ab\\) är den indirekta effekten via blodtrycket.

**Vad regressionerna skattar.** Utan Z får du totaleffekten \\(c\\). Med Z får du den direkta effekten \\(c'\\). Skillnaden mellan dem är den indirekta effekten: \\\[ \\hat c-\\hat c'=\\hat a\\,\\hat b. \\\] Det stämmer exakt i OLS, inte bara i genomsnitt.

**Varning.** Att \\(\\hat c'\\) är den direkta effekten förutsätter att inget oobserverat påverkar både \\(z\\) och \\(y\\). Annars blir \\(\\hat c'\\) skev, även om X är slumpmässigt tilldelad. Z är då en *bad control*.

Collider · gemensam konsekvens

## Collider: något som båda leder till

**Exempel:** Flit (X) ger bättre provresultat (Y). Både flit och bra resultat ökar chansen att få stipendium (Z). Tittar du bara på stipendiater ser sambandet svagare ut, eller till och med omvänt: den som fick stipendium trots dåligt resultat måste ha varit mycket flitig.

**Regel:** ta *inte* med Z, och välj inte ut data efter Z. Det förvränger sambandet mellan X och Y.

[ ] Ta med “fick stipendium” (Z) i modellen

Visa matematiken

**Modell.** Flit \\(x\\) påverkar provresultat \\(y\\), och båda påverkar stipendium \\(z\\): \\\[ y=\\beta_1x+e,\\qquad z=x+y+u,\\qquad \\beta_1=0{,}5. \\\] Med varianser \\(\\operatorname{Var}(x)=1\\), \\(\\operatorname{Var}(e)=1\\), \\(\\operatorname{Var}(u)=0{,}25\\) får vi \\(\\operatorname{Var}(z)=3{,}5\\), \\(\\operatorname{Cov}(x,z)=1{,}5\\), \\(\\operatorname{Cov}(y,z)=1{,}75\\).

**Utan Z:** \\(\\operatorname{Cov}(x,y)/\\operatorname{Var}(x)=0{,}5\\), alltså rätt.

**Med Z.** Fakta 2 ger (täljare och nämnare med \\(z\\) borträknat): \\\[ \\hat\\beta_1=\\frac{\\operatorname{Cov}(x,y)-\\dfrac{\\operatorname{Cov}(x,z)\\operatorname{Cov}(y,z)}{\\operatorname{Var}(z)}}{\\operatorname{Var}(x)-\\dfrac{\\operatorname{Cov}(x,z)^2}{\\operatorname{Var}(z)}}=\\frac{0{,}5-0{,}75}{1-0{,}643}\\approx-0{,}70. \\\] Intuition: om \\(z\\) hålls fast och \\(x\\) är högre, måste \\(y\\) vara lägre för att summan \\(x+y\\) ska bli densamma. Det skapar ett negativt samband som bara kommer från att vi jämför likadana \\(z\\).

## Och OVB, var kommer den in?

**Omitted variable bias** (OVB) är det som händer i en regression när du utelämnar en variabel som borde varit med. Det är alltså *följden*, medan confounder är *orsaken* till att den kan uppstå.

Skevheten är effekten av den utelämnade variabeln på Y, gånger hur starkt den hänger ihop med X:

`skevhet = (effekt av Z på Y) × (hur mycket Z ändras när X ändras)`

Testa i confounder-rutan ovan: bocka ur temperatur, så ser du skevheten växa. Här är den just nu:

Skillnaden mellan skattningen utan och med Z. Med Z i modellen är den noll.

**Härledning.** Sann modell: \\(y=\\beta_0+\\beta_1x+\\beta_2z+u\\). Om \\(z\\) utelämnas hamnar den i feltermen: \\\[ y=\\beta_0+\\beta_1x+\\underbrace{(\\beta_2z+u)}\_{\\text{ny felterm}}. \\\] Vi kör alltså den korta regressionen av \\(y\\) på \\(x\\), och steg för steg ser det ut så här.

**Steg 1: lutningen i den korta regressionen.** Enligt fakta 1 är den \\\[ \\hat\\alpha_1=\\frac{\\operatorname{Cov}(x,y)}{\\operatorname{Var}(x)}. \\\] **Steg 2: sätt in den sanna modellen för \\(y\\).** \\\[ \\operatorname{Cov}(x,y)=\\operatorname{Cov}(x,\\;\\beta_0+\\beta_1x+\\beta_2z+u). \\\] **Steg 3: räkna ut kovariansen term för term.** Vi använder tre regler: en konstant har kovarians 0 med allt, konstanter kan flyttas utanför, och en kovarians av en summa är summan av kovarianserna. Dessutom är \\(\\operatorname{Cov}(x,x)=\\operatorname{Var}(x)\\). Det ger \\\[ \\operatorname{Cov}(x,y)=\\underbrace{\\operatorname{Cov}(x,\\beta_0)}\_{0}+\\beta_1\\underbrace{\\operatorname{Cov}(x,x)}\_{\\operatorname{Var}(x)}+\\beta_2\\operatorname{Cov}(x,z)+\\operatorname{Cov}(x,u). \\\] **Steg 4: antagandet att \\(x\\) inte hänger ihop med \\(u\\).** Då är \\(\\operatorname{Cov}(x,u)=0\\), och \\\[ \\operatorname{Cov}(x,y)=\\beta_1\\operatorname{Var}(x)+\\beta_2\\operatorname{Cov}(x,z). \\\] **Steg 5: dela med \\(\\operatorname{Var}(x)\\).** \\\[ \\hat\\alpha_1=\\beta_1+\\beta_2\\,\\underbrace{\\frac{\\operatorname{Cov}(x,z)}{\\operatorname{Var}(x)}}\_{\\delta_1}. \\\] Här är \\(\\delta_1\\) lutningen när \\(z\\) regressas på \\(x\\) (fakta 1 igen). Skevheten är alltså \\\[ \\text{OVB}=\\beta_2\\,\\delta_1. \\\] Den är noll bara om \\(\\beta_2=0\\) (Z påverkar inte Y) eller \\(\\delta_1=0\\) (Z hänger inte ihop med X). Tecknet är tecknet på \\(\\beta_2\\delta_1\\). I confounder-exemplet: \\(0{,}8\\cdot0{,}8/1{,}64\\approx0{,}39\\).

**Samma algebra, olika tolkning.** Det är samma samband som \\(\\hat c=\\hat c'+\\hat a\\hat b\\) för mediatorn: kort regression = lång regression + hjälpregression × lång regression. Det som skiljer är bara vad Z är: en orsak till X (confounder, ska med) eller en följd av X (mediator, beror på frågan).

**Och mediator och collider?** De orsakar inte OVB när du utelämnar dem. Tvärtom: det är när du *tar med* dem som du kan få fel. En mediator tar bort effekten du söker, en collider hittar på en.

## En formel för alla tre

Med en förklaringsvariabel X och en kontrollvariabel Z ger OLS (via Frisch–Waugh–Lovell) följande skattning av effekten av X:

\\\[ \\hat\\beta_1=\\frac{\\operatorname{Cov}(x,y)\\operatorname{Var}(z)-\\operatorname{Cov}(x,z)\\operatorname{Cov}(y,z)}{\\operatorname{Var}(x)\\operatorname{Var}(z)-\\operatorname{Cov}(x,z)^2}. \\\]

Utan Z är det bara Cov(*x*,*y*) / Var(*x*). Formeln är densamma i alla tre fallen. Det som skiljer är vilka varianser och kovarianser data har, och det avgör om Z förbättrar eller förstör skattningen.

| Fall | Cov(x,y) | Var(x) | Var(z) | Cov(x,z) | Cov(y,z) | β̂₁ utan z | β̂₁ med z |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Confounder | 0,64 | 1,64 | 1,00 | 0,80 | 0,80 | 0,39 | 0,00 |
| Mediator | 1,04 | 1,00 | 1,64 | 0,80 | 1,63 | 1,04 | 0,40 |
| Collider | 0,50 | 1,00 | 3,50 | 1,50 | 1,75 | 0,50 | −0,70 |

Siffrorna är populationsvärden som följer av modellerna. Simuleringarna ovan ligger nära dem, med en liten avvikelse på grund av slumpen.

## Sammanfattning

| Typ | Form | Z är… | Ta med Z? |
| --- | --- | --- | --- |
| Confounder | X ← Z → Y | gemensam orsak | Ja. Utelämnar du den får du OVB. |
| Mediator | X → Z → Y | mekanism | Beror på om du vill ha total eller direkt effekt. |
| Collider | X → Z ← Y | gemensam konsekvens | Nej. Då skapar du ett falskt samband. |

Datan ser likadan ut i alla tre fallen: Z hänger ihop med både X och Y. Det är din kunskap om hur världen fungerar, ofta uttryckt i ett orsaksdiagram, som avgör vilken roll Z har.