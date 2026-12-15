// ─────────────────────────────────────────────────────────────────────────────────────────────
// GLOO 4 information model (GetLaboratoryOrderOutcome 4), as one nested FHIR logical model.
//
// Source: https://github.com/oskthu2/xmi-to-fsh, xmi-input/gloo4.xmi (Visual Paradigm export of
// the GLOO 4 information model), converted with scripts/xmi_to_fsh.py at commit ee5ded04d2e836f905ab4539d39e4f93c7371141.
// The published conversion is at https://oskthu2.github.io/xmi-to-fsh/gloo4/.
//
// The converter gives one logical model per class, with associations as typed references in both
// directions. In this guide the classes of the information model (the root level of the XMI) are
// merged into this one model, with Laboratoriesvar at the root:
//   - every class that Laboratoriesvar holds is nested as a BackboneElement where the association
//     is, all the way down to the attributes;
//   - each association is nested in one direction only, from the whole to the part
//     (Laboratoriesvar > Analysgrupp > Laboratorieanalys > Laboratorieanalysresultat > Referens,
//     Laboratorieanalys > Prov > Provbehållare, Patient > Person, Hälso- och sjukvårdspersonal >
//     Organisatorisk enhet, and so on); the opposite end (for example Analysgrupp.består av, back
//     to Laboratoriesvar) is left out;
//   - a class reached in more than one place (Organisatorisk enhet, Hälso- och sjukvårdspersonal,
//     Signering, Prov) is nested in each place, with the same attributes;
//   - the one cycle, Laboratorieanalysresultat.föranleder fördjupad (further analyses that a result
//     leads to), is a contentReference to Laboratorieanalys. Its other end,
//     Laboratorieanalys.föranleder fördjupad 1..1, is left out;
//   - the GLOO data types are FHIR data types: II Identifier, CV Coding, CV CWE CodeableConcept,
//     ST string, TS dateTime, INT integer, BL boolean, PQ Quantity, IVL<PQ> Range, and the
//     value of a result (PQ|IVL<PQ>|ST|CV) is a choice of those. The GLOO type is in the short;
//   - names, cardinalities and definitions are those of the conversion; attributes named id are
//     still renamed _id, and an attribute whose type the converter could not resolve is a string.
//
// The concept model (Begrepp), the code systems (Kodverk) and the examples (object diagrams) of the
// XMI are not included in this guide: nothing in the guide uses them. See the source.
// Other changes made for this guide, and nothing else: the Logical is prefixed "Gloo4" and the Id
// "gloo4-"; a definition that is only "-" is replaced by "(No definition in the source model.)".
// Do not edit the model by hand: convert again and nest it by the rules above.
// ─────────────────────────────────────────────────────────────────────────────────────────────

Logical: Gloo4LaboratoriesvarDokument
Id: gloo4-Laboratoriesvar-Dokument
Title: "Laboratoriesvar : Dokument"
Description: "The GLOO 4 information model as one logical model, with the laboratory report (Laboratoriesvar) at the root and every class that it holds nested as backbone elements, down to the attributes.

Klassen Laboratoriesvar håller information om laboratoriesvaret."
Parent: Base
Characteristics: #can-be-target
* _id 1..1 Identifier "id (II)"
* _id ^definition = "Angivelse av identitetsbeteckning för laboratoriesvaret."
* laboratorieId 0..1 Identifier "laboratorie-id (II)"
* laboratorieId ^definition = "Angivelse av identitetsbeteckning för laboratoriets arbetsorder.

Benämns även som LID."
* typ 1..1 Coding "typ (CV)"
* typ ^definition = "Kod för typ av laboratoriesvar.

Preliminär/delsvar/slutsvar."
* text 0..1 string "text (ST)"
* text ^definition = "Angivelse av utlåtande eller kommentar avseende laboratoriesvaret."
* svarstidpunkt 1..1 dateTime "svarstidpunkt (TS)"
* svarstidpunkt ^definition = "Angivelse av den tidpunkt då laboratoriesvaret skapades."
* arAnsvarigForInnehalletI 1..1 BackboneElement "är ansvarig för innehållet i (Organisatorisk enhet)"
* arAnsvarigForInnehalletI ^definition = "Klassen Organisatorisk enhet håller information om formellt bildade enheter som tillhör en organisation."
* arAnsvarigForInnehalletI._id 1..1 Identifier "id (II)"
* arAnsvarigForInnehalletI._id ^definition = "Angivelse av identitetsbeteckning för den organisatoriska enheten.

Är alltid ett HSA-id."
* arAnsvarigForInnehalletI.namn 0..1 string "namn (ST)"
* arAnsvarigForInnehalletI.namn ^definition = "Angivelse av namn på den organisatoriska enheten."
* arAnsvarigForInnehalletI.typAvVerksamhet 0..* Coding "typ av verksamhet (CV)"
* arAnsvarigForInnehalletI.typAvVerksamhet ^definition = "Kod för typ av verksamhet som den organisatoriska enheten bedriver."
* harSvarsmottagande 1..1 BackboneElement "har svarsmottagande (Organisatorisk enhet)"
* harSvarsmottagande ^definition = "Klassen Organisatorisk enhet håller information om formellt bildade enheter som tillhör en organisation."
* harSvarsmottagande._id 1..1 Identifier "id (II)"
* harSvarsmottagande._id ^definition = "Angivelse av identitetsbeteckning för den organisatoriska enheten.

Är alltid ett HSA-id."
* harSvarsmottagande.namn 0..1 string "namn (ST)"
* harSvarsmottagande.namn ^definition = "Angivelse av namn på den organisatoriska enheten."
* harSvarsmottagande.typAvVerksamhet 0..* Coding "typ av verksamhet (CV)"
* harSvarsmottagande.typAvVerksamhet ^definition = "Kod för typ av verksamhet som den organisatoriska enheten bedriver."
* bestarAv 0..* BackboneElement "består av (Analysgrupp)"
* bestarAv ^definition = "Klassen Analysgrupp grupperar ett antal analyser som utförs på ett eller flera prov från samma patient och som man väljer att betrakta som en enhet."
* bestarAv.namn 0..1 string "namn (ST)"
* bestarAv.namn ^definition = "Angivelse av namn eller benämning på en analysgrupp"
* bestarAv.listkod 0..1 Coding "listkod (CV)"
* bestarAv.listkod ^definition = "Kod för en analysgrupp."
* bestarAv.gruppkommentar 0..1 string "gruppkommentar (ST)"
* bestarAv.gruppkommentar ^definition = "Angivelse av kommentar för hela analysgruppen."
* bestarAv.bestarAv 1..* BackboneElement "består av (Laboratorieanalys)"
* bestarAv.bestarAv ^definition = "Klassen Laboratorieanalys håller information om en analys"
* bestarAv.bestarAv._id 0..1 Identifier "id (II)"
* bestarAv.bestarAv._id ^definition = "Angivelse av identitetsbeteckning för en laboratorieanalys."
* bestarAv.bestarAv.status 1..1 Coding "status (CV)"
* bestarAv.bestarAv.status ^definition = "Kod för analysens status."
* bestarAv.bestarAv.kod 1..1 CodeableConcept "kod (CV CWE)"
* bestarAv.bestarAv.kod ^definition = "Kod för den typ av analys som utförts.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* bestarAv.bestarAv.tid 0..1 dateTime "tid (TS)"
* bestarAv.bestarAv.tid ^definition = "Angivelse av tidpunkt då analysen utfördes."
* bestarAv.bestarAv.metod 0..1 CodeableConcept "metod (CV CWE)"
* bestarAv.bestarAv.metod ^definition = "Kod för den typ av tillvägagångssätt för utförandet av analysen som avses.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* bestarAv.bestarAv.kommentar 0..1 string "kommentar (ST)"
* bestarAv.bestarAv.kommentar ^definition = "Angivelse av kommentar för en enskild analys."
* bestarAv.bestarAv.ackrediteradMetod 0..1 boolean "ackrediterad metod (BL)"
* bestarAv.bestarAv.ackrediteradMetod ^definition = "Angivelse av om analysmetoden är ackrediterad eller inte."
* bestarAv.bestarAv.harAnvant 0..* BackboneElement "har använt (Analysutrustning)"
* bestarAv.bestarAv.harAnvant ^definition = "Klassen Analysutrustning håller information om den utrustning som använts för att utföra en analys."
* bestarAv.bestarAv.harAnvant._id 0..1 Identifier "id (II)"
* bestarAv.bestarAv.harAnvant._id ^definition = "Identitetsbeteckning för en analysutrustning.Id identifierar unikt en viss instans av utrustning,till skillnad från attributet typ som identifierar en typ eller modellbeteckning."
* bestarAv.bestarAv.harAnvant.typ 0..1 CodeableConcept "typ (CV CWE)"
* bestarAv.bestarAv.harAnvant.typ ^definition = "Typ eller modellbeteckning

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* bestarAv.bestarAv.harAnvant.beskrivning 0..1 string "beskrivning (ST)"
* bestarAv.bestarAv.harAnvant.beskrivning ^definition = "(No definition in the source model.)"
* bestarAv.bestarAv.harUtforande 0..1 BackboneElement "har utförande (Organisatorisk enhet)"
* bestarAv.bestarAv.harUtforande ^definition = "Klassen Organisatorisk enhet håller information om formellt bildade enheter som tillhör en organisation."
* bestarAv.bestarAv.harUtforande._id 1..1 Identifier "id (II)"
* bestarAv.bestarAv.harUtforande._id ^definition = "Angivelse av identitetsbeteckning för den organisatoriska enheten.

Är alltid ett HSA-id."
* bestarAv.bestarAv.harUtforande.namn 0..1 string "namn (ST)"
* bestarAv.bestarAv.harUtforande.namn ^definition = "Angivelse av namn på den organisatoriska enheten."
* bestarAv.bestarAv.harUtforande.typAvVerksamhet 0..* Coding "typ av verksamhet (CV)"
* bestarAv.bestarAv.harUtforande.typAvVerksamhet ^definition = "Kod för typ av verksamhet som den organisatoriska enheten bedriver."
* bestarAv.bestarAv.harResultat 0..* BackboneElement "har resultat (Laboratorieanalysresultat)"
* bestarAv.bestarAv.harResultat ^definition = "Klassen Laboratorieanalysresultat håller information om resultat av en utförd analys.

Detta resultat kan exempelvis bestå av ett mätvärde inom laboratoriedisciplinen kemi, ett fynd av en viss bakterieart eller en textuell beskrivning av analysresultatet. Utöver detta kan en kommentar avseende analysresultatet anges separat."
* bestarAv.bestarAv.harResultat.typ 0..1 Coding "typ (CV)"
* bestarAv.bestarAv.harResultat.typ ^definition = "Kod för typ av laboratorieanalysresultat."
* bestarAv.bestarAv.harResultat.varde[x] 1..1 Quantity or Range or string or Coding "värde (PQ | IVL<PQ> | ST | CV)"
* bestarAv.bestarAv.harResultat.varde[x] ^definition = "Angivelse av utfall av en utförd analys.

PQ|IVL<PQ>|ST|CV"
* bestarAv.bestarAv.harResultat.kommentar 0..1 string "kommentar (ST)"
* bestarAv.bestarAv.harResultat.kommentar ^definition = "Angivelse av kommentar som rör laboratorieanalysresultatet."
* bestarAv.bestarAv.harResultat.tolkning 0..* Coding "tolkning (CV)"
* bestarAv.bestarAv.harResultat.tolkning ^definition = "Kod för en tolkning av laboratorieanalysresultatet.  

En sådan tolkning kan vara att analysresultatet ligger utanför aktuellt referensintervall, vilket även benämns som patologisk markör."
* bestarAv.bestarAv.harResultat.negation 1..1 boolean "negation (BL)"
* bestarAv.bestarAv.harResultat.foranlederFordjupad 0..* contentReference #gloo4-Laboratoriesvar-Dokument.bestarAv.bestarAv "föranleder fördjupad (Laboratorieanalys)"
* bestarAv.bestarAv.harResultat.foranlederFordjupad ^definition = "Same structure as bestarAv.bestarAv: Laboratorieanalys, here as the further analyses that the result leads to (association 'föranleder fördjupad'). Nesting it again would never end."
* bestarAv.bestarAv.harResultat.jamforsMed 0..1 BackboneElement "jämförs med (Referens)"
* bestarAv.bestarAv.harResultat.jamforsMed ^definition = "Klassen Referens håller information om vilket referensintervall eller referensvärde som gäller för ett resultat."
* bestarAv.bestarAv.harResultat.jamforsMed.intervall 0..1 string "intervall (type not given in the source model)"
* bestarAv.bestarAv.harResultat.jamforsMed.intervall ^definition = "Angivelse av referensintervall som numeriskt värde av mätvärden. Ett referensvärde anges genom att antingen ange ett intervall från det lägre värdet 0 till det högre värdet som sätts till referensvärdet, alternativt från referensvärde som start på intervallet utan angivelse av intervallets slut för att ange att normalvärde ligger över referensvärdet.

Ett och endast ett av attributen intervall eller text ska anges."
* bestarAv.bestarAv.harResultat.jamforsMed.text 0..1 string "text (ST)"
* bestarAv.bestarAv.harResultat.jamforsMed.text ^definition = "Textuell beskrivning av referensintervall.

Ett och endast ett av attributen intervall eller text ska anges."
* bestarAv.bestarAv.harResultat.jamforsMed.population 0..1 string "population (ST)"
* bestarAv.bestarAv.harResultat.jamforsMed.population ^definition = "Angivelse av den referenspopulation som ligger till grund för angivet referensintervall."
* bestarAv.bestarAv.harResultat.jamforsMed.kommentar 0..1 string "kommentar (ST)"
* bestarAv.bestarAv.harResultat.jamforsMed.kommentar ^definition = "Angivelse av kommentar för det angivna referensintervallet."
* bestarAv.bestarAv.harResultat.harMottagares 0..1 BackboneElement "har mottagares (Signering)"
* bestarAv.bestarAv.harResultat.harMottagares ^definition = "Klassen Signering håller information om tidsangivelse då ett relaterat objekt är signerat.
Inom laboratoriedomänen finns det fyra olika typer av signering. Signeringen avser hela laboratoriesvaret eller enskilda analyser.
1. Laboratoriesvaret signeras av en medicinskt ansvarig hälso- och sjukvårdspersonal på den ansvariga enheten.
Den ansvariga enheten kan vara den remissvarsmottagande enheten eller den utförande enheten (exempelvis vid patientnära analyser).
2. En enskild analys signeras av den hälso- och sjukvårdspersonal som utför analysen.
3. Laboratoriesvaret signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när det förs in i patientjournalen.
4. En enskild analys signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när den förs in i patientjournalen."
* bestarAv.bestarAv.harResultat.harMottagares.tidpunkt 1..1 dateTime "tidpunkt (TS)"
* bestarAv.bestarAv.harResultat.harMottagares.tidpunkt ^definition = "Angivelse av tidpunkt då signering genomfördes."
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv 1..1 BackboneElement "utförs av (Hälso- och sjukvårdspersonal)"
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv ^definition = "Klassen hälso- och sjukvårdspersonal håller information om person som i sitt yrke utför hälso- och sjukvård.
Hälso- och sjukvårdspersonal är oftast anställd av en vårdgivare. En vårdgivare kan ha anställd hälso- och sjukvårdspersonal, och ibland, som till exempel för enskild näringsidkare, kan rollerna sammanfalla."
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv._id 0..1 Identifier "id (II)"
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv._id ^definition = "Angivelse av identitetsbeteckning för hälso- och sjukvårdspersonal."
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.namn 0..1 string "namn (ST)"
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.namn ^definition = "Angivelse av personnamn sammanslaget enligt formatet \"Mellannamn Efternamn, Förnamn\".

Om flera namn av samma typ förekommer ska dessa separeras med mellanslag."
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.befattning 0..1 CodeableConcept "befattning (CV CWE)"
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.befattning ^definition = "Kod för hälso- och sjukvårdspersonalens befattning.
Om möjligt ska KV Befattning användas (notera dock att befattning INTE alltid kan jämställas med roll i detta avseende).

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.harUppdragFor 0..* BackboneElement "har uppdrag för (Organisatorisk enhet)"
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.harUppdragFor ^definition = "Klassen Organisatorisk enhet håller information om formellt bildade enheter som tillhör en organisation."
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.harUppdragFor._id 1..1 Identifier "id (II)"
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.harUppdragFor._id ^definition = "Angivelse av identitetsbeteckning för den organisatoriska enheten.

Är alltid ett HSA-id."
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.harUppdragFor.namn 0..1 string "namn (ST)"
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.harUppdragFor.namn ^definition = "Angivelse av namn på den organisatoriska enheten."
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.harUppdragFor.typAvVerksamhet 0..* Coding "typ av verksamhet (CV)"
* bestarAv.bestarAv.harResultat.harMottagares.utforsAv.harUppdragFor.typAvVerksamhet ^definition = "Kod för typ av verksamhet som den organisatoriska enheten bedriver."
* bestarAv.bestarAv.harResultat.harUtforares 0..1 BackboneElement "har utförares (Signering)"
* bestarAv.bestarAv.harResultat.harUtforares ^definition = "Klassen Signering håller information om tidsangivelse då ett relaterat objekt är signerat.
Inom laboratoriedomänen finns det fyra olika typer av signering. Signeringen avser hela laboratoriesvaret eller enskilda analyser.
1. Laboratoriesvaret signeras av en medicinskt ansvarig hälso- och sjukvårdspersonal på den ansvariga enheten.
Den ansvariga enheten kan vara den remissvarsmottagande enheten eller den utförande enheten (exempelvis vid patientnära analyser).
2. En enskild analys signeras av den hälso- och sjukvårdspersonal som utför analysen.
3. Laboratoriesvaret signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när det förs in i patientjournalen.
4. En enskild analys signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när den förs in i patientjournalen."
* bestarAv.bestarAv.harResultat.harUtforares.tidpunkt 1..1 dateTime "tidpunkt (TS)"
* bestarAv.bestarAv.harResultat.harUtforares.tidpunkt ^definition = "Angivelse av tidpunkt då signering genomfördes."
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv 1..1 BackboneElement "utförs av (Hälso- och sjukvårdspersonal)"
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv ^definition = "Klassen hälso- och sjukvårdspersonal håller information om person som i sitt yrke utför hälso- och sjukvård.
Hälso- och sjukvårdspersonal är oftast anställd av en vårdgivare. En vårdgivare kan ha anställd hälso- och sjukvårdspersonal, och ibland, som till exempel för enskild näringsidkare, kan rollerna sammanfalla."
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv._id 0..1 Identifier "id (II)"
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv._id ^definition = "Angivelse av identitetsbeteckning för hälso- och sjukvårdspersonal."
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.namn 0..1 string "namn (ST)"
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.namn ^definition = "Angivelse av personnamn sammanslaget enligt formatet \"Mellannamn Efternamn, Förnamn\".

Om flera namn av samma typ förekommer ska dessa separeras med mellanslag."
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.befattning 0..1 CodeableConcept "befattning (CV CWE)"
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.befattning ^definition = "Kod för hälso- och sjukvårdspersonalens befattning.
Om möjligt ska KV Befattning användas (notera dock att befattning INTE alltid kan jämställas med roll i detta avseende).

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.harUppdragFor 0..* BackboneElement "har uppdrag för (Organisatorisk enhet)"
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.harUppdragFor ^definition = "Klassen Organisatorisk enhet håller information om formellt bildade enheter som tillhör en organisation."
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.harUppdragFor._id 1..1 Identifier "id (II)"
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.harUppdragFor._id ^definition = "Angivelse av identitetsbeteckning för den organisatoriska enheten.

Är alltid ett HSA-id."
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.harUppdragFor.namn 0..1 string "namn (ST)"
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.harUppdragFor.namn ^definition = "Angivelse av namn på den organisatoriska enheten."
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.harUppdragFor.typAvVerksamhet 0..* Coding "typ av verksamhet (CV)"
* bestarAv.bestarAv.harResultat.harUtforares.utforsAv.harUppdragFor.typAvVerksamhet ^definition = "Kod för typ av verksamhet som den organisatoriska enheten bedriver."
* bestarAv.bestarAv.avser 0..* BackboneElement "avser (Prov)"
* bestarAv.bestarAv.avser ^definition = "Klassen Prov håller information om ett prov."
* bestarAv.bestarAv.avser._id 0..1 Identifier "id (II)"
* bestarAv.bestarAv.avser._id ^definition = "Angivelse av identitetsbeteckning för ett prov."
* bestarAv.bestarAv.avser.material 1..1 CodeableConcept "material (CV CWE)"
* bestarAv.bestarAv.avser.material ^definition = "Kod för typ av provmaterial.

Koden för provmaterial kan även innefatta information om provtagningsmetod.
Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* bestarAv.bestarAv.avser.provtagningstidpunkt 1..1 dateTime "provtagningstidpunkt (TS)"
* bestarAv.bestarAv.avser.provtagningstidpunkt ^definition = "Angivelse av den tidpunkt då ett prov är taget."
* bestarAv.bestarAv.avser.anatomiskLokalisation 0..1 CodeableConcept "anatomisk lokalisation (CV CWE)"
* bestarAv.bestarAv.avser.anatomiskLokalisation ^definition = "Kod som anger var provet är taget.

Exempel: höger arm, vänster njure.
Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* bestarAv.bestarAv.avser.kommentar 0..1 string "kommentar (ST)"
* bestarAv.bestarAv.avser.kommentar ^definition = "Angivelse av kommentar om enskilt prov."
* bestarAv.bestarAv.avser.forvarasI 0..* BackboneElement "förvaras i (Provbehållare)"
* bestarAv.bestarAv.avser.forvarasI ^definition = "Klassen Provbehållare håller information om den eller de provbehållare som provet förvaras i."
* bestarAv.bestarAv.avser.forvarasI._id 0..* Identifier "id (II)"
* bestarAv.bestarAv.avser.forvarasI._id ^definition = "Angivelse av identitetsbeteckning för en provbehållare."
* bestarAv.bestarAv.avser.forvarasI.typ 1..1 Coding "typ (CV)"
* bestarAv.bestarAv.avser.forvarasI.typ ^definition = "Kod för typ av provbehållare.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* bestarAv.bestarAv.avser.avser 0..* BackboneElement "avser (Provrelaterad aktivitet)"
* bestarAv.bestarAv.avser.avser ^definition = "Klassen Provrelaterad aktivitet håller information om aktiviteter relaterade till hantering av prov.
Inkluderar även t.ex. aktiviteter i samband med transport, frysning, förvaring, bearbetning och delning i sekundärprov."
* bestarAv.bestarAv.avser.avser.kod 1..1 CodeableConcept "kod (CV CWE)"
* bestarAv.bestarAv.avser.avser.kod ^definition = "Kod för provrelaterad aktivitet.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* bestarAv.bestarAv.avser.avser.tid 1..1 string "tid (type not given in the source model)"
* bestarAv.bestarAv.avser.avser.tid ^definition = "Angivelse av tid eller tidsintervall då den provrelaterade aktiviteten utfördes."
* bestarAv.bestarAv.avser.avser.metod 0..1 CodeableConcept "metod (CV CWE)"
* bestarAv.bestarAv.avser.avser.metod ^definition = "Kod för metod för provrelaterad aktivitet.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* avser 1..1 BackboneElement "avser (Patient)"
* avser ^definition = "Klassen Patient håller information om en person som erhåller eller är registrerad för att erhålla hälso- och sjukvård."
* avser._id 0..1 Identifier "id (II)"
* avser._id ^definition = "Angivelse av identitetsbeteckning för patient.

Detta kan vara av typen personnummer, samordningsnummer eller reservnummer."
* avser.antarRollen 1..1 BackboneElement "antar rollen (Person)"
* avser.antarRollen ^definition = "Supporting logical model generated from gloo4.xmi (source class: Person : Person)."
* avser.antarRollen._id 0..1 Identifier "id (II)"
* avser.antarRollen.namn 0..1 string "namn (ST)"
* avser.antarRollen.namn ^definition = "Angivelse av personnamn sammanslaget enligt formatet \"Mellannamn Efternamn, Förnamn\".

Om flera namn av samma typ förekommer ska dessa separeras med mellanslag."
* avser.antarRollen.fodelsetidpunkt 0..1 dateTime "födelsetidpunkt (TS)"
* avser.antarRollen.fodelsetidpunkt ^definition = "Angivelse av datum och eventuell tidpunkt då patienten är född.

Ska användas om patienten inte har personnummer samt i vissa fall för spädbarn. Om fullständigt födelsedatum inte är känt, anges uppskattad födelsetid. Exakt klockslag kan vara intressant för nyfödda barn, men formatet tillåter lägre precision:
Format: SSÅÅMMDDThhmmss, SSÅÅMMDDThhmm, SSÅÅMMDD, SSÅÅMM"
* avser.antarRollen.kon 0..1 Coding "kön (CV)"
* avser.antarRollen.kon ^definition = "Kod för patientens kön enligt folkbokföringen."
* harMottgares 0..1 BackboneElement "har mottgares (Signering)"
* harMottgares ^definition = "Klassen Signering håller information om tidsangivelse då ett relaterat objekt är signerat.
Inom laboratoriedomänen finns det fyra olika typer av signering. Signeringen avser hela laboratoriesvaret eller enskilda analyser.
1. Laboratoriesvaret signeras av en medicinskt ansvarig hälso- och sjukvårdspersonal på den ansvariga enheten.
Den ansvariga enheten kan vara den remissvarsmottagande enheten eller den utförande enheten (exempelvis vid patientnära analyser).
2. En enskild analys signeras av den hälso- och sjukvårdspersonal som utför analysen.
3. Laboratoriesvaret signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när det förs in i patientjournalen.
4. En enskild analys signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när den förs in i patientjournalen."
* harMottgares.tidpunkt 1..1 dateTime "tidpunkt (TS)"
* harMottgares.tidpunkt ^definition = "Angivelse av tidpunkt då signering genomfördes."
* harMottgares.utforsAv 1..1 BackboneElement "utförs av (Hälso- och sjukvårdspersonal)"
* harMottgares.utforsAv ^definition = "Klassen hälso- och sjukvårdspersonal håller information om person som i sitt yrke utför hälso- och sjukvård.
Hälso- och sjukvårdspersonal är oftast anställd av en vårdgivare. En vårdgivare kan ha anställd hälso- och sjukvårdspersonal, och ibland, som till exempel för enskild näringsidkare, kan rollerna sammanfalla."
* harMottgares.utforsAv._id 0..1 Identifier "id (II)"
* harMottgares.utforsAv._id ^definition = "Angivelse av identitetsbeteckning för hälso- och sjukvårdspersonal."
* harMottgares.utforsAv.namn 0..1 string "namn (ST)"
* harMottgares.utforsAv.namn ^definition = "Angivelse av personnamn sammanslaget enligt formatet \"Mellannamn Efternamn, Förnamn\".

Om flera namn av samma typ förekommer ska dessa separeras med mellanslag."
* harMottgares.utforsAv.befattning 0..1 CodeableConcept "befattning (CV CWE)"
* harMottgares.utforsAv.befattning ^definition = "Kod för hälso- och sjukvårdspersonalens befattning.
Om möjligt ska KV Befattning användas (notera dock att befattning INTE alltid kan jämställas med roll i detta avseende).

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* harMottgares.utforsAv.harUppdragFor 0..* BackboneElement "har uppdrag för (Organisatorisk enhet)"
* harMottgares.utforsAv.harUppdragFor ^definition = "Klassen Organisatorisk enhet håller information om formellt bildade enheter som tillhör en organisation."
* harMottgares.utforsAv.harUppdragFor._id 1..1 Identifier "id (II)"
* harMottgares.utforsAv.harUppdragFor._id ^definition = "Angivelse av identitetsbeteckning för den organisatoriska enheten.

Är alltid ett HSA-id."
* harMottgares.utforsAv.harUppdragFor.namn 0..1 string "namn (ST)"
* harMottgares.utforsAv.harUppdragFor.namn ^definition = "Angivelse av namn på den organisatoriska enheten."
* harMottgares.utforsAv.harUppdragFor.typAvVerksamhet 0..* Coding "typ av verksamhet (CV)"
* harMottgares.utforsAv.harUppdragFor.typAvVerksamhet ^definition = "Kod för typ av verksamhet som den organisatoriska enheten bedriver."
* harAnsvarigs 0..* BackboneElement "har ansvarigs (Signering)"
* harAnsvarigs ^definition = "Klassen Signering håller information om tidsangivelse då ett relaterat objekt är signerat.
Inom laboratoriedomänen finns det fyra olika typer av signering. Signeringen avser hela laboratoriesvaret eller enskilda analyser.
1. Laboratoriesvaret signeras av en medicinskt ansvarig hälso- och sjukvårdspersonal på den ansvariga enheten.
Den ansvariga enheten kan vara den remissvarsmottagande enheten eller den utförande enheten (exempelvis vid patientnära analyser).
2. En enskild analys signeras av den hälso- och sjukvårdspersonal som utför analysen.
3. Laboratoriesvaret signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när det förs in i patientjournalen.
4. En enskild analys signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när den förs in i patientjournalen."
* harAnsvarigs.tidpunkt 1..1 dateTime "tidpunkt (TS)"
* harAnsvarigs.tidpunkt ^definition = "Angivelse av tidpunkt då signering genomfördes."
* harAnsvarigs.utforsAv 1..1 BackboneElement "utförs av (Hälso- och sjukvårdspersonal)"
* harAnsvarigs.utforsAv ^definition = "Klassen hälso- och sjukvårdspersonal håller information om person som i sitt yrke utför hälso- och sjukvård.
Hälso- och sjukvårdspersonal är oftast anställd av en vårdgivare. En vårdgivare kan ha anställd hälso- och sjukvårdspersonal, och ibland, som till exempel för enskild näringsidkare, kan rollerna sammanfalla."
* harAnsvarigs.utforsAv._id 0..1 Identifier "id (II)"
* harAnsvarigs.utforsAv._id ^definition = "Angivelse av identitetsbeteckning för hälso- och sjukvårdspersonal."
* harAnsvarigs.utforsAv.namn 0..1 string "namn (ST)"
* harAnsvarigs.utforsAv.namn ^definition = "Angivelse av personnamn sammanslaget enligt formatet \"Mellannamn Efternamn, Förnamn\".

Om flera namn av samma typ förekommer ska dessa separeras med mellanslag."
* harAnsvarigs.utforsAv.befattning 0..1 CodeableConcept "befattning (CV CWE)"
* harAnsvarigs.utforsAv.befattning ^definition = "Kod för hälso- och sjukvårdspersonalens befattning.
Om möjligt ska KV Befattning användas (notera dock att befattning INTE alltid kan jämställas med roll i detta avseende).

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* harAnsvarigs.utforsAv.harUppdragFor 0..* BackboneElement "har uppdrag för (Organisatorisk enhet)"
* harAnsvarigs.utforsAv.harUppdragFor ^definition = "Klassen Organisatorisk enhet håller information om formellt bildade enheter som tillhör en organisation."
* harAnsvarigs.utforsAv.harUppdragFor._id 1..1 Identifier "id (II)"
* harAnsvarigs.utforsAv.harUppdragFor._id ^definition = "Angivelse av identitetsbeteckning för den organisatoriska enheten.

Är alltid ett HSA-id."
* harAnsvarigs.utforsAv.harUppdragFor.namn 0..1 string "namn (ST)"
* harAnsvarigs.utforsAv.harUppdragFor.namn ^definition = "Angivelse av namn på den organisatoriska enheten."
* harAnsvarigs.utforsAv.harUppdragFor.typAvVerksamhet 0..* Coding "typ av verksamhet (CV)"
* harAnsvarigs.utforsAv.harUppdragFor.typAvVerksamhet ^definition = "Kod för typ av verksamhet som den organisatoriska enheten bedriver."
* innehaller 0..1 BackboneElement "innehåller (Kontaktinformation)"
* innehaller ^definition = "Klassen Kontaktinformation håller information om vart eller till vem vården kan vända sig vid frågor om laboratoriesvaret."
* innehaller.text 1..1 string "text (ST)"
* innehaller.text ^definition = "Textuell beskrivning av kontaktinformation.  

Det kan t.ex. vara telefonnummer och öppettider till en kundtjänst, ett namn på en kontaktperson."
* harMedicinsktAnsvarig 1..1 BackboneElement "har medicinskt ansvarig (Hälso- och sjukvårdspersonal)"
* harMedicinsktAnsvarig ^definition = "Klassen hälso- och sjukvårdspersonal håller information om person som i sitt yrke utför hälso- och sjukvård.
Hälso- och sjukvårdspersonal är oftast anställd av en vårdgivare. En vårdgivare kan ha anställd hälso- och sjukvårdspersonal, och ibland, som till exempel för enskild näringsidkare, kan rollerna sammanfalla."
* harMedicinsktAnsvarig._id 0..1 Identifier "id (II)"
* harMedicinsktAnsvarig._id ^definition = "Angivelse av identitetsbeteckning för hälso- och sjukvårdspersonal."
* harMedicinsktAnsvarig.namn 0..1 string "namn (ST)"
* harMedicinsktAnsvarig.namn ^definition = "Angivelse av personnamn sammanslaget enligt formatet \"Mellannamn Efternamn, Förnamn\".

Om flera namn av samma typ förekommer ska dessa separeras med mellanslag."
* harMedicinsktAnsvarig.befattning 0..1 CodeableConcept "befattning (CV CWE)"
* harMedicinsktAnsvarig.befattning ^definition = "Kod för hälso- och sjukvårdspersonalens befattning.
Om möjligt ska KV Befattning användas (notera dock att befattning INTE alltid kan jämställas med roll i detta avseende).

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* harMedicinsktAnsvarig.harUppdragFor 0..* BackboneElement "har uppdrag för (Organisatorisk enhet)"
* harMedicinsktAnsvarig.harUppdragFor ^definition = "Klassen Organisatorisk enhet håller information om formellt bildade enheter som tillhör en organisation."
* harMedicinsktAnsvarig.harUppdragFor._id 1..1 Identifier "id (II)"
* harMedicinsktAnsvarig.harUppdragFor._id ^definition = "Angivelse av identitetsbeteckning för den organisatoriska enheten.

Är alltid ett HSA-id."
* harMedicinsktAnsvarig.harUppdragFor.namn 0..1 string "namn (ST)"
* harMedicinsktAnsvarig.harUppdragFor.namn ^definition = "Angivelse av namn på den organisatoriska enheten."
* harMedicinsktAnsvarig.harUppdragFor.typAvVerksamhet 0..* Coding "typ av verksamhet (CV)"
* harMedicinsktAnsvarig.harUppdragFor.typAvVerksamhet ^definition = "Kod för typ av verksamhet som den organisatoriska enheten bedriver."
* besvarar 0..1 BackboneElement "besvarar (Remiss)"
* besvarar ^definition = "Klassen Remiss håller information om den remiss som ligger till grund för svaret."
* besvarar.remissId 1..1 Identifier "remiss-id (II)"
* besvarar.remissId ^definition = "Angivelse av identitetsbeteckning för remissen.

Benämns även RID."
* besvarar.remisstidpunkt 1..1 dateTime "remisstidpunkt (TS)"
* besvarar.remisstidpunkt ^definition = "Angivelse av tidpunkt för när en viss remissversion skapades."
* besvarar.versionsnummer 0..1 integer "versionsnummer (INT)"
* besvarar.versionsnummer ^definition = "Angivelse av löpnummer för remissversion.

Varje ny version av en remiss behåller ursprungligt remiss-id och kan därför refereras av övriga versioner av samma remiss."
* besvarar.fragestallning 0..1 string "frågeställning (ST)"
* besvarar.fragestallning ^definition = "Angivelse av remissens frågeställning."
* besvarar.efterfragadTjanst 0..* CodeableConcept "efterfrågad tjänst (CV CWE)"
* besvarar.efterfragadTjanst ^definition = "Kod för typ av tjänst som efterfrågas i remissen.

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* besvarar.kommentarFranBestallare 0..1 string "kommentar från beställare (ST)"
* besvarar.kommentarFranBestallare ^definition = "Kommentar på beställningen av laboratorieundersökningen."
* besvarar.medicinskInformation 0..1 string "medicinsk information (ST)"
* besvarar.medicinskInformation ^definition = "Medicinsk information som angetts i beställningen relaterad till laboratorieundersökningen."
* besvarar.harRemittent 0..1 BackboneElement "har remittent (Hälso- och sjukvårdspersonal)"
* besvarar.harRemittent ^definition = "Klassen hälso- och sjukvårdspersonal håller information om person som i sitt yrke utför hälso- och sjukvård.
Hälso- och sjukvårdspersonal är oftast anställd av en vårdgivare. En vårdgivare kan ha anställd hälso- och sjukvårdspersonal, och ibland, som till exempel för enskild näringsidkare, kan rollerna sammanfalla."
* besvarar.harRemittent._id 0..1 Identifier "id (II)"
* besvarar.harRemittent._id ^definition = "Angivelse av identitetsbeteckning för hälso- och sjukvårdspersonal."
* besvarar.harRemittent.namn 0..1 string "namn (ST)"
* besvarar.harRemittent.namn ^definition = "Angivelse av personnamn sammanslaget enligt formatet \"Mellannamn Efternamn, Förnamn\".

Om flera namn av samma typ förekommer ska dessa separeras med mellanslag."
* besvarar.harRemittent.befattning 0..1 CodeableConcept "befattning (CV CWE)"
* besvarar.harRemittent.befattning ^definition = "Kod för hälso- och sjukvårdspersonalens befattning.
Om möjligt ska KV Befattning användas (notera dock att befattning INTE alltid kan jämställas med roll i detta avseende).

Om kod inte kan anges från nationellt urval kan originalText användas för textalternativ."
* besvarar.harRemittent.harUppdragFor 0..* BackboneElement "har uppdrag för (Organisatorisk enhet)"
* besvarar.harRemittent.harUppdragFor ^definition = "Klassen Organisatorisk enhet håller information om formellt bildade enheter som tillhör en organisation."
* besvarar.harRemittent.harUppdragFor._id 1..1 Identifier "id (II)"
* besvarar.harRemittent.harUppdragFor._id ^definition = "Angivelse av identitetsbeteckning för den organisatoriska enheten.

Är alltid ett HSA-id."
* besvarar.harRemittent.harUppdragFor.namn 0..1 string "namn (ST)"
* besvarar.harRemittent.harUppdragFor.namn ^definition = "Angivelse av namn på den organisatoriska enheten."
* besvarar.harRemittent.harUppdragFor.typAvVerksamhet 0..* Coding "typ av verksamhet (CV)"
* besvarar.harRemittent.harUppdragFor.typAvVerksamhet ^definition = "Kod för typ av verksamhet som den organisatoriska enheten bedriver."
