// ─────────────────────────────────────────────────────────────────────────────────────────────
// GLOO 4: the parts of gloo4.xmi that are not part of the information model in gloo4.fsh:
// the concept model (Begrepp), the code systems (Kodverk) and the examples from the object diagrams.
//
// Source and conversion: see the header of gloo4.fsh. Changes made for this guide, and nothing else:
//   - every Logical is prefixed "Gloo4" and every Id "gloo4-";
//   - a title that is already used gets the id appended;
//   - a definition that is only "-" is replaced by "(No definition in the source model.)";
//   - the examples were Instances of the classes of the information model. These classes are now
//     parts of the one model gloo4-Laboratoriesvar-Dokument, so the examples are kept as comments.
//
// Whether the concept model and the code systems are to be published is an open question: see the
// GitHub issues. Do not edit by hand: fix the source or the converter and convert again.
// ─────────────────────────────────────────────────────────────────────────────────────────────

// Supporting logical model generated from gloo4.xmi (source class: Origin)
Logical: Gloo4Origin
Id: gloo4-Origin
Title: "Origin"
Description: "Supporting logical model generated from gloo4.xmi (source class: Origin)."
Parent: Base
Characteristics: #can-be-target
* timeStamp 0..1 string "Source attribute: timeStamp"
* byRole 0..1 string "Source attribute: byRole"


// Supporting logical model generated from gloo4.xmi (source class: Fördjupad analys)
Logical: Gloo4Fordjupadanalys
Id: gloo4-Fordjupad-analys
Title: "Fördjupad analys"
Description: "Ytterligare analys föranledd av specifikt analysresultat. 

2018-03-14: Vi stryker denna i begreppsmodellen, det löser sig i informationsmodellen. 

Vad är skillnad mellan fördjupad analys och konfirmationsanalys som de pratade om på mötet? Är det samma? 

2018-03-09: Jonas Svanberg:   
För mig oklart begrepp. Möjligen kan man mena ”analys/undersökning som normalt inte utförs i aktuell situation”. För mig är det bara en ytterligare Fyndegenskap (8.4).  
Eller avses ”analys som utförs pga. resultatet i beställd analys, och som inte är beställd från början”? Och behövs för att hantera den situationen?"
Parent: Base
Characteristics: #can-be-target
* arEn 0..1 Gloo4LaboratorieanalysAktivitetinomhalsoochsjukvard "Source attribute: är en"


// Supporting logical model generated from gloo4.xmi (source class: Utförd analys)
Logical: Gloo4Utfordanalys
Id: gloo4-Utford-analys
Title: "Utförd analys"
Description: "Detta är väl mer en statusmarkering? Planerad, pågående, utförd; kanske inte behövs i en begreppsmodell?"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Resistens)
Logical: Gloo4Resistens
Id: gloo4-Resistens
Title: "Resistens"
Description: "I det aktuella provet påvisad mikroorganisms känslighet för relevanta antimikrobiella läkemedel.

Det finns fyra huvudgrupper av mikroorganismer: bakterier, svampar, virus och parasiter."
Parent: Base
Characteristics: #can-be-target
* faststaller 0..1 Gloo4ResistensbestamningAktivitetinomhalsoochsjukvard "Source attribute: fastställer"


// Supporting logical model generated from gloo4.xmi (source class: Resistensbestämning : Aktivitet (inom hälso- och sjukvård))
Logical: Gloo4ResistensbestamningAktivitetinomhalsoochsjukvard
Id: gloo4-Resistensbestamning-Aktivitet-inom-halso--och-sjukvard
Title: "Resistensbestämning : Aktivitet (inom hälso- och sjukvård)"
Description: "Bestämning av påvisad mikroorganisms känslighet för relevanta antimikrobiella läkemedel."
Parent: Base
Characteristics: #can-be-target
* faststaller 0..1 Gloo4Resistens "Source attribute: fastställer"
* kanUtforasPa 0..1 Gloo4Mikroorganism "Source attribute: kan utföras på"


// Supporting logical model generated from gloo4.xmi (source class: Analysgrupp (svarsgrupp))
Logical: Gloo4Analysgruppsvarsgrupp
Id: gloo4-Analysgrupp-svarsgrupp
Title: "Analysgrupp (svarsgrupp)"
Description: "Sökning på google visar att ”analysgrupp” verkar avse en grupp av personer som ska analysera något. Och ”svarsgrupp” tycks ha med telefoni att göra. Detta kanske är något informatiskt som inte behöver förklaras i en begreppsmodell? 

Eller \"Grupp av analyser utförda på ett och samma prov\"? Stämmer det att det är ett och samma prov? I informationsmodellen står det att analysgrupp kan avse 0 till många prov, men i beskrivningen till klassen Analysgrupp står att denna grupperar ett antal analyser som utförs på ett prov. 

2018-03-14: Vi stryker denna i begreppsmodellen, det löser man i informationsmodellen (gruppkommentar e.d.). 

Analysgrupp  
Det kan vara ett eller flera prov. Exempel: påvisande av antikroppar mot Borrelia i både blod och cerebrospinalvätska.  
Observera att olika landsting kan ha löst detta på olika sätt. Man kan av tekniska skäl tvingas ha en analysgrupp som en enda ”vanlig” analys. Och det kan vara tvärtom: labbet hanterar analyserna som en grupp, men av tekniska skäl måste de ingående analyserna svaras ut en och en."
Parent: Base
Characteristics: #can-be-target
* grupperarAnalyserSomUtfortsPaSamma 0..1 Gloo4ProvResursinomhalsoochsjukvard "Source attribute: grupperar analyser som utförts på samma"


// Supporting logical model generated from gloo4.xmi (source class: Prov-id)
Logical: Gloo4Provid
Id: gloo4-Prov-id
Title: "Prov-id"
Description: "Supporting logical model generated from gloo4.xmi (source class: Prov-id)."
Parent: Base
Characteristics: #can-be-target
* Identifierar 0..1 Gloo4ProvResursinomhalsoochsjukvard "Source attribute: Identifierar"


// Supporting logical model generated from gloo4.xmi (source class: Prov : Resurs (inom hälso- och sjukvård))
Logical: Gloo4ProvResursinomhalsoochsjukvard
Id: gloo4-Prov-Resurs-inom-halso--och-sjukvard
Title: "Prov : Resurs (inom hälso- och sjukvård)"
Description: "(inom hälso- och sjukvården:) humanbiologiskt material som tagits från en levande eller avliden person eller ett foster i syfte att erhålla information om den som provet härrör från (Biobanksordlistan, under rev.)
Exempel på humanbiologiskt material är vävnad och kroppsvätskor som blod, urin, sekret."
Parent: Base
Characteristics: #can-be-target
* grupperarAnalyserSomUtfortsPaSamma 0..1 Gloo4Analysgruppsvarsgrupp "Source attribute: grupperar analyser som utförts på samma"
* Identifierar 0..1 Gloo4Provid "Source attribute: Identifierar"
* bestarAvVisst 0..1 Gloo4Provmaterial "Source attribute: består av visst"
* utforsPa 0..1 Gloo4LaboratorieanalysAktivitetinomhalsoochsjukvard "Source attribute: utförs på"
* tasMedViss 0..1 Gloo4Provtagningsmetod "Source attribute: tas med viss"
* lamnar 0..1 Gloo4Provgivare "Source attribute: lämnar"


// Supporting logical model generated from gloo4.xmi (source class: Målpopulation)
Logical: Gloo4Malpopulation
Id: gloo4-Malpopulation
Title: "Målpopulation"
Description: "Den grupp man undersöker."
Parent: Base
Characteristics: #can-be-target
* jamforsMed 0..1 Gloo4Referenspopulation "Source attribute: jämförs med"
* tillhor 0..1 Gloo4Patient "Source attribute: tillhör"


// Supporting logical model generated from gloo4.xmi (source class: Referenspopulation)
Logical: Gloo4Referenspopulation
Id: gloo4-Referenspopulation
Title: "Referenspopulation"
Description: "Den grupp man jämför med målpopulationen.

Referenspopulationen måste stämma överens med målpopulationen i fråga om ålder, kön och sådana saker som spelar roll i sammanhanget."
Parent: Base
Characteristics: #can-be-target
* liggerTillGrundFor 0..1 Gloo4Referensintervall "Source attribute: ligger till grund för"
* jamforsMed 0..1 Gloo4Malpopulation "Source attribute: jämförs med"


// Supporting logical model generated from gloo4.xmi (source class: Referensintervall)
Logical: Gloo4Referensintervall
Id: gloo4-Referensintervall
Title: "Referensintervall"
Description: "Det intervall som värden för ett fysiologiskt mätvärde hos  en referenspopulation   med e  n   given sannolikhet  ligger inom för den givna typen av analys med den givna metoden.

Referensintervallet utgör en bas för jämförelse (en referensram) för att tolka ett analysresultat för en viss patient."
Parent: Base
Characteristics: #can-be-target
* liggerTillGrundFor 0..1 Gloo4Referenspopulation "Source attribute: ligger till grund för"
* gallerFor 0..1 Gloo4LaboratorieanalysresultatObserverathalsotillstand "Source attribute: gäller för"


// Supporting logical model generated from gloo4.xmi (source class: Signering : Deltagande)
Logical: Gloo4SigneringDeltagande2
Id: gloo4-Signering-Deltagande-2
Title: "Signering : Deltagande (gloo4-Signering-Deltagande-2)"
Description: "Påförande av signatur.  
   
Inom laboratoriedomänen finns det fyra olika typer av signering. Signeringen avser hela laboratoriesvaret eller enskilda analyser.

1. Laboratoriesvaret signeras av en medicinskt ansvarig hälso- och sjukvårdspersonal på den ansvariga enheten.

Den ansvariga enheten kan vara den remissvarsmottagande enheten eller den utförande enheten (exempelvis vid patientnära analyser).

2. En enskild analys signeras av den hälso- och sjukvårdspersonal som utför analysen.

3. Laboratoriesvaret signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när det förs in i patientjournalen.

4. En enskild analys signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när den förs in i patientjournalen."
Parent: Base
Characteristics: #can-be-target
* gorsAv 0..1 Gloo4LaboratorieanalysresultatObserverathalsotillstand "Source attribute: görs av"
* gorsAv2 0..1 Gloo4Halsoochsjukvardspersonal "Source attribute: görs av"
* gorsAv3 0..1 Gloo4RemissvarDokumentinomhalsoochsjukvard "Source attribute: görs av"
* arResultatAv 0..1 Gloo4Signatur "Source attribute: är resultat av"


// Supporting logical model generated from gloo4.xmi (source class: Laboratorieanalysresultat : Observerat hälsotillstånd)
Logical: Gloo4LaboratorieanalysresultatObserverathalsotillstand
Id: gloo4-Laboratorieanalysresultat-Observerat-halsotillstand
Title: "Laboratorieanalysresultat : Observerat hälsotillstånd"
Description: "Resultat av en laboratorieanalys. 
 
Ett laboratorieanalysresultat kan utgöras av t.ex. ett fynd (som har sina egenskaper) eller ett mätvärde.  
Exempel på fynd är en viss bakterieart eller en viss typ av virus.   
Exempel på ett fynds egenskaper är serotyp, subserotyp och koncentration."
Parent: Base
Characteristics: #can-be-target
* gallerFor 0..1 Gloo4Referensintervall "Source attribute: gäller för"
* gorsAv 0..1 Gloo4SigneringDeltagande2 "Source attribute: görs av"
* arResultatAv 0..1 Gloo4LaboratorieanalysAktivitetinomhalsoochsjukvard "Source attribute: är resultat av"
* kanVaraFyndAv 0..1 Gloo4Mikroorganism "Source attribute: kan vara fynd av"
* innehaller 0..1 Gloo4LaboratoriesvarDokumentinomhalsoochsjukvard "Source attribute: innehåller"
* gallerFor2 0..1 Gloo4Referensvarde "Source attribute: gäller för"


// Supporting logical model generated from gloo4.xmi (source class: Laboratorieanalys : Aktivitet (inom hälso- och sjukvård))
Logical: Gloo4LaboratorieanalysAktivitetinomhalsoochsjukvard
Id: gloo4-Laboratorieanalys-Aktivitet-inom-halso--och-sjukvard
Title: "Laboratorieanalys : Aktivitet (inom hälso- och sjukvård)"
Description: "Bestämning av egenskaper hos prov, t.ex. artbestämning, fysikaliska och kemiska egenskaper."
Parent: Base
Characteristics: #can-be-target
* arEn 0..1 Gloo4Fordjupadanalys "Source attribute: är en"
* arResultatAv 0..1 Gloo4LaboratorieanalysresultatObserverathalsotillstand "Source attribute: är resultat av"
* utforsPa 0..1 Gloo4ProvResursinomhalsoochsjukvard "Source attribute: utförs på"
* utforsInomEn 0..1 Gloo4Laboratoriedisciplin "Source attribute: utförs inom en"
* utfor 0..1 Gloo4UtforandeenhetOrganisationinomhalsoochsjukvard "Source attribute: utför"
* avserBegaranOmUtforandeAvEnEllerFlera 0..1 Gloo4RemissDokumentinomhalsoochsjukvard "Source attribute: avser begäran om utförande av en eller flera"
* grupperar 0..1 Gloo4Analysgrupp2 "Source attribute: grupperar"


// Supporting logical model generated from gloo4.xmi (source class: Remissvar : Dokument (inom hälso- och sjukvård))
Logical: Gloo4RemissvarDokumentinomhalsoochsjukvard
Id: gloo4-Remissvar-Dokument-inom-halso--och-sjukvard
Title: "Remissvar : Dokument (inom hälso- och sjukvård)"
Description: "Det som kommuniceras till remittenten efter att en remiss har bedömts och den remissmottagande enheten har accepterat att hantera det som frågeställningen avser.

Det kan röra sig om ett svar på frågeställning i remissen men också vara en redogörelse för att en eller flera önskade åtgärder har utförts.   
[Projektet e-remiss, \"Remissvar\"]"
Parent: Base
Characteristics: #can-be-target
* gorsAv 0..1 Gloo4SigneringDeltagande2 "Source attribute: görs av"
* harVisst 0..1 Gloo4Presentationsformat "Source attribute: har visst"
* arMottagareAv 0..1 Gloo4RemissvarsmottagandeenhetOrganisationinomhalsoochsjukvard "Source attribute: är mottagare av"
* tarEmotKopiaAv 0..1 Gloo4Kopiemottagandeenhet "Source attribute: tar emot kopia av"
* ansvararFor 0..1 Gloo4AnsvarigenhetOrganisationinomhalsoochsjukvard "Source attribute: ansvarar för"
* kanHa 0..1 Gloo4RemissDokumentinomhalsoochsjukvard "Source attribute: kan ha"
* arEtt 0..1 Gloo4DelsvarDokumentinomhalsoochsjukvard "Source attribute: är ett"
* arEtt2 0..1 Gloo4SlutsvarDokumentinomhalsoochsjukvard "Source attribute: är ett"
* arEtt3 0..1 Gloo4LaboratoriesvarDokumentinomhalsoochsjukvard "Source attribute: är ett"


// Supporting logical model generated from gloo4.xmi (source class: Remissvarsmottagande enhet : Organisation (inom hälso- och sjukvård))
Logical: Gloo4RemissvarsmottagandeenhetOrganisationinomhalsoochsjukvard
Id: gloo4-Remissvarsmottagande-enhet-Organisation-inom-halso--och
Title: "Remissvarsmottagande enhet : Organisation (inom hälso- och sjukvård)"
Description: "Den organisatoriska enhet som ett remissvar skickas till.

Är vanligtvis samma organisatoriska enhet som den remitterande enheten."
Parent: Base
Characteristics: #can-be-target
* arMottagareAv 0..1 Gloo4RemissvarDokumentinomhalsoochsjukvard "Source attribute: är mottagare av"
* arEn 0..1 Gloo4OrganisatoriskenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"


// Supporting logical model generated from gloo4.xmi (source class: Kopiemottagande enhet)
Logical: Gloo4Kopiemottagandeenhet
Id: gloo4-Kopiemottagande-enhet
Title: "Kopiemottagande enhet"
Description: "Den organisatoriska enhet som tar emot en kopia av laboratoriesvaret.  
   
Eller ”… av remissvaret”, om detta ska vara generellt. I projektet e-remiss finns ingen kopiemottagare, är det något speciellt för laboratorieremisser? 

2018-03-14: Vi stryker denna ur begreppsmodellen, svarskopia är inget unikt för labbremisser.

2018-03-09: Jonas Svanberg:  
Kopiemottagande enhet  
Nej, svarskopia är inget unikt för labbremisser. Det är en kvarleva från papperstiden, då det var lätt att ta en kopia (på vad som helst) och skicka till någon annan.  
Det förekommer säkert hos vissa landsting, men vanligast är nog att det bara finns ett svar."
Parent: Base
Characteristics: #can-be-target
* tarEmotKopiaAv 0..1 Gloo4RemissvarDokumentinomhalsoochsjukvard "Source attribute: tar emot kopia av"
* arEn 0..1 Gloo4OrganisatoriskenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"


// Supporting logical model generated from gloo4.xmi (source class: Ansvarig enhet : Organisation (inom hälso- och sjukvård))
Logical: Gloo4AnsvarigenhetOrganisationinomhalsoochsjukvard
Id: gloo4-Ansvarig-enhet-Organisation-inom-halso--och-sjukvard
Title: "Ansvarig enhet : Organisation (inom hälso- och sjukvård)"
Description: "Den enhet som ansvarar för innehållet i laboratoriesvaret."
Parent: Base
Characteristics: #can-be-target
* ansvararFor 0..1 Gloo4RemissvarDokumentinomhalsoochsjukvard "Source attribute: ansvarar för"
* arEn 0..1 Gloo4OrganisatoriskenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"
* ansvararFor2 0..1 Gloo4LaboratoriesvarDokumentinomhalsoochsjukvard "Source attribute: ansvarar för"


// Supporting logical model generated from gloo4.xmi (source class: Utförande enhet : Organisation (inom hälso- och sjukvård))
Logical: Gloo4UtforandeenhetOrganisationinomhalsoochsjukvard
Id: gloo4-Utforande-enhet-Organisation-inom-halso--och-sjukvard
Title: "Utförande enhet : Organisation (inom hälso- och sjukvård)"
Description: "Den enhet som utför en enskild analys."
Parent: Base
Characteristics: #can-be-target
* utfor 0..1 Gloo4LaboratorieanalysAktivitetinomhalsoochsjukvard "Source attribute: utför"
* arEn 0..1 Gloo4OrganisatoriskenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"
* skriver 0..1 Gloo4LaboratoriesvarDokumentinomhalsoochsjukvard "Source attribute: skriver"


// Supporting logical model generated from gloo4.xmi (source class: Organisatorisk enhet : Organisation (inom hälso- och sjukvård))
Logical: Gloo4OrganisatoriskenhetOrganisationinomhalsoochsjukvard
Id: gloo4-Organisatorisk-enhet-Organisation-inom-halso--och-sjukv
Title: "Organisatorisk enhet : Organisation (inom hälso- och sjukvård)"
Description: "Formellt bildad enhet som tillhör en organisation."
Parent: Base
Characteristics: #can-be-target
* arEn 0..1 Gloo4RemissvarsmottagandeenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"
* arEn2 0..1 Gloo4Kopiemottagandeenhet "Source attribute: är en"
* arEn3 0..1 Gloo4AnsvarigenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"
* arEn4 0..1 Gloo4UtforandeenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"
* arEn5 0..1 Gloo4RemissmottagandeenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"
* arEn6 0..1 Gloo4RemitterandeenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"


// Supporting logical model generated from gloo4.xmi (source class: : Hälso- och sjukvårdspersonal)
Logical: Gloo4Halsoochsjukvardspersonal
Id: gloo4-Halso--och-sjukvardspersonal
Title: ": Hälso- och sjukvårdspersonal"
Description: "Supporting logical model generated from gloo4.xmi (source class: : Hälso- och sjukvårdspersonal)."
Parent: Base
Characteristics: #can-be-target
* gorsAv 0..1 Gloo4SigneringDeltagande2 "Source attribute: görs av"
* arEn 0..1 Gloo4RemittentHalsoochsjukvardspersonal "Source attribute: är en"


// Supporting logical model generated from gloo4.xmi (source class: Remittent : Hälso- och sjukvårdspersonal)
Logical: Gloo4RemittentHalsoochsjukvardspersonal
Id: gloo4-Remittent-Halso--och-sjukvardspersonal
Title: "Remittent : Hälso- och sjukvårdspersonal"
Description: "Den hälso- och sjukvårdspersonal som i sitt uppdrag för en organisatorisk enhet har fattat beslut om att skicka remiss.

Vissa använder uttrycket \"beställare\" för detta begrepp."
Parent: Base
Characteristics: #can-be-target
* skapar 0..1 Gloo4RemissDokumentinomhalsoochsjukvard "Source attribute: skapar"
* tillhor 0..1 Gloo4RemitterandeenhetOrganisationinomhalsoochsjukvard "Source attribute: tillhör"
* arEn 0..1 Gloo4Halsoochsjukvardspersonal "Source attribute: är en"


// Supporting logical model generated from gloo4.xmi (source class: : Patient)
Logical: Gloo4Patient
Id: gloo4-Patient
Title: ": Patient"
Description: "Supporting logical model generated from gloo4.xmi (source class: : Patient)."
Parent: Base
Characteristics: #can-be-target
* tillhor 0..1 Gloo4Malpopulation "Source attribute: tillhör"
* avser 0..1 Gloo4RemissDokumentinomhalsoochsjukvard "Source attribute: avser"


// Supporting logical model generated from gloo4.xmi (source class: Remissmottagande enhet : Organisation (inom hälso- och sjukvård))
Logical: Gloo4RemissmottagandeenhetOrganisationinomhalsoochsjukvard
Id: gloo4-Remissmottagande-enhet-Organisation-inom-halso--och-sju
Title: "Remissmottagande enhet : Organisation (inom hälso- och sjukvård)"
Description: "Den organisatoriska enhet som utför klinisk bedömning av inkommen remiss samt utför det remissen avser.
[E-remiss]"
Parent: Base
Characteristics: #can-be-target
* arEn 0..1 Gloo4OrganisatoriskenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"
* hanterasAv 0..1 Gloo4RemissDokumentinomhalsoochsjukvard "Source attribute: hanteras av"


// Supporting logical model generated from gloo4.xmi (source class: Remiss : Dokument (inom hälso- och sjukvård))
Logical: Gloo4RemissDokumentinomhalsoochsjukvard
Id: gloo4-Remiss-Dokument-inom-halso--och-sjukvard
Title: "Remiss : Dokument (inom hälso- och sjukvård)"
Description: "Vårdbegäran som utgör beställning av tjänst eller begäran om övertagande av medicinskt ansvar för en patient.

En remiss kan vid utfärdandet ha en tilltänkt remissmottagande enhet eller så kan patienten få möjlighet att på egen hand välja remissmottagande/utförande enhet i efterhand."
Parent: Base
Characteristics: #can-be-target
* skapar 0..1 Gloo4RemittentHalsoochsjukvardspersonal "Source attribute: skapar"
* hanterasAv 0..1 Gloo4RemissmottagandeenhetOrganisationinomhalsoochsjukvard "Source attribute: hanteras av"
* avser 0..1 Gloo4Patient "Source attribute: avser"
* avserBegaranOmUtforandeAvEnEllerFlera 0..1 Gloo4LaboratorieanalysAktivitetinomhalsoochsjukvard "Source attribute: avser begäran om utförande av en eller flera"
* kanHa 0..1 Gloo4RemissvarDokumentinomhalsoochsjukvard "Source attribute: kan ha"


// Supporting logical model generated from gloo4.xmi (source class: Presentationsformat)
Logical: Gloo4Presentationsformat
Id: gloo4-Presentationsformat
Title: "Presentationsformat"
Description: "Typ av filformat för svaret. 
[Så står det nu i informationsmodellen, klassen Svar, attributet \"presentationsformat\". Detta behöver knappast finnas med i begreppsmodellen.]



Dokument som innehåller den visuella presentationen av laboratoriesvaret.  
   
Men jfr projektet e-remiss, där finns bilaga:  
Dokument som kompletterar ett annat dokument och är avsett att användas tillsammans med detta.   
   
Exempelvis utdrag ur patientjournal, en bild eller liknande som biläggs remissen, eller remissvaret.  
   
Är presentation något annat än bilaga?"
Parent: Base
Characteristics: #can-be-target
* harVisst 0..1 Gloo4RemissvarDokumentinomhalsoochsjukvard "Source attribute: har visst"


// Supporting logical model generated from gloo4.xmi (source class: Provmaterial)
Logical: Gloo4Provmaterial
Id: gloo4-Provmaterial
Title: "Provmaterial"
Description: "Det material som ett prov består av.

Kan t.ex. vara kroppsvätska, vävnad … (vad är viktigt att få med i exemplen?)"
Parent: Base
Characteristics: #can-be-target
* bestarAvVisst 0..1 Gloo4ProvResursinomhalsoochsjukvard "Source attribute: består av visst"


// Supporting logical model generated from gloo4.xmi (source class: Mikroorganism)
Logical: Gloo4Mikroorganism
Id: gloo4-Mikroorganism
Title: "Mikroorganism"
Description: "Levande, nästan alltid encellig varelse som är så liten att den inte kan ses med blotta ögat.

Det finns fyra huvudgrupper: bakterier, svampar, virus och parasiter."
Parent: Base
Characteristics: #can-be-target
* kanUtforasPa 0..1 Gloo4ResistensbestamningAktivitetinomhalsoochsjukvard "Source attribute: kan utföras på"
* kanVaraFyndAv 0..1 Gloo4LaboratorieanalysresultatObserverathalsotillstand "Source attribute: kan vara fynd av"


// Supporting logical model generated from gloo4.xmi (source class: Preliminärsvar : Dokument (inom hälso- och sjukvård))
Logical: Gloo4PreliminarsvarDokumentinomhalsoochsjukvard
Id: gloo4-Preliminarsvar-Dokument-inom-halso--och-sjukvard
Title: "Preliminärsvar : Dokument (inom hälso- och sjukvård)"
Description: "Delsvar som innehåller minst ett resultat från en analys som ännu inte är avslutad.

Den remissvarsmottagande enheten ska förvänta sig ytterligare svar efter ett preliminärsvar och har fortfarande ett ansvar att bevaka detta till dess ett slutsvar har mottagits."
Parent: Base
Characteristics: #can-be-target
* arEtt 0..1 Gloo4DelsvarDokumentinomhalsoochsjukvard "Source attribute: är ett"


// Supporting logical model generated from gloo4.xmi (source class: Delsvar : Dokument (inom hälso- och sjukvård))
Logical: Gloo4DelsvarDokumentinomhalsoochsjukvard
Id: gloo4-Delsvar-Dokument-inom-halso--och-sjukvard
Title: "Delsvar : Dokument (inom hälso- och sjukvård)"
Description: "Svar som innehåller resultat från en eller flera analyser där alla beställda analyser ännu inte är slutligt besvarade.

Den remissvarsmottagande enheten ska förvänta sig ytterligare svar tills samtliga beställda analyser är utförda och slutligt besvarade.

En typ av delsvar är preliminärsvar, som innehåller minst ett resultat från en analys som ännu inte är avslutad."
Parent: Base
Characteristics: #can-be-target
* arEtt 0..1 Gloo4PreliminarsvarDokumentinomhalsoochsjukvard "Source attribute: är ett"
* arEtt2 0..1 Gloo4RemissvarDokumentinomhalsoochsjukvard "Source attribute: är ett"


// Supporting logical model generated from gloo4.xmi (source class: Slutsvar : Dokument (inom hälso- och sjukvård))
Logical: Gloo4SlutsvarDokumentinomhalsoochsjukvard
Id: gloo4-Slutsvar-Dokument-inom-halso--och-sjukvard
Title: "Slutsvar : Dokument (inom hälso- och sjukvård)"
Description: "Svar där samtliga i remissen beställda analyser i och med detta svar är besvarade slutligt, och inga fortsatta analyser pågår.

Den remissvarsmottagande enheten ska i och med detta inte förvänta sig ytterligare svar. Även efter ett slutsvar finns det möjlighet för utförande enhet att skicka ytterligare svar relaterat till samma remiss."
Parent: Base
Characteristics: #can-be-target
* arEtt 0..1 Gloo4RemissvarDokumentinomhalsoochsjukvard "Source attribute: är ett"


// Supporting logical model generated from gloo4.xmi (source class: Laboratoriedisciplin)
Logical: Gloo4Laboratoriedisciplin
Id: gloo4-Laboratoriedisciplin
Title: "Laboratoriedisciplin"
Description: "Disciplin som en laboratorieverksamhet kan utföra laboratorieundersökningar inom.

Fråga till referensgruppen: ser indelningen olika ut? Funkar det i praktiken?   
Klinisk kemi; Mikrobiologi   ...

2018-03-09: Jonas Svanberg:  
Laboratoriedisciplin  
Ursprungligen är det en indelning av medicinsk kunskap, t.ex. klinisk kemi och klinisk immunologi. Traditionellt var det också både organisatorisk indelning och utförande laboratorium. Så behöver det inte vara nu, men i beställarnas (och labbens) tankevärld finns denna indelning kvar.  
Här behövs det (om det finns i svaret) som en tagg att sortera eller filtrera på. 

2018-03-20: 20/3: Kan strykas i begreppsmodellen, i infomodellen nytt attribut i klassen Organisatorisk enhet. 


 Laboratoriemedicinska specialiteter   
 Klinisk immunologi och   
 transfusionsmedicin   
 Klinisk kemi   
 Klinisk mikrobiologi   
 Klinisk patologi   
 http://www.socialstyrelsen.se/sosfs/2015-8  

Referensgruppsmötet 2018-03-27: 
Slutsats 1: Vi använder HSA-koder så länge (i HSA finns klinisk genetik som verksamhetskod, men den är där inte klassificerad som laboratorieverksamhet, vilket den borde vara enligt gruppen).    
Kategorisera det enskilda provet med hjälp av HSA-koderna.    
Kategoriseringen varierar från land till land.    
Listkoderna. De är nödvändiga för mikrobiologi idag.    
Slutsats 2: En liten arbetsgrupp (kodverksgrupp) jobbar vidare med detta."
Parent: Base
Characteristics: #can-be-target
* utforsInomEn 0..1 Gloo4LaboratorieanalysAktivitetinomhalsoochsjukvard "Source attribute: utförs inom en"


// Supporting logical model generated from gloo4.xmi (source class: Laboratoriesvar : Dokument (inom hälso- och sjukvård))
Logical: Gloo4LaboratoriesvarDokumentinomhalsoochsjukvard
Id: gloo4-Laboratoriesvar-Dokument-inom-halso--och-sjukvard
Title: "Laboratoriesvar : Dokument (inom hälso- och sjukvård)"
Description: "Remissvar som avser laboratorieanalysresultat."
Parent: Base
Characteristics: #can-be-target
* ansvararFor 0..1 Gloo4AnsvarigenhetOrganisationinomhalsoochsjukvard "Source attribute: ansvarar för"
* skriver 0..1 Gloo4UtforandeenhetOrganisationinomhalsoochsjukvard "Source attribute: skriver"
* arEtt 0..1 Gloo4RemissvarDokumentinomhalsoochsjukvard "Source attribute: är ett"
* innehaller 0..1 Gloo4LaboratorieanalysresultatObserverathalsotillstand "Source attribute: innehåller"


// Supporting logical model generated from gloo4.xmi (source class: Remitterande enhet : Organisation (inom hälso- och sjukvård))
Logical: Gloo4RemitterandeenhetOrganisationinomhalsoochsjukvard
Id: gloo4-Remitterande-enhet-Organisation-inom-halso--och-sjukvar
Title: "Remitterande enhet : Organisation (inom hälso- och sjukvård)"
Description: "Den organisatoriska enhet som är uppdragsgivare åt remittenten.
[Projekt e-remiss]

Vissa använder uttrycket \"beställande enhet\" för detta begrepp."
Parent: Base
Characteristics: #can-be-target
* tillhor 0..1 Gloo4RemittentHalsoochsjukvardspersonal "Source attribute: tillhör"
* arEn 0..1 Gloo4OrganisatoriskenhetOrganisationinomhalsoochsjukvard "Source attribute: är en"


// Supporting logical model generated from gloo4.xmi (source class: Analysgrupp)
Logical: Gloo4Analysgrupp2
Id: gloo4-Analysgrupp-2
Title: "Analysgrupp (gloo4-Analysgrupp-2)"
Description: "Grupp av analyser utförda på ett eller flera prov från samma provgivare och som man väljer att betrakta som en enhet."
Parent: Base
Characteristics: #can-be-target
* grupperar 0..1 Gloo4LaboratorieanalysAktivitetinomhalsoochsjukvard "Source attribute: grupperar"


// Supporting logical model generated from gloo4.xmi (source class: Referensvärde)
Logical: Gloo4Referensvarde
Id: gloo4-Referensvarde
Title: "Referensvärde"
Description: "Ö  verenskommet värde   hos egenskap   mot vilket kan jämföras uppmätta eller observerade värden  ."
Parent: Base
Characteristics: #can-be-target
* gallerFor 0..1 Gloo4LaboratorieanalysresultatObserverathalsotillstand "Source attribute: gäller för"


// Supporting logical model generated from gloo4.xmi (source class: Signatur)
Logical: Gloo4Signatur
Id: gloo4-Signatur
Title: "Signatur"
Description: "Egenhändigt skriven namnteckning eller förkortad namnteckning."
Parent: Base
Characteristics: #can-be-target
* arResultatAv 0..1 Gloo4SigneringDeltagande2 "Source attribute: är resultat av"


// Supporting logical model generated from gloo4.xmi (source class: Provtagningsmetod)
Logical: Gloo4Provtagningsmetod
Id: gloo4-Provtagningsmetod
Title: "Provtagningsmetod"
Description: "Tillvägagångssätt för utförande av provtagning.

En vanlig synonym är provtagningsteknik."
Parent: Base
Characteristics: #can-be-target
* tasMedViss 0..1 Gloo4ProvResursinomhalsoochsjukvard "Source attribute: tas med viss"


// Supporting logical model generated from gloo4.xmi (source class: Provgivare)
Logical: Gloo4Provgivare
Id: gloo4-Provgivare
Title: "Provgivare"
Description: "Person som lämnar prov.
(Biobank Sverige, under revidering)"
Parent: Base
Characteristics: #can-be-target
* lamnar 0..1 Gloo4ProvResursinomhalsoochsjukvard "Source attribute: lämnar"


// Supporting logical model generated from gloo4.xmi (source class: Revisionshistorik)
Logical: Gloo4Revisionshistorik
Id: gloo4-Revisionshistorik
Title: "Revisionshistorik"
Description: "Supporting logical model generated from gloo4.xmi (source class: Revisionshistorik)."
Parent: Base
Characteristics: #can-be-target
* Version40RC2 0..1 string "Source attribute: Version 4.0 RC2; type could not be resolved from source model"
* Version40RC2 ^definition = "Ny version 4.0 av laboratoriesvarskontrakt som stödjer mikrobiologiska svar. Förarbete av Fredrik Ström och Helena Antonsson."
* Version40RC5 0..1 string "Source attribute: Version 4.0 RC5; type could not be resolved from source model"
* Version40RC5 ^definition = "Fortsatt arbete där koppling till kodverk har förtydligats. Vissa specifika klasser har bytts ut till generiska kombinationer av analys/analysresultat. Begreppsmodellering och terminologi i enlighet med Socialstyrelsens termbank och Nationella Informationsstruktur."
* Version40RC6 0..1 string "Source attribute: Version 4.0 RC6; type could not be resolved from source model"
* Version40RC6 ^definition = "Utökade attribut för analysutrustning.
Möjlighet för mottagare att signera enskilda resultat förutom hela svaret
Ändrad kardinalitet på signatur från ansvarig för svar."
* Version40RC9 0..1 string "Source attribute: Version 4.0 RC9; type could not be resolved from source model"
* Version40RC9 ^definition = "Lagt till coding strength på CV-datatyp (CNE - Coded with No Exceptions och CWE - Coded With Exceptions)"
* Version40 0..1 string "Source attribute: Version 4.0; type could not be resolved from source model"
* Version40 ^definition = "Ny informationsspecifikation för laboratoriesvar fastställd."
* Version401 0..1 string "Source attribute: Version 4.0.1; type could not be resolved from source model"
* Version401 ^definition = "Uppdaterat samtliga urval."
* f402 0..1 string "Source attribute: 4.0.2; type could not be resolved from source model"
* f402 ^definition = "Uppdaterade tomma fält i beskrivningen av informationsmodellen."
* Version41 0..1 string "Source attribute: Version 4.1; type could not be resolved from source model"
* Version41 ^definition = "Uppdaterat beskrivningen för olika typer av signeringar."


// Supporting logical model generated from gloo4.xmi (source class: Referensmodell)
Logical: Gloo4Referensmodell
Id: gloo4-Referensmodell
Title: "Referensmodell"
Description: "Supporting logical model generated from gloo4.xmi (source class: Referensmodell)."
Parent: Base
Characteristics: #can-be-target
* NINationellInformationsstruktur 0..1 string "Source attribute: NI (Nationell Informationsstruktur); type could not be resolved from source model"
* RIMSaknas 0..1 string "Source attribute: RIM saknas; type could not be resolved from source model"


// Supporting logical model generated from gloo4.xmi (source class: Referenser)
Logical: Gloo4Referenser
Id: gloo4-Referenser
Title: "Referenser"
Description: "Supporting logical model generated from gloo4.xmi (source class: Referenser)."
Parent: Base
Characteristics: #can-be-target
* R1 0..1 string "Source attribute: R1; type could not be resolved from source model"
* R1 ^definition = "Arkitektur och regelverk"
* R2 0..1 string "Source attribute: R2; type could not be resolved from source model"
* R2 ^definition = "Nationell Informationsstruktur 2021:1"


// Supporting logical model generated from gloo4.xmi (source class: Urval analysmetod laboratoriemedicin)
Logical: Gloo4Urvalanalysmetodlaboratoriemedicin
Id: gloo4-Urval-analysmetod-laboratoriemedicin
Title: "Urval analysmetod laboratoriemedicin"
Description: "Urval ur Snomed CT (OID: 1.2.752.116.2.1.1) för att beskriva metodprinciper inom laboratoriemedicin. Princip för analysmetod bör användas för laboratoriemedicinska undersökningar där resultaten kan skilja sig beroende på analysmetoden, även om man avser att mäta samma sak, eller när metodprincipen är viktig för tolkningen av resultatet.

OID: 1.2.752.129.5.1.18
Refset-ID: 63181000052104"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Urval analysstatus laboratoriemedicin  )
Logical: Gloo4Urvalanalysstatuslaboratoriemedicin
Id: gloo4-Urval-analysstatus-laboratoriemedicin
Title: "Urval analysstatus laboratoriemedicin  "
Description: "Urval ur Snomed CT (1.2.752.116.2.1.1) för att beskriva analysstatus inom laboratoriemedicin. Detta urval är baserat på urvalet aktivitetsstatus med Refset-ID 56421000052109.

OID: 1.2.752.129.5.1.6
Refset-ID: 500111000057108"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Urval anatomisk lokalisation laboratoriemedicin)
Logical: Gloo4Urvalanatomisklokalisationlaboratoriemedicin
Id: gloo4-Urval-anatomisk-lokalisation-laboratoriemedicin
Title: "Urval anatomisk lokalisation laboratoriemedicin"
Description: "Urval ur Snomed CT (1.2.752.116.2.1.1) för att beskriva anatomisk lokalisation inom laboratoriemedicin.

OID: 1.2.752.129.5.1.7
Refset-ID: 500091000057101"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Urval fynd resistens laboratoriemedicin )
Logical: Gloo4Urvalfyndresistenslaboratoriemedicin
Id: gloo4-Urval-fynd-resistens-laboratoriemedicin
Title: "Urval fynd resistens laboratoriemedicin "
Description: "Urval ur Snomed CT (1.2.752.116.2.1.1) för att beskriva resultat av undersökning av resistens mot antibiotika inom laboratoriemedicin.

OID: 1.2.752.129.5.1.10
Refset-ID: 500041000057108"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Urval fynd övrigt laboratoriemedicin)
Logical: Gloo4Urvalfyndovrigtlaboratoriemedicin
Id: gloo4-Urval-fynd-ovrigt-laboratoriemedicin
Title: "Urval fynd övrigt laboratoriemedicin"
Description: "Urval ur Snomed CT (OID: 1.2.752.116.2.1.1) för att beskriva resultat av laboratorieundersökning inom laboratoriemedicin.

OID: 1.2.752.129.5.1.11
Refset-ID: 500081000057104"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Urval fynd bakterieegenskaper laboratoriemedicin )
Logical: Gloo4Urvalfyndbakterieegenskaperlaboratoriemedicin
Id: gloo4-Urval-fynd-bakterieegenskaper-laboratoriemedicin
Title: "Urval fynd bakterieegenskaper laboratoriemedicin "
Description: "Urval ur Snomed CT (OID: 1.2.752.116.2.1.1) för att beskriva resultat av undersökning av egenskaper av bakterier som inte utgör släkte eller art inom laboratoriemedicin.

OID: 1.2.752.129.5.1.8
Refset-ID: 500101000057105"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Urval fynd mikroorganism laboratoriemedicin)
Logical: Gloo4Urvalfyndmikroorganismlaboratoriemedicin
Id: gloo4-Urval-fynd-mikroorganism-laboratoriemedicin
Title: "Urval fynd mikroorganism laboratoriemedicin"
Description: "Urval ur Snomed CT (OID: 1.2.752.116.2.1.1) för att beskriva fynd av mikroorganismer inom laboratoriemedicin.

OID: 1.2.752.129.5.1.9
Refset-ID: 500061000057107"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Urval provbehallare laboratoriemedicin)
Logical: Gloo4Urvalprovbehallarelaboratoriemedicin
Id: gloo4-Urval-provbehallare-laboratoriemedicin
Title: "Urval provbehallare laboratoriemedicin"
Description: "Urval ur Snomed CT (OID: 1.2.752.116.2.1.1) för att beskriva provbehållare inom laboratoriemedicin.

OID: 1.2.752.129.5.1.12
Refset-ID: 500071000057102"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Urval provtyp laboratoriemedicin)
Logical: Gloo4Urvalprovtyplaboratoriemedicin
Id: gloo4-Urval-provtyp-laboratoriemedicin
Title: "Urval provtyp laboratoriemedicin"
Description: "Urval ur Snomed CT (OID: 1.2.752.116.2.1.1) för att beskriva provtyp inom laboratoriemedicin.

OID: 1.2.752.129.5.1.13
Refset-ID: 500121000057102"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Urval tolkning resultat laboratoriemedicin)
Logical: Gloo4Urvaltolkningresultatlaboratoriemedicin
Id: gloo4-Urval-tolkning-resultat-laboratoriemedicin
Title: "Urval tolkning resultat laboratoriemedicin"
Description: "Urval ur Snomed CT (OID: 1.2.752.116.2.1.1)för att beskriva tolkning av fynd inom laboratoriemedicin.

OID: 1.2.752.129.5.1.14
Refset-ID: 500051000057105"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Urval analyskoder laboratoriemedicin)
Logical: Gloo4Urvalanalyskoderlaboratoriemedicin
Id: gloo4-Urval-analyskoder-laboratoriemedicin
Title: "Urval analyskoder laboratoriemedicin"
Description: "Kod för den typ av analys som utförts.   Urval från NPU.

OID: 1.2.752.108.1.1"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: NPU)
Logical: Gloo4NPU
Id: gloo4-NPU
Title: "NPU"
Description: "NPU-systemet (Nomenclature of properties and units) är ett register med systematiska, unika benämningar och koder för laboratorieundersökningar."
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: KV befattning)
Logical: Gloo4KVbefattning
Id: gloo4-KV-befattning
Title: "KV befattning"
Description: "Innehåller ingormation om en vård- och sjukvårdspersonals befattning.

OID: 1.2.752.129.2.2.1.4"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: FHIR Diagnostic Report Status )
Logical: Gloo4FHIRDiagnosticReportStatus
Id: gloo4-FHIR-Diagnostic-Report-Status
Title: "FHIR Diagnostic Report Status "
Description: "Value set från FHIR som specificerar typen av provsvar
OID: 2.16.840.1.113883.4.642.3.235
http://hl7.org/fhir/ValueSet/diagnostic-report-status"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: HSA verksamhetskod)
Logical: Gloo4HSAverksamhetskod
Id: gloo4-HSA-verksamhetskod
Title: "HSA verksamhetskod"
Description: "Kod för typ av verksamhet som den organisatoriska enheten bedriver.

OID: 1.2.752.129.2.2.1.3"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: KV kön)
Logical: Gloo4KVkon
Id: gloo4-KV-kon
Title: "KV kön"
Description: "Anger administrativt kön

OID: 1.2.752.129.2.2.1.1"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: SNOMED-CT SE)
Logical: Gloo4SNOMEDCTSE
Id: gloo4-SNOMED-CT-SE
Title: "SNOMED-CT SE"
Description: "SNOMED CT innehåller en stor mängd kliniska termer.

OID: 1.2.752.116.2.1.1"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: Förekomst av antikropp (titer))
Logical: Gloo4Forekomstavantikropptiter
Id: gloo4-Forekomst-av-antikropp-titer
Title: "Förekomst av antikropp (titer)"
Description: "Supporting logical model generated from gloo4.xmi (source class: Förekomst av antikropp (titer))."
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)


// Supporting logical model generated from gloo4.xmi (source class: RevisionshistorikTA)
Logical: Gloo4RevisionshistorikTA
Id: gloo4-RevisionshistorikTA
Title: "RevisionshistorikTA"
Description: "Supporting logical model generated from gloo4.xmi (source class: RevisionshistorikTA)."
Parent: Base
Characteristics: #can-be-target
* Version40 0..1 string "Source attribute: Version 4.0; type could not be resolved from source model"
* Version40 ^definition = "Ny informationsspecifikation för laboratoriesvar fastställd."
* Version401 0..1 string "Source attribute: Version 4.0.1; type could not be resolved from source model"
* Version401 ^definition = "Uppdaterat samtliga urval."
* Version402 0..1 string "Source attribute: Version 4.0.2; type could not be resolved from source model"
* Version402 ^definition = "Uppdaterad med exempel för resistensbestämning."










































// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall (InstanceOf: Referens, title: "Referensintervall (Gloo4ExReferensintervall)")






































































































































































































































































































































// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall2 (InstanceOf: Referens, title: "Referensintervall (Gloo4ExReferensintervall2)")


















































































































































// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervalltiter (InstanceOf: Referens, title: "Referensintervall (titer)")
// * intervall = "<40 kE/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervalltiter2 (InstanceOf: Referens, title: "Referensintervall (titer) (Gloo4ExReferensintervalltiter2)")
// * intervall = "< 40 kE/L"

















// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBNeutrofilagranulocyterReferensintervall (InstanceOf: Referens, title: "B—Neutrofila granulocyter, Referensintervall")
// * intervall = "1,6-5,9 x10^9/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBEosinofilagranulocyterReferensintervall (InstanceOf: Referens, title: "B—Eosinofila granulocyter, Referensintervall")
// * intervall = "<0,5 x10^9/L"













// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall3 (InstanceOf: Referens, title: "Referensintervall (Gloo4ExReferensintervall3)")
// * intervall = "34-45 g/L"













// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall4 (InstanceOf: Referens, title: "Referensintervall (Gloo4ExReferensintervall4)")
// * intervall = "6,7-14,5 g/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall5 (InstanceOf: Referens, title: "Referensintervall (Gloo4ExReferensintervall5)")
// * intervall = "100-400"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall6 (InstanceOf: Referens, title: "Referensintervall (Gloo4ExReferensintervall6)")
// * intervall = "<56"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall7 (InstanceOf: Referens, title: "Referensintervall (Gloo4ExReferensintervall7)")
// * intervall = "<10.2"

















// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall8 (InstanceOf: Referens, title: "Referensintervall (Gloo4ExReferensintervall8)")
// * intervall = "<0,63"





















































































// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall9 (InstanceOf: Referens, title: "Referensintervall (Gloo4ExReferensintervall9)")














































































// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBBasofilagranulocyterReferensintervall (InstanceOf: Referens, title: "B—Basofila granulocyter, Referensintervall")
// * intervall = "<0,1 x10^9/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBLymfocyterReferensintervall (InstanceOf: Referens, title: "B—Lymfocyter, Referensintervall")
// * intervall = "1,1-3,5 x10^9/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBMonocyterReferensintervall (InstanceOf: Referens, title: "B—Monocyter, Referensintervall")
// * intervall = "0,2-0,8 x10^9/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBLeukocyterReferensintervall (InstanceOf: Referens, title: "B—Leukocyter, Referensintervall")
// * intervall = "3,5-8,8 x10^9/L"













// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall10 (InstanceOf: Referens, title: "Referensintervall (Gloo4ExReferensintervall10)")






































































































































































































































// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBHemoglobinHbReferensintervall (InstanceOf: Referens, title: "B—Hemoglobin (Hb), Referensintervall")
// * intervall = "117-153 g/L"

















































































































































































































































// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall1 (InstanceOf: Referens, title: "Referensintervall 1")














// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervall22 (InstanceOf: Referens, title: "Referensintervall 2")


























































































































































































// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBNeutrofilagranulocyterReferensintervall2 (InstanceOf: Referens, title: "B—Neutrofila granulocyter, Referensintervall (Gloo4ExBNeutrofilagranulocyterReferensintervall2)")
// * intervall = "1,6-5,9 x10^9/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBEosinofilagranulocyterReferensintervall2 (InstanceOf: Referens, title: "B—Eosinofila granulocyter, Referensintervall (Gloo4ExBEosinofilagranulocyterReferensintervall2)")
// * intervall = "<0,5 x10^9/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBBasofilagranulocyterReferensintervall2 (InstanceOf: Referens, title: "B—Basofila granulocyter, Referensintervall (Gloo4ExBBasofilagranulocyterReferensintervall2)")
// * intervall = "<0,1 x10^9/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBLymfocyterReferensintervall2 (InstanceOf: Referens, title: "B—Lymfocyter, Referensintervall (Gloo4ExBLymfocyterReferensintervall2)")
// * intervall = "1,1-3,5 x10^9/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBMonocyterReferensintervall2 (InstanceOf: Referens, title: "B—Monocyter, Referensintervall (Gloo4ExBMonocyterReferensintervall2)")
// * intervall = "0,2-0,8 x10^9/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBLeukocyterReferensintervall2 (InstanceOf: Referens, title: "B—Leukocyter, Referensintervall (Gloo4ExBLeukocyterReferensintervall2)")
// * intervall = "3,5-8,8 x10^9/L"













// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBHemoglobinHbReferensintervall2 (InstanceOf: Referens, title: "B—Hemoglobin (Hb), Referensintervall (Gloo4ExBHemoglobinHbReferensintervall2)")
// * intervall = "117-153 g/L"

























// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBHemoglobinHbReferensintervall3 (InstanceOf: Referens, title: "B—Hemoglobin (Hb), Referensintervall (Gloo4ExBHemoglobinHbReferensintervall3)")
// * intervall = "117 - 153 g/L"

// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExPCRPReferensintervall (InstanceOf: Referens, title: "P—CRP, Referensintervall")
// * intervall = "<8 mg/L"

























// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExPGlukosReferensintervall (InstanceOf: Referens, title: "P—Glukos, Referensintervall")
// * intervall = "4,2-6,3 mmol/L"

// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExBHbA1cIFCCReferensintervall (InstanceOf: Referens, title: "B—HbA1c (IFCC), Referensintervall")
// * intervall = "31-46 mmol/mol"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExPGAD65akIgGELISAReferensintervall (InstanceOf: Referens, title: "P—GAD65-ak (IgG, ELISA), Referensintervall")
// * intervall = "<5 kIE/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExPOcellIA2akReferensintervall (InstanceOf: Referens, title: "P—Ö-cell(IA-2)-ak, Referensintervall")
// * intervall = "<7,5 kIE/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExPCpeptidReferensintervall (InstanceOf: Referens, title: "P—C-peptid, Referensintervall")
// * intervall = "0,37-1,47 nmol/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExPKolesterolReferensintervall (InstanceOf: Referens, title: "P—Kolesterol, Referensintervall")
// * intervall = "3,9-7,8 mmol/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExPHDLkolesterolReferensintervall (InstanceOf: Referens, title: "P—HDL-kolesterol, Referensintervall")
// * intervall = "1,0-2,7 mmol/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExPLDLkolesteroldirektReferensintervall (InstanceOf: Referens, title: "P—LDL-kolesterol, direkt, Referensintervall")
// * intervall = "2,0-5,3 mmol/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExPnonHDLkolesterolReferensintervall (InstanceOf: Referens, title: "P—non-HDL-kolesterol, Referensintervall")
// * intervall = "2,4-6,2 mmol/L"









// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExPTriglyceriderReferensintervall (InstanceOf: Referens, title: "P—Triglycerider, Referensintervall")
// * intervall = "<2,6 mmol/L"





















































































































// Partial example (from an object diagram in gloo4.xmi; Referens is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExReferensintervalltiter3 (InstanceOf: Referens, title: "Referensintervall (titer) (Gloo4ExReferensintervalltiter3)")
// * intervall = "<40 kE/L"













// Partial example (from an object diagram in gloo4.xmi; Analysutrustning : Resurs is now a part of gloo4-Laboratoriesvar-Dokument, so it can no longer be an Instance of its own):
// Instance: Gloo4ExAnalysutrustning (InstanceOf: AnalysutrustningResurs, title: "Analysutrustning")
