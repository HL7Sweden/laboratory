// ─────────────────────────────────────────────────────────────────────────────────────────────
// GLOO 4 information model (GetLaboratoryOrderOutcome 4), as FHIR logical models.
//
// Source: https://github.com/oskthu2/xmi-to-fsh, xmi-input/gloo4.xmi (Visual Paradigm export of
// the GLOO 4 information model), converted with scripts/xmi_to_fsh.py at commit ee5ded04d2e836f905ab4539d39e4f93c7371141.
// The published conversion is at https://oskthu2.github.io/xmi-to-fsh/gloo4/.
//
// Changes made for this guide, and nothing else:
//   - every Logical is prefixed "Gloo4" and every Id "gloo4-", so that the models do not collide
//     with FHIR resource names (the model has classes such as "Patient") or with the profiles;
//   - every example Instance is prefixed "Gloo4Ex", since some share a name with a Logical;
//   - a title that is already used gets the id appended, since the IG Publisher does not allow
//     two resources with the same title;
//   - a definition that is only "-" is replaced by "(No definition in the source model.)".
//
// Which version of the information model this XMI is (and whether it corresponds to GLOO 4.2),
// and which of its parts (the root information model, the concept model "Begrepp", the code
// systems "Kodverk") this guide should publish, are open questions: see the GitHub issues.
// Do not edit the model by hand: fix the source or the converter and convert again.
// ─────────────────────────────────────────────────────────────────────────────────────────────

// Generated automatically from gloo4.xmi — do not edit by hand.
// Re-run scripts/xmi_to_fsh.py to regenerate.

// Root logical model generated from gloo4.xmi (source class: Informationsmodell)
Logical: Gloo4Informationsmodell
Id: gloo4-Informationsmodell
Title: "Informationsmodell"
Description: "Root logical model generated from gloo4.xmi (source class: Informationsmodell)."
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)

// Supporting logical model generated from gloo4.xmi (source class: Laboratoriesvar : Dokument)
Logical: Gloo4LaboratoriesvarDokument
Id: gloo4-Laboratoriesvar-Dokument
Title: "Laboratoriesvar : Dokument"
Description: "Klassen Laboratoriesvar håller information om laboratoriesvaret."
Parent: Base
Characteristics: #can-be-target
* _id 1..1 Gloo4II "Source attribute: id; renamed from reserved FSH name 'id'"
* _id ^definition = "Angivelse av identitetsbeteckning för laboratoriesvaret."
* laboratorieId 0..1 Gloo4II "Source attribute: laboratorie-id"
* laboratorieId ^definition = "Angivelse av identitetsbeteckning för laboratoriets arbetsorder.

Benämns även som LID."
* typ 1..1 Gloo4CV "Source attribute: typ"
* typ ^definition = "Kod för typ av laboratoriesvar.

Preliminär/delsvar/slutsvar."
* text 0..1 Gloo4ST "Source attribute: text"
* text ^definition = "Angivelse av utlåtande eller kommentar avseende laboratoriesvaret."
* svarstidpunkt 1..1 Gloo4TS "Source attribute: svarstidpunkt"
* svarstidpunkt ^definition = "Angivelse av den tidpunkt då laboratoriesvaret skapades."
* arAnsvarigForInnehalletI 1..1 Gloo4OrganisatoriskenhetOrganisatoriskenhet "Source attribute: är ansvarig för innehållet i"
* harSvarsmottagande 1..1 Gloo4OrganisatoriskenhetOrganisatoriskenhet "Source attribute: har svarsmottagande"
* bestarAv 0..* Gloo4Analysgrupp "Source attribute: består av"
* avser 1..1 Gloo4PatientPatient "Source attribute: avser"
* harMottgares 0..1 Gloo4SigneringDeltagande "Source attribute: har mottgares"
* harAnsvarigs 0..* Gloo4SigneringDeltagande "Source attribute: har ansvarigs"
* innehaller 0..1 Gloo4Kontaktinformation "Source attribute: innehåller"
* harMedicinsktAnsvarig 1..1 Gloo4HalsoochsjukvardspersonalHalsoochsjukvardspersonal "Source attribute: har medicinskt ansvarig"
* besvarar 0..1 Gloo4RemissDokument "Source attribute: besvarar"

// Supporting logical model generated from gloo4.xmi (source class: Analysgrupp)
Logical: Gloo4Analysgrupp
Id: gloo4-Analysgrupp
Title: "Analysgrupp"
Description: "Klassen Analysgrupp grupperar ett antal analyser som utförs på ett eller flera prov från samma patient och som man väljer att betrakta som en enhet."
Parent: Base
Characteristics: #can-be-target
* namn 0..1 Gloo4ST "Source attribute: namn"
* namn ^definition = "Angivelse av namn eller benämning på en analysgrupp"
* listkod 0..1 Gloo4CV "Source attribute: listkod"
* listkod ^definition = "Kod för en analysgrupp."
* gruppkommentar 0..1 Gloo4ST "Source attribute: gruppkommentar"
* gruppkommentar ^definition = "Angivelse av kommentar för hela analysgruppen."
* bestarAv 1..1 Gloo4LaboratoriesvarDokument "Source attribute: består av"
* bestarAv2 1..* Gloo4LaboratorieanalysAktivitet "Source attribute: består av"

// Supporting logical model generated from gloo4.xmi (source class: Prov : Resurs)
Logical: Gloo4ProvResurs
Id: gloo4-Prov-Resurs
Title: "Prov : Resurs"
Description: "Klassen Prov håller information om ett prov."
Parent: Base
Characteristics: #can-be-target
* _id 0..1 Gloo4II "Source attribute: id; renamed from reserved FSH name 'id'"
* _id ^definition = "Angivelse av identitetsbeteckning för ett prov."
* material 1..1 Gloo4CVCWE "Source attribute: material"
* material ^definition = "Kod för typ av provmaterial.

Koden för provmaterial kan även innefatta information om provtagningsmetod.
Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* provtagningstidpunkt 1..1 Gloo4TS "Source attribute: provtagningstidpunkt"
* provtagningstidpunkt ^definition = "Angivelse av den tidpunkt då ett prov är taget."
* anatomiskLokalisation 0..1 Gloo4CVCWE "Source attribute: anatomisk lokalisation"
* anatomiskLokalisation ^definition = "Kod som anger var provet är taget.

Exempel: höger arm, vänster njure.
Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* kommentar 0..1 Gloo4ST "Source attribute: kommentar"
* kommentar ^definition = "Angivelse av kommentar om enskilt prov."
* forvarasI 0..* Gloo4ProvbehallareResurs "Source attribute: förvaras i"
* avser 0..* Gloo4ProvrelateradaktivitetAktivitet "Source attribute: avser"
* avser2 0..* Gloo4LaboratorieanalysAktivitet "Source attribute: avser"

// Supporting logical model generated from gloo4.xmi (source class: Laboratorieanalys : Aktivitet)
Logical: Gloo4LaboratorieanalysAktivitet
Id: gloo4-Laboratorieanalys-Aktivitet
Title: "Laboratorieanalys : Aktivitet"
Description: "Klassen Laboratorieanalys håller information om en analys"
Parent: Base
Characteristics: #can-be-target
* _id 0..1 Gloo4II "Source attribute: id; renamed from reserved FSH name 'id'"
* _id ^definition = "Angivelse av identitetsbeteckning för en laboratorieanalys."
* status 1..1 Gloo4CV "Source attribute: status"
* status ^definition = "Kod för analysens status."
* kod 1..1 Gloo4CVCWE "Source attribute: kod"
* kod ^definition = "Kod för den typ av analys som utförts.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* tid 0..1 Gloo4TS "Source attribute: tid"
* tid ^definition = "Angivelse av tidpunkt då analysen utfördes."
* metod 0..1 Gloo4CVCWE "Source attribute: metod"
* metod ^definition = "Kod för den typ av tillvägagångssätt för utförandet av analysen som avses.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* kommentar 0..1 Gloo4ST "Source attribute: kommentar"
* kommentar ^definition = "Angivelse av kommentar för en enskild analys."
* ackrediteradMetod 0..1 Gloo4BL "Source attribute: ackrediterad metod"
* ackrediteradMetod ^definition = "Angivelse av om analysmetoden är ackrediterad eller inte."
* bestarAv 1..1 Gloo4Analysgrupp "Source attribute: består av"
* harAnvant 0..* Gloo4AnalysutrustningResurs "Source attribute: har använt"
* harUtforande 0..1 Gloo4OrganisatoriskenhetOrganisatoriskenhet "Source attribute: har utförande"
* harResultat 0..* Gloo4LaboratorieanalysresultatObservation "Source attribute: har resultat"
* avser 0..* Gloo4ProvResurs "Source attribute: avser"
* foranlederFordjupad 1..1 Gloo4LaboratorieanalysresultatObservation "Source attribute: föranleder fördjupad"

// Supporting logical model generated from gloo4.xmi (source class: Laboratorieanalysresultat : Observation)
Logical: Gloo4LaboratorieanalysresultatObservation
Id: gloo4-Laboratorieanalysresultat-Observation
Title: "Laboratorieanalysresultat : Observation"
Description: "Klassen Laboratorieanalysresultat håller information om resultat av en utförd analys.

Detta resultat kan exempelvis bestå av ett mätvärde inom laboratoriedisciplinen kemi, ett fynd av en viss bakterieart eller en textuell beskrivning av analysresultatet. Utöver detta kan en kommentar avseende analysresultatet anges separat."
Parent: Base
Characteristics: #can-be-target
* typ 0..1 Gloo4CV "Source attribute: typ"
* typ ^definition = "Kod för typ av laboratorieanalysresultat."
* varde 1..1 string "Source attribute: värde"
* varde ^definition = "Angivelse av utfall av en utförd analys.

PQ|IVL<PQ>|ST|CV"
* kommentar 0..1 Gloo4ST "Source attribute: kommentar"
* kommentar ^definition = "Angivelse av kommentar som rör laboratorieanalysresultatet."
* tolkning 0..* Gloo4CV "Source attribute: tolkning"
* tolkning ^definition = "Kod för en tolkning av laboratorieanalysresultatet.  

En sådan tolkning kan vara att analysresultatet ligger utanför aktuellt referensintervall, vilket även benämns som patologisk markör."
* negation 1..1 Gloo4BL "Source attribute: negation"
* harResultat 1..1 Gloo4LaboratorieanalysAktivitet "Source attribute: har resultat"
* foranlederFordjupad 0..* Gloo4LaboratorieanalysAktivitet "Source attribute: föranleder fördjupad"
* jamforsMed 0..1 Gloo4Referens "Source attribute: jämförs med"
* harMottagares 0..1 Gloo4SigneringDeltagande "Source attribute: har mottagares"
* harUtforares 0..1 Gloo4SigneringDeltagande "Source attribute: har utförares"

// Supporting logical model generated from gloo4.xmi (source class: Referens)
Logical: Gloo4Referens
Id: gloo4-Referens
Title: "Referens"
Description: "Klassen Referens håller information om vilket referensintervall eller referensvärde som gäller för ett resultat."
Parent: Base
Characteristics: #can-be-target
* intervall 0..1 string "Source attribute: intervall"
* intervall ^definition = "Angivelse av referensintervall som numeriskt värde av mätvärden. Ett referensvärde anges genom att antingen ange ett intervall från det lägre värdet 0 till det högre värdet som sätts till referensvärdet, alternativt från referensvärde som start på intervallet utan angivelse av intervallets slut för att ange att normalvärde ligger över referensvärdet.

Ett och endast ett av attributen intervall eller text ska anges."
* text 0..1 Gloo4ST "Source attribute: text"
* text ^definition = "Textuell beskrivning av referensintervall.

Ett och endast ett av attributen intervall eller text ska anges."
* population 0..1 Gloo4ST "Source attribute: population"
* population ^definition = "Angivelse av den referenspopulation som ligger till grund för angivet referensintervall."
* kommentar 0..1 Gloo4ST "Source attribute: kommentar"
* kommentar ^definition = "Angivelse av kommentar för det angivna referensintervallet."
* jamforsMed 0..* Gloo4LaboratorieanalysresultatObservation "Source attribute: jämförs med"

// Supporting logical model generated from gloo4.xmi (source class: Remiss : Dokument)
Logical: Gloo4RemissDokument
Id: gloo4-Remiss-Dokument
Title: "Remiss : Dokument"
Description: "Klassen Remiss håller information om den remiss som ligger till grund för svaret."
Parent: Base
Characteristics: #can-be-target
* remissId 1..1 Gloo4II "Source attribute: remiss-id"
* remissId ^definition = "Angivelse av identitetsbeteckning för remissen.

Benämns även RID."
* remisstidpunkt 1..1 Gloo4TS "Source attribute: remisstidpunkt"
* remisstidpunkt ^definition = "Angivelse av tidpunkt för när en viss remissversion skapades."
* versionsnummer 0..1 Gloo4INT "Source attribute: versionsnummer"
* versionsnummer ^definition = "Angivelse av löpnummer för remissversion.

Varje ny version av en remiss behåller ursprungligt remiss-id och kan därför refereras av övriga versioner av samma remiss."
* fragestallning 0..1 Gloo4ST "Source attribute: frågeställning"
* fragestallning ^definition = "Angivelse av remissens frågeställning."
* efterfragadTjanst 0..* Gloo4CVCWE "Source attribute: efterfrågad tjänst"
* efterfragadTjanst ^definition = "Kod för typ av tjänst som efterfrågas i remissen.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* kommentarFranBestallare 0..1 Gloo4ST "Source attribute: kommentar från beställare"
* kommentarFranBestallare ^definition = "Kommentar på beställningen av laboratorieundersökningen."
* medicinskInformation 0..1 Gloo4ST "Source attribute: medicinsk information"
* medicinskInformation ^definition = "Medicinsk information som angetts i beställningen relaterad till laboratorieundersökningen."
* besvarar 0..* Gloo4LaboratoriesvarDokument "Source attribute: besvarar"
* harRemittent 0..1 Gloo4HalsoochsjukvardspersonalHalsoochsjukvardspersonal "Source attribute: har remittent"

// Supporting logical model generated from gloo4.xmi (source class: Patient : Patient)
Logical: Gloo4PatientPatient
Id: gloo4-Patient-Patient
Title: "Patient : Patient"
Description: "Klassen Patient håller information om en person som erhåller eller är registrerad för att erhålla hälso- och sjukvård."
Parent: Base
Characteristics: #can-be-target
* _id 0..1 Gloo4II "Source attribute: id; renamed from reserved FSH name 'id'"
* _id ^definition = "Angivelse av identitetsbeteckning för patient.

Detta kan vara av typen personnummer, samordningsnummer eller reservnummer."
* avser 0..* Gloo4LaboratoriesvarDokument "Source attribute: avser"
* antarRollen 1..1 Gloo4PersonPerson "Source attribute: antar rollen"

// Supporting logical model generated from gloo4.xmi (source class: Signering : Deltagande)
Logical: Gloo4SigneringDeltagande
Id: gloo4-Signering-Deltagande
Title: "Signering : Deltagande"
Description: "Klassen Signering håller information om tidsangivelse då ett relaterat objekt är signerat.
Inom laboratoriedomänen finns det fyra olika typer av signering. Signeringen avser hela laboratoriesvaret eller enskilda analyser.
1. Laboratoriesvaret signeras av en medicinskt ansvarig hälso- och sjukvårdspersonal på den ansvariga enheten.
Den ansvariga enheten kan vara den remissvarsmottagande enheten eller den utförande enheten (exempelvis vid patientnära analyser).
2. En enskild analys signeras av den hälso- och sjukvårdspersonal som utför analysen.
3. Laboratoriesvaret signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när det förs in i patientjournalen.
4. En enskild analys signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när den förs in i patientjournalen."
Parent: Base
Characteristics: #can-be-target
* tidpunkt 1..1 Gloo4TS "Source attribute: tidpunkt"
* tidpunkt ^definition = "Angivelse av tidpunkt då signering genomfördes."
* harMottgares 0..1 Gloo4LaboratoriesvarDokument "Source attribute: har mottgares"
* harAnsvarigs 0..1 Gloo4LaboratoriesvarDokument "Source attribute: har ansvarigs"
* harMottagares 0..1 Gloo4LaboratorieanalysresultatObservation "Source attribute: har mottagares"
* harUtforares 0..1 Gloo4LaboratorieanalysresultatObservation "Source attribute: har utförares"
* utforsAv 1..1 Gloo4HalsoochsjukvardspersonalHalsoochsjukvardspersonal "Source attribute: utförs av"

// Supporting logical model generated from gloo4.xmi (source class: Hälso- och sjukvårdspersonal : Hälso- och sjukvårdspersonal)
Logical: Gloo4HalsoochsjukvardspersonalHalsoochsjukvardspersonal
Id: gloo4-Halso--och-sjukvardspersonal-Halso--och-sjukvardsperson
Title: "Hälso- och sjukvårdspersonal : Hälso- och sjukvårdspersonal"
Description: "Klassen hälso- och sjukvårdspersonal håller information om person som i sitt yrke utför hälso- och sjukvård.
Hälso- och sjukvårdspersonal är oftast anställd av en vårdgivare. En vårdgivare kan ha anställd hälso- och sjukvårdspersonal, och ibland, som till exempel för enskild näringsidkare, kan rollerna sammanfalla."
Parent: Base
Characteristics: #can-be-target
* _id 0..1 Gloo4II "Source attribute: id; renamed from reserved FSH name 'id'"
* _id ^definition = "Angivelse av identitetsbeteckning för hälso- och sjukvårdspersonal."
* namn 0..1 Gloo4ST "Source attribute: namn"
* namn ^definition = "Angivelse av personnamn sammanslaget enligt formatet \"Mellannamn Efternamn, Förnamn\".

Om flera namn av samma typ förekommer ska dessa separeras med mellanslag."
* befattning 0..1 Gloo4CVCWE "Source attribute: befattning"
* befattning ^definition = "Kod för hälso- och sjukvårdspersonalens befattning.
Om möjligt ska KV Befattning användas (notera dock att befattning INTE alltid kan jämställas med roll i detta avseende).

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* harMedicinsktAnsvarig 0..* Gloo4LaboratoriesvarDokument "Source attribute: har medicinskt ansvarig"
* utforsAv 0..* Gloo4SigneringDeltagande "Source attribute: utförs av"
* harRemittent 0..* Gloo4RemissDokument "Source attribute: har remittent"
* harUppdragFor 0..* Gloo4OrganisatoriskenhetOrganisatoriskenhet "Source attribute: har uppdrag för"

// Supporting logical model generated from gloo4.xmi (source class: Organisatorisk enhet : Organisatorisk enhet)
Logical: Gloo4OrganisatoriskenhetOrganisatoriskenhet
Id: gloo4-Organisatorisk-enhet-Organisatorisk-enhet
Title: "Organisatorisk enhet : Organisatorisk enhet"
Description: "Klassen Organisatorisk enhet håller information om formellt bildade enheter som tillhör en organisation."
Parent: Base
Characteristics: #can-be-target
* _id 1..1 Gloo4II "Source attribute: id; renamed from reserved FSH name 'id'"
* _id ^definition = "Angivelse av identitetsbeteckning för den organisatoriska enheten.

Är alltid ett HSA-id."
* namn 0..1 Gloo4ST "Source attribute: namn"
* namn ^definition = "Angivelse av namn på den organisatoriska enheten."
* typAvVerksamhet 0..* Gloo4CV "Source attribute: typ av verksamhet"
* typAvVerksamhet ^definition = "Kod för typ av verksamhet som den organisatoriska enheten bedriver."
* arAnsvarigForInnehalletI 0..* Gloo4LaboratoriesvarDokument "Source attribute: är ansvarig för innehållet i"
* harSvarsmottagande 0..* Gloo4LaboratoriesvarDokument "Source attribute: har svarsmottagande"
* harUtforande 0..* Gloo4LaboratorieanalysAktivitet "Source attribute: har utförande"
* harUppdragFor 0..* Gloo4HalsoochsjukvardspersonalHalsoochsjukvardspersonal "Source attribute: har uppdrag för"

// Supporting logical model generated from gloo4.xmi (source class: Analysutrustning : Resurs)
Logical: Gloo4AnalysutrustningResurs
Id: gloo4-Analysutrustning-Resurs
Title: "Analysutrustning : Resurs"
Description: "Klassen Analysutrustning håller information om den utrustning som använts för att utföra en analys."
Parent: Base
Characteristics: #can-be-target
* _id 0..1 Gloo4II "Source attribute: id; renamed from reserved FSH name 'id'"
* _id ^definition = "Identitetsbeteckning för en analysutrustning.Id identifierar unikt en viss instans av utrustning,till skillnad från attributet typ som identifierar en typ eller modellbeteckning."
* typ 0..1 Gloo4CVCWE "Source attribute: typ"
* typ ^definition = "Typ eller modellbeteckning

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* beskrivning 0..1 Gloo4ST "Source attribute: beskrivning"
* beskrivning ^definition = "(No definition in the source model.)"
* harAnvant 0..* Gloo4LaboratorieanalysAktivitet "Source attribute: har använt"

// Supporting logical model generated from gloo4.xmi (source class: Provbehållare : Resurs)
Logical: Gloo4ProvbehallareResurs
Id: gloo4-Provbehallare-Resurs
Title: "Provbehållare : Resurs"
Description: "Klassen Provbehållare håller information om den eller de provbehållare som provet förvaras i."
Parent: Base
Characteristics: #can-be-target
* _id 0..* Gloo4II "Source attribute: id; renamed from reserved FSH name 'id'"
* _id ^definition = "Angivelse av identitetsbeteckning för en provbehållare."
* typ 1..1 Gloo4CV "Source attribute: typ"
* typ ^definition = "Kod för typ av provbehållare.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* forvarasI 0..* Gloo4ProvResurs "Source attribute: förvaras i"

// Supporting logical model generated from gloo4.xmi (source class: Kontaktinformation)
Logical: Gloo4Kontaktinformation
Id: gloo4-Kontaktinformation
Title: "Kontaktinformation"
Description: "Klassen Kontaktinformation håller information om vart eller till vem vården kan vända sig vid frågor om laboratoriesvaret."
Parent: Base
Characteristics: #can-be-target
* text 1..1 Gloo4ST "Source attribute: text"
* text ^definition = "Textuell beskrivning av kontaktinformation.  

Det kan t.ex. vara telefonnummer och öppettider till en kundtjänst, ett namn på en kontaktperson."
* innehaller 1..1 Gloo4LaboratoriesvarDokument "Source attribute: innehåller"

// Supporting logical model generated from gloo4.xmi (source class: Provrelaterad aktivitet: Aktivitet)
Logical: Gloo4ProvrelateradaktivitetAktivitet
Id: gloo4-Provrelaterad-aktivitet-Aktivitet
Title: "Provrelaterad aktivitet: Aktivitet"
Description: "Klassen Provrelaterad aktivitet håller information om aktiviteter relaterade till hantering av prov.
Inkluderar även t.ex. aktiviteter i samband med transport, frysning, förvaring, bearbetning och delning i sekundärprov."
Parent: Base
Characteristics: #can-be-target
* kod 1..1 Gloo4CVCWE "Source attribute: kod"
* kod ^definition = "Kod för provrelaterad aktivitet.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* tid 1..1 string "Source attribute: tid"
* tid ^definition = "Angivelse av tid eller tidsintervall då den provrelaterade aktiviteten utfördes."
* metod 0..1 Gloo4CVCWE "Source attribute: metod"
* metod ^definition = "Kod för metod för provrelaterad aktivitet.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* avser 1..* Gloo4ProvResurs "Source attribute: avser"

// Supporting logical model generated from gloo4.xmi (source class: Person : Person)
Logical: Gloo4PersonPerson
Id: gloo4-Person-Person
Title: "Person : Person"
Description: "Supporting logical model generated from gloo4.xmi (source class: Person : Person)."
Parent: Base
Characteristics: #can-be-target
* _id 0..1 Gloo4II "Source attribute: id; renamed from reserved FSH name 'id'"
* namn 0..1 Gloo4ST "Source attribute: namn"
* namn ^definition = "Angivelse av personnamn sammanslaget enligt formatet \"Mellannamn Efternamn, Förnamn\".

Om flera namn av samma typ förekommer ska dessa separeras med mellanslag."
* fodelsetidpunkt 0..1 Gloo4TS "Source attribute: födelsetidpunkt"
* fodelsetidpunkt ^definition = "Angivelse av datum och eventuell tidpunkt då patienten är född.

Ska användas om patienten inte har personnummer samt i vissa fall för spädbarn. Om fullständigt födelsedatum inte är känt, anges uppskattad födelsetid. Exakt klockslag kan vara intressant för nyfödda barn, men formatet tillåter lägre precision:
Format: SSÅÅMMDDThhmmss, SSÅÅMMDDThhmm, SSÅÅMMDD, SSÅÅMM"
* kon 0..1 Gloo4CV "Source attribute: kön"
* kon ^definition = "Kod för patientens kön enligt folkbokföringen."
* antarRollen 1..1 Gloo4PatientPatient "Source attribute: antar rollen"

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

// Supporting logical model generated from gloo4.xmi (source class: CV)
Logical: Gloo4CV
Id: gloo4-CV
Title: "CV"
Description: "Kodade värden"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)

// Supporting logical model generated from gloo4.xmi (source class: II)
Logical: Gloo4II
Id: gloo4-II
Title: "II"
Description: "Unik Identifierare"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)

// Supporting logical model generated from gloo4.xmi (source class: INT)
Logical: Gloo4INT
Id: gloo4-INT
Title: "INT"
Description: "Ental"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)

// Supporting logical model generated from gloo4.xmi (source class: IVL<PQ>)
Logical: Gloo4IVLPQ
Id: gloo4-IVL-PQ
Title: "IVL<PQ>"
Description: "Interval av PQ"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)

// Supporting logical model generated from gloo4.xmi (source class: PQ)
Logical: Gloo4PQ
Id: gloo4-PQ
Title: "PQ"
Description: "Värde samt enhet enligt unified codes for units of measure (UCUM)"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)

// Supporting logical model generated from gloo4.xmi (source class: ST)
Logical: Gloo4ST
Id: gloo4-ST
Title: "ST"
Description: "Textsträng"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)

// Supporting logical model generated from gloo4.xmi (source class: TS)
Logical: Gloo4TS
Id: gloo4-TS
Title: "TS"
Description: "Tidpunkt"
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)

// Supporting logical model generated from gloo4.xmi (source class: CV CWE)
Logical: Gloo4CVCWE
Id: gloo4-CV-CWE
Title: "CV CWE"
Description: "Kodade värden som tillåter text som alternativ."
Parent: Base
Characteristics: #can-be-target
// (no attributes found on this class in the source XMI)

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

// Supporting logical model generated from gloo4.xmi (source class: BL)
Logical: Gloo4BL
Id: gloo4-BL
Title: "BL"
Description: "Booleskt värde"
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

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat SIR")
// * varde = "131196009 | mottaglig |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Odlingforekomstavmikroorganism (InstanceOf: LaboratorieanalysAktivitet, title: "Odling/förekomst av mikroorganism")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Fyndforekomstavmikroorganism (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd/förekomst av mikroorganism")
// * varde = "{kod från urval fynd*, alternativt fritext} [1]"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatSIR2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat SIR")
// * varde = "{kod från 500041000057108 | urval fynd resistens laboratoriemedicin |} [1]"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: ResistensSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Resistens SIR")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatMIC (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat MIC")
// * varde = "{MIC-värde} [1]"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: ResistensMIC (InstanceOf: LaboratorieanalysAktivitet, title: "Resistens MIC")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Ingetfyndforekomstavmikroorganism (InstanceOf: LaboratorieanalysresultatObservation, title: "Inget fynd/förekomst av mikroorganism")
// * varde = "{kod från urval fynd*, alternativt fritext} [1]"

Instance: Gloo4ExReferensintervall
InstanceOf: Gloo4Referens
Title: "Referensintervall (Gloo4ExReferensintervall)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Koncentrationsbestamning (InstanceOf: LaboratorieanalysresultatObservation, title: "Koncentrationsbestämning")
// * varde = "{koncentration av mikroorganismer} [1]"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Koncentrationsbestamning2 (InstanceOf: LaboratorieanalysAktivitet, title: "Koncentrationsbestämning")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: OdlingForekomstanaerob (InstanceOf: LaboratorieanalysAktivitet, title: "Odling/Förekomst anaerob")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov2 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: SulfametoxazolTrimetoprimSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Sulfametoxazol + Trimetoprim (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatSulfametoxazolTrimetoprimSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Sulfametoxazol + Trimetoprim (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov3 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: FyndavStaphylococcusaureus (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd av Staphylococcus aureus")
// * varde = "3092008 | Staphylococcus aureus |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatAmikacinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Amikacin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: AmikacinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Amikacin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: DaptomycinMIC (InstanceOf: LaboratorieanalysAktivitet, title: "Daptomycin (MIC)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatDaptomycinMIC (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Daptomycin (MIC)")
// * varde = "0.75 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: KlindamycinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Klindamycin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatKlindamycinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Klindamycin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: DaptomycinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Daptomycin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: OdlingForekomstaerob (InstanceOf: LaboratorieanalysAktivitet, title: "Odling/Förekomst  aerob")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: OdlingForekomst (InstanceOf: LaboratorieanalysAktivitet, title: "Odling/Förekomst")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov4 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: FyndavgruppCstreptokocker (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd av grupp C-streptokocker")
// * varde = "89181007 | grupp C-streptokocker |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatPenicillinVSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Penicillin V (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PenicillinVSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Penicillin V (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: KlindamycinSIR2 (InstanceOf: LaboratorieanalysAktivitet, title: "Klindamycin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatKlindamycinSIR2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Klindamycin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: FyndavgruppBstreptokocker (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd av grupp B-streptokocker")
// * varde = "43492007 | grupp B-streptokocker |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: AmpicillinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Ampicillin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatAmpicillinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Ampicillin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Fyndavgramnegativblandflora (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd av gramnegativ blandflora")
// * varde = "ST:\"Gramnegativ blandflora\""

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: OdlingForekomst2 (InstanceOf: LaboratorieanalysAktivitet, title: "Odling/Förekomst")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov5 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: FyndavEnterococcusfaecalis (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd av Enterococcus faecalis")
// * varde = "78065002 | Enterococcus faecalis |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatPiperacillinTazobaktamSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Piperacillin+Tazobaktam (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PiperacillinTazobaktamSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Piperacillin+Tazobaktam (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatCiprofloxacinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Ciprofloxacin (SIR)")
// * varde = "30714006 | resistent (R) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CiprofloxaxinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Ciprofloxaxin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: AmoxicillinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Amoxicillin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: KoncentrationsbestamningavEnterococcusfaecalis (InstanceOf: LaboratorieanalysresultatObservation, title: "Koncentrationsbestämning av Enterococcus faecalis")
// * varde = "100 000 CFU/ml"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: KoncentrationsbestamningavEnterococcusfaecalis2 (InstanceOf: LaboratorieanalysAktivitet, title: "Koncentrationsbestämning av Enterococcus faecalis")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatAmoxicillin (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Amoxicillin")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: TrimetoprimSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Trimetoprim (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatTrimetoprimSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Trimetoprim (SIR)")
// * varde = "264841006 | intermediär känslighet (I) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: FyndavEscherichiacoli (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd av Escherichia coli")
// * varde = "112283007 | Escherichia coli |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: KoncentrationsbestamningavEscherichiacoli (InstanceOf: LaboratorieanalysAktivitet, title: "Koncentrationsbestämning av Escherichia coli")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: AmoxicillinKlavulansyraSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Amoxicillin+Klavulansyra (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: KoncentrationsbestamningavEscherichiacoli2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Koncentrationsbestämning av Escherichia coli")
// * varde = "100 000 CFU/ml"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatAmoxicillinKlavulansyraSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Amoxicillin+Klavulansyra (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: MecillinamSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Mecillinam (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatMecillinamSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Mecillinam (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: NitrofurantoinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Nitrofurantoin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatNitrofurantoinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Nitrofurantoin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: TrimetoprimSIR2 (InstanceOf: LaboratorieanalysAktivitet, title: "Trimetoprim (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatTrimetoprimSIR2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Trimetoprim (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp2 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: MRSAscreening (InstanceOf: LaboratorieanalysresultatObservation, title: "MRSA screening")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: MRSAscreening2 (InstanceOf: LaboratorieanalysAktivitet, title: "MRSA screening")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov6 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatKlindamycinSIR3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Klindamycin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: KlindamycinSIR3 (InstanceOf: LaboratorieanalysAktivitet, title: "Klindamycin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatSulfametoxazolTrimetoprimSIR2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Sulfametoxazol+Trimetoprim (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: SulfametoxazolTrimetoprimSIR2 (InstanceOf: LaboratorieanalysAktivitet, title: "Sulfametoxazol+Trimetoprim (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatRifampicinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Rifampicin (SIR)")
// * varde = "30714006 | resistent (R) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: RifampicinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Rifampicin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatMupirocinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Mupirocin (SIR)")
// * varde = "264841006 | intermediär känslighet (I) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: MupirocinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Mupirocin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: MRSAodling (InstanceOf: LaboratorieanalysAktivitet, title: "MRSA odling")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: MRSAodling2 (InstanceOf: LaboratorieanalysresultatObservation, title: "MRSA odling")
// * varde = "115329001 | meticillinresistenta Staphylococcus aureus |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp3 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: VREscreening (InstanceOf: LaboratorieanalysresultatObservation, title: "VRE screening")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: VREscreeningvanADNA (InstanceOf: LaboratorieanalysAktivitet, title: "VRE screening, vanA DNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov7 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatTeikoplaninMIC (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Teikoplanin (MIC)")
// * varde = ">256 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: TeikoplaninMIC (InstanceOf: LaboratorieanalysAktivitet, title: "Teikoplanin (MIC)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatVankomycinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Vankomycin (SIR)")
// * varde = "30714006 | resistent (R) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: VankomycinMIC (InstanceOf: LaboratorieanalysAktivitet, title: "Vankomycin (MIC)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatTeikoplaninSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Teikoplanin (SIR)")
// * varde = "30714006 | resistent (R) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: TeikoplaninSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Teikoplanin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatVankomycinMIC (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Vankomycin (MIC)")
// * varde = " >256 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: VankomycinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Vankomycin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp4 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Analysresultat (InstanceOf: LaboratorieanalysresultatObservation, title: "Analysresultat")
// * varde = "{kod från urval fynd*, alternativt mätvärde eller fritext} [1]"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Analys (InstanceOf: LaboratorieanalysAktivitet, title: "Analys")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov8 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall2
InstanceOf: Gloo4Referens
Title: "Referensintervall (Gloo4ExReferensintervall2)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHBsag (InstanceOf: LaboratorieanalysresultatObservation, title: "P-HBs-ag")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHepatitBHBsag (InstanceOf: LaboratorieanalysAktivitet, title: "P—Hepatit B, HBs-ag")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov9 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHepatitBHBsak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Hepatit B, HBs-ak")
// * varde = "77 IU/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHepatitBHBsak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Hepatit B, HBs-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHepatitBHBcak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Hepatit B, HBc-ak")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHepatitBHBcak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Hepatit B, HBc-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp5 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHIV12akag (InstanceOf: LaboratorieanalysresultatObservation, title: "P—HIV 1+2-ak+ag")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHIV12akag2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—HIV 1+2-ak+ag")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov10 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHIV12akkonfirm (InstanceOf: LaboratorieanalysresultatObservation, title: "P—HIV 1+2-ak, konfirm")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHIV12akkonfirm2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—HIV 1+2-ak, konfirm")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHIV1agp24 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—HIV 1-ag p24")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHIV1agp242 (InstanceOf: LaboratorieanalysAktivitet, title: "P—HIV 1-ag p24")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp6 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: NfRSvirusRNA (InstanceOf: LaboratorieanalysresultatObservation, title: "Nf—RS-virus-RNA")
// * varde = "260415000 | inte påvisad |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: NfRSvirusRNA2 (InstanceOf: LaboratorieanalysAktivitet, title: "Nf—RS-virus-RNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov11 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: NfInfluensaARNA (InstanceOf: LaboratorieanalysresultatObservation, title: "Nf—Influensa A-RNA")
// * varde = "260373001 | påvisad |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: NfInfluensaARNA2 (InstanceOf: LaboratorieanalysAktivitet, title: "Nf—Influensa A-RNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: NfInfluensaBRNA (InstanceOf: LaboratorieanalysresultatObservation, title: "Nf—Influensa B-RNA")
// * varde = "260415000 | inte påvisad |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: NfInfluensaBRNA2 (InstanceOf: LaboratorieanalysAktivitet, title: "Nf—Influensa B-RNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: HPVtypning (InstanceOf: LaboratorieanalysresultatObservation, title: "HPV typning")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: HPVtypning2 (InstanceOf: LaboratorieanalysAktivitet, title: "HPV typning")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov12 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: BedomningANAAnalysgrupp (InstanceOf: Analysgrupp, title: "Bedömning ANA, Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PANAIgGIF (InstanceOf: LaboratorieanalysresultatObservation, title: "P—ANA (IgG, IF)")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PANAIgGIF2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—ANA (IgG, IF)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov13 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PSSARo60akIgG (InstanceOf: LaboratorieanalysresultatObservation, title: "P—SSA/Ro60-ak (IgG)")
// * varde = "62 kE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PSSARo60akIgG2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—SSA/Ro60-ak (IgG)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PSSARo52akIgG (InstanceOf: LaboratorieanalysresultatObservation, title: "P—SSA/Ro52-ak (IgG)")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PSSARo52akIgG2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—SSA/Ro52-ak (IgG)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PSSBakIgG (InstanceOf: LaboratorieanalysresultatObservation, title: "P—SSB-ak (IgG)")
// * varde = "69 kE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PSSBakIgG2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—SSB-ak (IgG)")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervalltiter
InstanceOf: Gloo4Referens
Title: "Referensintervall (titer)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<40 kE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PdsDNAakIgG (InstanceOf: LaboratorieanalysresultatObservation, title: "P—ds-DNA-ak (IgG)")
// * varde = "<40 kE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PdsDNAakIgG2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—ds-DNA-ak (IgG)")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervalltiter2
InstanceOf: Gloo4Referens
Title: "Referensintervall (titer) (Gloo4ExReferensintervalltiter2)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "< 40 kE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp7 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BNeutrofilagranulocyter (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Neutrofila granulocyter")
// * varde = "6,3 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BNeutrofilagranulocyter2 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Neutrofila granulocyter")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov1 (InstanceOf: ProvResurs, title: "Prov 1")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBNeutrofilagranulocyterReferensintervall
InstanceOf: Gloo4Referens
Title: "B—Neutrofila granulocyter, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "1,6-5,9 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BEosinofilagranulocyter (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Eosinofila granulocyter")
// * varde = "0,3 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BEosinofilagranulocyter2 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Eosinofila granulocyter")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBEosinofilagranulocyterReferensintervall
InstanceOf: Gloo4Referens
Title: "B—Eosinofila granulocyter, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<0,5 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PAlbumin (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Albumin")
// * varde = "24 g/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PAlbumin2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Albumin")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov14 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall3
InstanceOf: Gloo4Referens
Title: "Referensintervall (Gloo4ExReferensintervall3)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "34-45 g/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov15 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PImmunglobulinG (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Immunglobulin G")
// * varde = "2 g/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PImmunglobulinG2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Immunglobulin G")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall4
InstanceOf: Gloo4Referens
Title: "Referensintervall (Gloo4ExReferensintervall4)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "6,7-14,5 g/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvAlbumin (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—Albumin")
// * varde = "589 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvAlbumin2 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—Albumin")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall5
InstanceOf: Gloo4Referens
Title: "Referensintervall (Gloo4ExReferensintervall5)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "100-400"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvImmunglobulinG (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—Immunglobulin G")
// * varde = "92 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvImmunglobulinG2 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—Immunglobulin G")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall6
InstanceOf: Gloo4Referens
Title: "Referensintervall (Gloo4ExReferensintervall6)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<56"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvAlbuminkvotCsvP (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—Albumin kvot (Csv/P)")
// * varde = "97,7"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvAlbuminkvotCsvP2 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—Albumin kvot (Csv/P)")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall7
InstanceOf: Gloo4Referens
Title: "Referensintervall (Gloo4ExReferensintervall7)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<10.2"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvIgGkvotCsvP (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—IgG kvot (Csv/P)")
// * varde = "46,00 x10^-3"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvIgGkvotCsvP2 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—IgG kvot (Csv/P)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvIgGindex (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—IgG index")
// * varde = "0,47"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvIgGindex2 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—IgG index")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall8
InstanceOf: Gloo4Referens
Title: "Referensintervall (Gloo4ExReferensintervall8)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<0,63"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatUAmfetaminerscreen (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat, U—Amfetaminer, screen")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: UAmfetaminerscreen (InstanceOf: LaboratorieanalysAktivitet, title: "U—Amfetaminer, screen")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov16 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatUAmfetaminerVerifieringsresultatgrupp (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat, U—Amfetaminer, Verifieringsresultat grupp")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: UAmfetaminerVerifieringGrupp (InstanceOf: LaboratorieanalysAktivitet, title: "U—Amfetaminer, Verifiering Grupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatUAmfetaminKoncentrationsbestamningenskild (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat, U—Amfetamin, Koncentrationsbestämning enskild")
// * varde = ">5000 ng/mL"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: UAmfetaminKoncentrationsbestamningEnskild (InstanceOf: LaboratorieanalysAktivitet, title: "U—Amfetamin, Koncentrationsbestämning Enskild")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: UMetamfetaminverifVerifieringEnskild (InstanceOf: LaboratorieanalysAktivitet, title: "U—Metamfetamin, verif, Verifiering Enskild")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatUMetamfetaminverifVerifieringsresultatenskild (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat, U—Metamfetamin, verif Verifieringsresultat enskild")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: UMDAverifVerifieringEnskild (InstanceOf: LaboratorieanalysAktivitet, title: "U—MDA, verif, Verifiering Enskild")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatUMDAverifVerifieringsresultatenskild (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat, U—MDA, verif Verifieringsresultat enskild")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: UAmfetaminVerifieringEnskild (InstanceOf: LaboratorieanalysAktivitet, title: "U—Amfetamin, Verifiering Enskild")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatUAmfetaminVerifieringsresultatenskild (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat, U—Amfetamin, Verifieringsresultat enskild")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: UMDMAverifVerifieringEnskild (InstanceOf: LaboratorieanalysAktivitet, title: "U—MDMA, verif, Verifiering Enskild")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatUMDMAverifVerifieringsresultatenskild (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat, U—MDMA, verif Verifieringsresultat enskild")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: UMDEAverifVerifieringEnskild (InstanceOf: LaboratorieanalysAktivitet, title: "U—MDEA, verif, Verifiering Enskild")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatUMDEAverifVerifieringsresultatenskild (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat, U—MDEA, verif Verifieringsresultat enskild")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp8 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Analysresultat2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Analysresultat")
// * varde = "{kod från urval fynd*, alternativt mätvärde eller fritext} [1]"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Analys2 (InstanceOf: LaboratorieanalysAktivitet, title: "Analys")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov17 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall9
InstanceOf: Gloo4Referens
Title: "Referensintervall (Gloo4ExReferensintervall9)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp9 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvHSVIgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—HSV IgG-ak")
// * varde = "<10"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvHSVIgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—HSV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov18 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvMasslingsvirusIgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—Mässlingsvirus IgG-ak")
// * varde = "100"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvMasslingsvirusIgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—Mässlingsvirus IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvVZVIgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—VZV IgG-ak")
// * varde = "10"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvVZVIgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—VZV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHSVIgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—HSV IgG-ak")
// * varde = "100"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHSVIgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—HSV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov19 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PMasslingsvirusIgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Mässlingsvirus IgG-ak")
// * varde = "10000"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PMasslingsvirusIgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Mässlingsvirus IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PVZVIgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—VZV IgG-ak")
// * varde = "1000"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PVZVIgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—VZV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: VREodling (InstanceOf: LaboratorieanalysresultatObservation, title: "VRE odling")
// * varde = "90272000 | Enterococcus faecium |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: VREodling2 (InstanceOf: LaboratorieanalysAktivitet, title: "VRE odling")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BBasofilagranulocyter (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Basofila granulocyter")
// * varde = "0,2 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BBasofilagranulocyter2 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Basofila granulocyter")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBBasofilagranulocyterReferensintervall
InstanceOf: Gloo4Referens
Title: "B—Basofila granulocyter, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<0,1 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BLymfocyter (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Lymfocyter")
// * varde = "5 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BLymfocyter2 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Lymfocyter")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBLymfocyterReferensintervall
InstanceOf: Gloo4Referens
Title: "B—Lymfocyter, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "1,1-3,5 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BMonocyter (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Monocyter")
// * varde = "5 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BMonocyter2 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Monocyter")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBMonocyterReferensintervall
InstanceOf: Gloo4Referens
Title: "B—Monocyter, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "0,2-0,8 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BLeukocyter (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Leukocyter")
// * varde = "5 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BLeukocyter2 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Leukocyter")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBLeukocyterReferensintervall
InstanceOf: Gloo4Referens
Title: "B—Leukocyter, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "3,5-8,8 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Analysresultat3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Analysresultat")
// * varde = "{kod från urval fynd*, alternativt mätvärde eller fritext} [1]"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Analys3 (InstanceOf: LaboratorieanalysAktivitet, title: "Analys")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov20 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall10
InstanceOf: Gloo4Referens
Title: "Referensintervall (Gloo4ExReferensintervall10)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp10 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: VREscreening2 (InstanceOf: LaboratorieanalysresultatObservation, title: "VRE screening")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: VREscreeningvanBDNA (InstanceOf: LaboratorieanalysAktivitet, title: "VRE screening, vanB DNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp11 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Mykobakteriemikroskopi (InstanceOf: LaboratorieanalysresultatObservation, title: "Mykobakterie, mikroskopi")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Mykobakteriemikroskopi2 (InstanceOf: LaboratorieanalysAktivitet, title: "Mykobakterie, mikroskopi")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov21 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatKlaritromycinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Klaritromycin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: KlaritromycinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Klaritromycin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatDoxycyklinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Doxycyklin (SIR)")
// * varde = "30714006 | resistent (R) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: DoxycyklinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Doxycyklin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatTigecyklinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Tigecyklin (SIR)")
// * varde = "30714006 | resistent (R) "

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: TigecyklinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Tigecyklin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatAzitromycinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Azitromycin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: AzitromycinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Azitromycin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Mykobakterieodling (InstanceOf: LaboratorieanalysAktivitet, title: "Mykobakterie, odling")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Mykobakterieodling2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Mykobakterie, odling")
// * varde = "243377008 | Mycobacterium chelonae |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatMupirocinSIR2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Mupirocin (SIR)")
// * varde = "264841006 | intermediär känslighet (I) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: ImipenemSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Imipenem (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: HepatitB (InstanceOf: Analysgrupp, title: "Hepatit B")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: OdlingForekomstanaerob2 (InstanceOf: LaboratorieanalysAktivitet, title: "Odling/Förekomst anaerob")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov22 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov23 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: FyndavStaphylococcusaureus2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd av Staphylococcus aureus")
// * varde = "Grampositiv kock, misstänkt pneumokock"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: OdlingForekomstaerob2 (InstanceOf: LaboratorieanalysAktivitet, title: "Odling/Förekomst  aerob")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Tidtillpositivflaskaanaerob (InstanceOf: LaboratorieanalysAktivitet, title: "Tid till positiv flaska, anaerob")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Tidtillpositivflaskaaerob (InstanceOf: LaboratorieanalysAktivitet, title: "Tid till positiv flaska, aerob")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Tidtillpositivflaskaanaerob2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Tid till positiv flaska, anaerob")
// * varde = "11,3 tim"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Tidtillpositivflaskaaerob2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Tid till positiv flaska, aerob")
// * varde = "12,4 tim"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp12 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PCMVIgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—CMV IgG-ak")
// * varde = ">250.0 AU/mL"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PCMVIgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—CMV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov24 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PCMVIgMak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—CMV IgM-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PCMVIgMak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—CMV IgM-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PEBVEBNAIgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—EBV, EBNA IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PEBVEBNAIgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—EBV, EBNA IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PMasslingsvirusIgGak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Mässlingsvirus IgG-ak")
// * varde = "123 AU/mL"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PMasslingsvirusIgGak4 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Mässlingsvirus IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp13 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PAdenovirusDNA (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Adenovirus-DNA")
// * varde = "1,97E4 kopior/mL"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PAdenovirusDNA2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Adenovirus-DNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov25 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHepatitCRNA (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Hepatit C-RNA")
// * varde = "6,63E6 IU/mL"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHepatitCRNA2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Hepatit C-RNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: NfCoronavirusSARSCoV2RNA (InstanceOf: LaboratorieanalysresultatObservation, title: "Nf—Coronavirus, SARS-CoV-2-RNA")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: NfCoronavirusSARSCoV2RNA2 (InstanceOf: LaboratorieanalysAktivitet, title: "Nf—Coronavirus, SARS-CoV-2-RNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Nasofarynx (InstanceOf: ProvResurs, title: "Nasofarynx")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: NasaCoronavirusSARSCoV2ag (InstanceOf: LaboratorieanalysresultatObservation, title: "Näsa—Coronavirus, SARS-CoV-2-ag")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: NasaCoronavirusSARSCoV2ag2 (InstanceOf: LaboratorieanalysAktivitet, title: "Näsa—Coronavirus, SARS-CoV-2-ag")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PCoronavirusSARSCoV2IgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Coronavirus, SARS-CoV-2 IgG-ak")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PCoronavirusSARSCoV2IgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Coronavirus, SARS-CoV-2 IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Nassekret (InstanceOf: ProvResurs, title: "Nässekret")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Blod (InstanceOf: ProvResurs, title: "Blod")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BHemoglobinHb (InstanceOf: LaboratorieanalysAktivitet, title: "B—Hemoglobin (Hb)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov26 (InstanceOf: ProvResurs, title: "Prov 2")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BHemoglobinHb2 (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Hemoglobin (Hb)")
// * varde = "125 g/L"

Instance: Gloo4ExBHemoglobinHbReferensintervall
InstanceOf: Gloo4Referens
Title: "B—Hemoglobin (Hb), Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "117-153 g/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Sarodling (InstanceOf: LaboratorieanalysAktivitet, title: "Sårodling")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov27 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Sarodling2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Sårodling")
// * varde = "3092008 | Staphylococcus aureus |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatCiprofloxacinSIR2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Ciprofloxacin (SIR)")
// * varde = "264841006 | intermediär känslighet (I) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CiprofloxacinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Ciprofloxacin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: MeropenemSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Meropenem (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: MeropenemMIC (InstanceOf: LaboratorieanalysAktivitet, title: "Meropenem (MIC)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PiperacillinTazobaktamSIR2 (InstanceOf: LaboratorieanalysAktivitet, title: "Piperacillin+Tazobaktam (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PiperacillinTazobaktamMIC (InstanceOf: LaboratorieanalysAktivitet, title: "Piperacillin+Tazobaktam (MIC)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: TobramycinMIC (InstanceOf: LaboratorieanalysAktivitet, title: "Tobramycin (MIC)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatMeropenemSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Meropenem (SIR)")
// * varde = "30714006 | resistent (R) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatMeropenemMIC (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Meropenem (MIC)")
// * varde = "1 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PiperacillinTazobaktamSIR3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Piperacillin+Tazobaktam (SIR)")
// * varde = "264841006 | intermediär känslighet (I) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PiperacillinTazobaktamMIC2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Piperacillin+Tazobaktam (MIC)")
// * varde = "10 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: TobramycinMIC2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Tobramycin (MIC)")
// * varde = "1,5 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov28 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: OdlingForekomst3 (InstanceOf: LaboratorieanalysAktivitet, title: "Odling/Förekomst")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: FyndavStaphylococcusaureus3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd av Staphylococcus aureus")
// * varde = "ST:\"Växt av Staphylococcus aureus\""

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: FyndavEColi (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd av E.Coli")
// * varde = "ST:\"Växt av E. coli\""

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BetalaktamasresistentapcSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Betalaktamasresistenta pc (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatBetalaktamasresistentapcSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Betalaktamasresistenta pc (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: FusidinsyraSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Fusidinsyra (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatFusidinsyraSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Fusidinsyra (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: GentamicinSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Gentamicin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatGentamicinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Gentamicin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: KlindamycinSIR4 (InstanceOf: LaboratorieanalysAktivitet, title: "Klindamycin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatKlindamycinSIR4 (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Klindamycin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CefotaximSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Cefotaxim (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatCefotaximSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Cefotaxim (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CefuroximSIR (InstanceOf: LaboratorieanalysAktivitet, title: "Cefuroxim (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatCefuroximSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Cefuroxim (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CiprofloxacinMIC (InstanceOf: LaboratorieanalysAktivitet, title: "Ciprofloxacin(MIC)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatCiprofloxacinMIC (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Ciprofloxacin(MIC)")
// * varde = "0,24 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: GentamicinSIR2 (InstanceOf: LaboratorieanalysAktivitet, title: "Gentamicin (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatGentamicinSIR2 (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Gentamicin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: SulfametoxazolTrimetoprimSIR3 (InstanceOf: LaboratorieanalysAktivitet, title: "Sulfametoxazol+Trimetoprim (SIR)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatSulfametoxazolTrimetoprimSIR3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Sulfametoxazol+Trimetoprim (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp14 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp15 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: NfRSvirusRNA3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Nf—RS-virus-RNA")
// * varde = "260415000 | inte påvisad |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: NfRSvirusRNA4 (InstanceOf: LaboratorieanalysAktivitet, title: "Nf—RS-virus-RNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: NfInfluensaARNA3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Nf—Influensa A-RNA")
// * varde = "260373001 | påvisad |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: NfInfluensaARNA4 (InstanceOf: LaboratorieanalysAktivitet, title: "Nf—Influensa A-RNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: NfInfluensaBRNA3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Nf—Influensa B-RNA")
// * varde = "260415000 | inte påvisad |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: NfInfluensaBRNA4 (InstanceOf: LaboratorieanalysAktivitet, title: "Nf—Influensa B-RNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov29 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: SekrNasofSARSCoV2RNA (InstanceOf: LaboratorieanalysresultatObservation, title: "Sekr(Nasof)—SARS-CoV-2RNA")
// * varde = "260373001 | påvisad |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: SekrNasofSARSCoV2RNA2 (InstanceOf: LaboratorieanalysAktivitet, title: "Sekr(Nasof)—SARS-CoV-2RNA")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp16 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov30 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHepatitBHBsag2 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Hepatit B, HBs-ag")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHepatitBHBsag3 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Hepatit B, HBs-ag")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHepatitBHBcak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Hepatit B, HBc-ak")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHepatitBHBcak4 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Hepatit B, HBc-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHepatitBHBsak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Hepatit B, HBs-ak")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHepatitBHBsak4 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Hepatit B, HBs-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp17 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Analysresultat1 (InstanceOf: LaboratorieanalysresultatObservation, title: "Analysresultat 1")
// * varde = "{kod från urval fynd*, alternativt mätvärde eller fritext} [1]"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Analys1 (InstanceOf: LaboratorieanalysAktivitet, title: "Analys 1")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov110 (InstanceOf: ProvResurs, title: "Prov 1")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall1
InstanceOf: Gloo4Referens
Title: "Referensintervall 1"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Analysresultat22 (InstanceOf: LaboratorieanalysresultatObservation, title: "Analysresultat 2")
// * varde = "{kod från urval fynd*, alternativt mätvärde eller fritext} [1]"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: Analys22 (InstanceOf: LaboratorieanalysAktivitet, title: "Analys 2")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov210 (InstanceOf: ProvResurs, title: "Prov 2")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervall22
InstanceOf: Gloo4Referens
Title: "Referensintervall 2"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp18 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PCMVIgGak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—CMV IgG-ak")
// * varde = ">250.0 AU/ml"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PCMVIgGak4 (InstanceOf: LaboratorieanalysAktivitet, title: "P—CMV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov31 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PCMVIgMak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—CMV IgM-ak")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PCMVIgMak4 (InstanceOf: LaboratorieanalysAktivitet, title: "P—CMV IgM-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PEBVEBNAIgGak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—EBV, EBNA IgG-ak")
// * varde = "260373001 | påvisad |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PEBVEBNAIgGak4 (InstanceOf: LaboratorieanalysAktivitet, title: "P—EBV, EBNA IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PMasslingsvirusIgGak5 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Mässlingsvirus IgG-ak")
// * varde = "123 AU/ml"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PMasslingsvirusIgGak6 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Mässlingsvirus IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp19 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov32 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PVZVIgGak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—VZV IgG-ak")
// * varde = "10828004 | positiv |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PVZVIgGak4 (InstanceOf: LaboratorieanalysAktivitet, title: "P—VZV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PVZVIgMak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—VZV IgM-ak")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PVZVIgMak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—VZV IgM-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHSVIgGak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—HSV IgG-ak |")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHSVIgGak4 (InstanceOf: LaboratorieanalysAktivitet, title: "P—HSV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHSVIgMak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—HSV IgM-ak")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHSVIgMak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—HSV IgM-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PBorreliaIgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Borrelia IgG-ak")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PBorreliaIgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Borrelia IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PBorreliaIgMak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Borrelia IgM-ak")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PBorreliaIgMak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Borrelia IgM-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp20 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvHSV12IgGak (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—HSV 1+2 IgG-ak")
// * varde = "<10"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvHSV12IgGak2 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—HSV 1+2 IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov33 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvMasslingsvirusIgGak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—Mässlingsvirus IgG-ak")
// * varde = "100"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvMasslingsvirusIgGak4 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—Mässlingsvirus IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvVZVIgGak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—VZV IgG-ak")
// * varde = "10"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHSVIgGak5 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—HSV IgG-ak")
// * varde = "100"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov34 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PMasslingsvirusIgGak7 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Mässlingsvirus IgG-ak")
// * varde = "10000"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PMasslingsvirusIgGak8 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Mässlingsvirus IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvVZVIgGak4 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—VZV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PVZVIgGak5 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—VZV IgG-ak")
// * varde = "1000"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PVZVIgGak6 (InstanceOf: LaboratorieanalysAktivitet, title: "P—VZV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHSVIgGak6 (InstanceOf: LaboratorieanalysAktivitet, title: "P—HSV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: OdlingForekomst4 (InstanceOf: LaboratorieanalysAktivitet, title: "Odling/Förekomst")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov35 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Ingetfynd (InstanceOf: LaboratorieanalysresultatObservation, title: "Inget fynd")
// * varde = "260385009 | negativ |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp21 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BNeutrofilagranulocyter3 (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Neutrofila granulocyter")
// * varde = "6,3 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BNeutrofilagranulocyter4 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Neutrofila granulocyter")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov111 (InstanceOf: ProvResurs, title: "Prov 1")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBNeutrofilagranulocyterReferensintervall2
InstanceOf: Gloo4Referens
Title: "B—Neutrofila granulocyter, Referensintervall (Gloo4ExBNeutrofilagranulocyterReferensintervall2)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "1,6-5,9 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BEosinofilagranulocyter3 (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Eosinofila granulocyter")
// * varde = "0,3 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BEosinofilagranulocyter4 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Eosinofila granulocyter")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBEosinofilagranulocyterReferensintervall2
InstanceOf: Gloo4Referens
Title: "B—Eosinofila granulocyter, Referensintervall (Gloo4ExBEosinofilagranulocyterReferensintervall2)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<0,5 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BBasofilagranulocyter3 (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Basofila granulocyter")
// * varde = "0,2 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BBasofilagranulocyter4 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Basofila granulocyter")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBBasofilagranulocyterReferensintervall2
InstanceOf: Gloo4Referens
Title: "B—Basofila granulocyter, Referensintervall (Gloo4ExBBasofilagranulocyterReferensintervall2)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<0,1 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BLymfocyter3 (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Lymfocyter")
// * varde = "5 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BLymfocyter4 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Lymfocyter")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBLymfocyterReferensintervall2
InstanceOf: Gloo4Referens
Title: "B—Lymfocyter, Referensintervall (Gloo4ExBLymfocyterReferensintervall2)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "1,1-3,5 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BMonocyter3 (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Monocyter")
// * varde = "5 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BMonocyter4 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Monocyter")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBMonocyterReferensintervall2
InstanceOf: Gloo4Referens
Title: "B—Monocyter, Referensintervall (Gloo4ExBMonocyterReferensintervall2)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "0,2-0,8 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BLeukocyter3 (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Leukocyter")
// * varde = "5 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BLeukocyter4 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Leukocyter")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBLeukocyterReferensintervall2
InstanceOf: Gloo4Referens
Title: "B—Leukocyter, Referensintervall (Gloo4ExBLeukocyterReferensintervall2)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "3,5-8,8 x10^9/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BHemoglobinHb3 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Hemoglobin (Hb)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov211 (InstanceOf: ProvResurs, title: "Prov 2")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BHemoglobinHb4 (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Hemoglobin (Hb)")
// * varde = "125 g/L"

Instance: Gloo4ExBHemoglobinHbReferensintervall2
InstanceOf: Gloo4Referens
Title: "B—Hemoglobin (Hb), Referensintervall (Gloo4ExBHemoglobinHbReferensintervall2)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "117-153 g/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp22 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BHemoglobinHb5 (InstanceOf: LaboratorieanalysresultatObservation, title: "B—Hemoglobin (Hb)")
// * varde = "145 g/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BHemoglobinHb6 (InstanceOf: LaboratorieanalysAktivitet, title: "B—Hemoglobin (Hb)")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov36 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PCRP (InstanceOf: LaboratorieanalysresultatObservation, title: "P—CRP")
// * varde = "52 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PCRP2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—CRP")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExBHemoglobinHbReferensintervall3
InstanceOf: Gloo4Referens
Title: "B—Hemoglobin (Hb), Referensintervall (Gloo4ExBHemoglobinHbReferensintervall3)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "117 - 153 g/L"

Instance: Gloo4ExPCRPReferensintervall
InstanceOf: Gloo4Referens
Title: "P—CRP, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<8 mg/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp23 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PGlukos (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Glukos")
// * varde = "15,3 mmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PGlukos2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Glukos")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov37 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: BHbA1cIFCC (InstanceOf: LaboratorieanalysresultatObservation, title: "B—HbA1c (IFCC)")
// * varde = "54 mmol/mol"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: BHbA1cIFCC2 (InstanceOf: LaboratorieanalysAktivitet, title: "B—HbA1c (IFCC)")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExPGlukosReferensintervall
InstanceOf: Gloo4Referens
Title: "P—Glukos, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "4,2-6,3 mmol/L"

Instance: Gloo4ExBHbA1cIFCCReferensintervall
InstanceOf: Gloo4Referens
Title: "B—HbA1c (IFCC), Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "31-46 mmol/mol"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PGAD65akIgGELISA (InstanceOf: LaboratorieanalysresultatObservation, title: "P—GAD65-ak (IgG, ELISA)")
// * varde = "12 kIE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PGAD65akIgGELISA2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—GAD65-ak (IgG, ELISA)")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExPGAD65akIgGELISAReferensintervall
InstanceOf: Gloo4Referens
Title: "P—GAD65-ak (IgG, ELISA), Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<5 kIE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: POcellIA2ak (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Ö-cell(IA-2)-ak")
// * varde = "9 kIE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: POcellIA2ak2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Ö-cell(IA-2)-ak")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExPOcellIA2akReferensintervall
InstanceOf: Gloo4Referens
Title: "P—Ö-cell(IA-2)-ak, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<7,5 kIE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PCpeptid (InstanceOf: LaboratorieanalysresultatObservation, title: "P—C-peptid")
// * varde = "0,42 nmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PCpeptid2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—C-peptid")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExPCpeptidReferensintervall
InstanceOf: Gloo4Referens
Title: "P—C-peptid, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "0,37-1,47 nmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PKolesterol (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Kolesterol")
// * varde = "5,7 mmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PKolesterol2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Kolesterol")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExPKolesterolReferensintervall
InstanceOf: Gloo4Referens
Title: "P—Kolesterol, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "3,9-7,8 mmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHDLkolesterol (InstanceOf: LaboratorieanalysresultatObservation, title: "P—HDL-kolesterol")
// * varde = "2,1 mmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PHDLkolesterol2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—HDL-kolesterol")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExPHDLkolesterolReferensintervall
InstanceOf: Gloo4Referens
Title: "P—HDL-kolesterol, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "1,0-2,7 mmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PLDLkolesteroldirekt (InstanceOf: LaboratorieanalysresultatObservation, title: "P—LDL-kolesterol, direkt")
// * varde = "2,6 mmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PLDLkolesteroldirekt2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—LDL-kolesterol, direkt")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExPLDLkolesteroldirektReferensintervall
InstanceOf: Gloo4Referens
Title: "P—LDL-kolesterol, direkt, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "2,0-5,3 mmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PnonHDLkolesterol (InstanceOf: LaboratorieanalysresultatObservation, title: "P—non-HDL-kolesterol")
// * varde = "3,6 mmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PnonHDLkolesterol2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—non-HDL-kolesterol")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExPnonHDLkolesterolReferensintervall
InstanceOf: Gloo4Referens
Title: "P—non-HDL-kolesterol, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "2,4-6,2 mmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PTriglycerider (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Triglycerider")
// * varde = "4,2 kIE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PTriglycerider2 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Triglycerider")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExPTriglyceriderReferensintervall
InstanceOf: Gloo4Referens
Title: "P—Triglycerider, Referensintervall"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<2,6 mmol/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Sammafyndsomflaska1 (InstanceOf: LaboratorieanalysresultatObservation, title: "Samma fynd som flaska 1")
// * varde = "ST:\"se resultat anaerob flaska\""

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: Fynd (InstanceOf: LaboratorieanalysresultatObservation, title: "Fynd")
// * varde = "ST:\"odling pågår\""

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp24 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvHSV12IgGak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—HSV 1+2 IgG-ak")
// * varde = "<10"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvHSV12IgGak4 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—HSV 1+2 IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov38 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvMasslingsvirusIgGak5 (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—Mässlingsvirus IgG-ak")
// * varde = "100"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvMasslingsvirusIgGak6 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—Mässlingsvirus IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvVZVIgGak5 (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—VZV IgG-ak")
// * varde = "10"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PHSVIgGak7 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—HSV IgG-ak")
// * varde = "100"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PMasslingsvirusIgGak9 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—Mässlingsvirus IgG-ak")
// * varde = "10000"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PMasslingsvirusIgGak10 (InstanceOf: LaboratorieanalysAktivitet, title: "P—Mässlingsvirus IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvVZVIgGak6 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—VZV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: PVZVIgGak7 (InstanceOf: LaboratorieanalysresultatObservation, title: "P—VZV IgG-ak")
// * varde = "1000"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: PVZVIgGak8 (InstanceOf: LaboratorieanalysAktivitet, title: "P—VZV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp25 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvHSVIgGak3 (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—HSV IgG-ak")
// * varde = "<10"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvHSVIgGak4 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—HSV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Prov : Resurs'):
// Instance: Prov39 (InstanceOf: ProvResurs, title: "Prov")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvMasslingsvirusIgGak7 (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—Mässlingsvirus IgG-ak")
// * varde = "100"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvMasslingsvirusIgGak8 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—Mässlingsvirus IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: CsvVZVIgGak7 (InstanceOf: LaboratorieanalysresultatObservation, title: "Csv—VZV IgG-ak")
// * varde = "10"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalys : Aktivitet'):
// Instance: CsvVZVIgGak8 (InstanceOf: LaboratorieanalysAktivitet, title: "Csv—VZV IgG-ak")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp26 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp27 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp28 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Provbehållare : Resurs'):
// Instance: Anaerobblodflaska (InstanceOf: ProvbehallareResurs, title: "Anaerob blodflaska")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Laboratorieanalysresultat : Observation'):
// Instance: ResultatDaptomycinSIR (InstanceOf: LaboratorieanalysresultatObservation, title: "Resultat Daptomycin (SIR)")
// * varde = "131196009 | mottaglig (S) |"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Provbehållare : Resurs'):
// Instance: Aerobblodflaska (InstanceOf: ProvbehallareResurs, title: "Aerob blodflaska")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExReferensintervalltiter3
InstanceOf: Gloo4Referens
Title: "Referensintervall (titer) (Gloo4ExReferensintervalltiter3)"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
* intervall = "<40 kE/L"

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Analysgrupp'):
// Instance: Analysgrupp29 (InstanceOf: Analysgrupp, title: "Analysgrupp")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Provbehållare : Resurs'):
// Instance: Anaerobblodflaska2 (InstanceOf: ProvbehallareResurs, title: "Anaerob blodflaska")
// (no slot values could be mapped to attributes)

// Partial example (from an object diagram in gloo4.xmi, not a valid Instance — missing required attributes of 'Provbehållare : Resurs'):
// Instance: Aerobblodflaska2 (InstanceOf: ProvbehallareResurs, title: "Aerob blodflaska")
// (no slot values could be mapped to attributes)

Instance: Gloo4ExAnalysutrustning
InstanceOf: Gloo4AnalysutrustningResurs
Title: "Analysutrustning"
Usage: #example
Description: "Example instance generated from an object diagram in gloo4.xmi."
// (no slot values could be mapped to attributes)
