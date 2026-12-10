This page lists the requirements in the GLOO 4 information model (the requirement diagram *Laboratoriemedicin-krav* in the Visual Paradigm model), as they appear in the model. In version 1 of this guide, these requirements are the clinical requirements that the FHIR profiles are checked against.

> **Draft.** The column *Proposed FHIR element* is a first draft, made when the guide was set up. It has not been reviewed by the working group. Tracing each requirement to a profile, an element and an example is a work item of its own (see the [issues on GitHub](https://github.com/HL7Sweden/laboratory/issues)).

### How the requirements are used

- **Requirements on the content** (most of REQ026–REQ111) say what the laboratory report must be able to express. Each of them is to be traced to an element in a profile of this guide, and to at least one example.
- **Requirements on the scope** (REQ013–REQ019) say which laboratory disciplines and which consumers the specification serves. They are input to the scope decisions for version 1: see [Use cases](use-cases.html).
- **Requirements on the specification itself** (for example REQ008–REQ012, REQ020–REQ025, REQ028–REQ029, REQ031–REQ032) are about how GLOO was to be specified. Whether, and how, they apply to a FHIR guide is to be decided.
- Some requirements have no text in the exported model (REQ106–REQ108, REQ110–REQ111). They are to be looked up in the source.

Whether this set of requirements is the complete clinical requirements for the guide, or whether requirements are to be added (for example from the European Health Data Space), is an open question.

### Requirements

| Id | Requirement (GLOO 4, Swedish) | Proposed FHIR element (draft) |
|---|---|---|
| REQ008 | Specifikationerna ska bidra till att åstadkomma en ökad interoperabilitet inom laboratoriedomänen |  |
| REQ009 | Specifikationerna ska standardisera informationsstruktur i laboratoriesvar |  |
| REQ010 | Specifikationerna ska standardisera kodverk i laboratoriesvar |  |
| REQ011 | Specifikationerna ska standardisera kommunikation mellan beställar- och laboratoriesystem (beställning/svar) |  |
| REQ012 | Tjänsten ska stödja konsumenternas behov av innehåll och struktur i laboratoriesvar |  |
| REQ013 | Det ska finnas stöd för laboratoriesvar inom domänen klinisk kemi | Scope: discipline (issue) |
| REQ014 | Det ska finnas stöd för laboratoriesvar inom domänen mikrobiologi | Scope: discipline (issue) |
| REQ015 | Det ska finnas stöd för laboratoriesvar inom domänen immunologi | Scope: discipline (issue) |
| REQ016 | Det ska finnas stöd för laboratoriesvar inom domänen patologi | Scope: discipline (issue) |
| REQ017 | Stödja behov från invånartjänster | Use cases |
| REQ018 | Stödja behov från hälso- och sjukvård | Use cases |
| REQ019 | Stödja behov från uppföljning | Use cases |
| REQ020 | Information ska presenteras på ett tydligt, lättillgängligt och begripligt sätt för slutanvändaren. Specifikationerna ska anvisa hur informationen ska presenteras för att minimera risken för feltolkning. |  |
| REQ021 | Presentationsanvisning för system riktade till hälso- och sjukvårdspersonal |  |
| REQ022 | Presentationsanvisning för system riktade till patienter |  |
| REQ023 | Undvika att dublettlabbsvar presenteras för användare (trots möjlighet att producera tjänster från olika system) |  |
| REQ024 | Möjliggöra ett framtida ökat behov av struktur och kodning inom befintliga specifikationer |  |
| REQ025 | Modeller ska vara baserad på verksamhetsnära och terminologiskt korrekt fackspråk |  |
| REQ026 | Resultat av flera analyser ska kunna grupperas och förses med en gemensam kommentar | Composition.section, Observation.hasMember |
| REQ027 | Begreppen Delsvar, preliminärsvar och slutsvar ska beskrivas och hanteras på ett nationellt normerat sätt | DiagnosticReport.status, Composition.status |
| REQ028 | I och med att laboratoriemedicinsk information är av känslig karaktär kan fel i hanteringen leda till allvarliga vårdskador. Detta medför att det är viktigt att utveckling av nya tjänstekontrakt, samt införande av dessa i verksamheter, testas grundligt och på ett strukturerat sätt |  |
| REQ029 | Specifikationerna ska följa Ineras regelverk utan avsteg |  |
| REQ030 | Det ska gå att ange namn för hälso- och sjukvårdspersonal | Practitioner.name |
| REQ031 | Specifikationerna ska beskriva processen från beställning till svar |  |
| REQ032 | Jämför och harmonisera med standarder: NI/FHIR |  |
| REQ033 | Slutanvändare ska kunna sortera och filtrera analysresultat/analysgrupp |  |
| REQ034 | Utförande organisation ska kunna kategorisera sig inom medicinskt område/disciplin |  |
| REQ035 | Signering ska finnas med i modellen | Composition.attester |
| REQ036 | Det ska finnas ett standardiserat kodverk/urval för provmaterial |  |
| REQ037 | Det ska finnas ett standardiserat kodverk/urval för lokalisation |  |
| REQ038 | Det ska finnas ett standardiserat kodverk/urval för analysmetod |  |
| REQ039 | Det ska finnas ett standardiserat kodverk/urval för egenskaper hos mikroorganismer |  |
| REQ041 | Det ska finnas ett standardiserat kodverk/urval för bakterieart |  |
| REQ042 | Det ska finnas ett standardiserat kodverk/urval för beställningskoder |  |
| REQ043 | Det ska finnas ett standardiserat kodverk/urval för utförd analys |  |
| REQ044 | Det ska finnas möjlighet att representera resistenstabell som en strukturerad text i mikrobiologiska svar |  |
| REQ045 | Det ska finnas möjlighet att representera resistenstabell som en informatisk struktur i mikrobiologiska svar |  |
| REQ046 | Det ska finnas möjlighet att ange utförande enhet för enskild analys | Observation.performer |
| REQ047 | Det ska finnas möjlighet att ange ansvarig enhet för laboratoriesvar | DiagnosticReport.performer |
| REQ048 | Specifikationerna ska beskriva hantering av multidisciplinära svar |  |
| REQ049 | Specifikationerna ska klargöra juridiska aspekter kring hantering av laboratoriesvar |  |
| REQ050 | Verksamheten vill hålla ihop en del analyser som hör ihop |  |
| REQ051 | Provtagningstidpunkten med precision minut är viktigt att veta | Specimen.collection.collectedDateTime |
| REQ052 | Det finns behov av att se var provet är analyserat och vem står för svaret |  |
| REQ053 | Det ska kunna visas om informationen(analysen eller verksamheten) är ackrediterat | Observation.extension:accredited (from EU Lab) |
| REQ054 | Informationsmodell |  |
| REQ055 | Ett laboratoriesvar ska kunna vara av typen slutsvar | DiagnosticReport.status |
| REQ056 | Ett laboratoriesvar ska kunna vara av typen delsvar | DiagnosticReport.status |
| REQ057 | Ett laboratoriesvar ska kunna vara av typen preliminärsvar | DiagnosticReport.status |
| REQ058 | Ett laboratoriesvar ska kunna innehålla en kommentar som avser hela svaret | DiagnosticReport.conclusion |
| REQ059 | Det ska gå att via ett laboratoriesvar skicka ett textuellt meddelande utan att någon analys har utförts, exemeplvis för att kunna meddela att analys ej har kunnat utföras. |  |
| REQ060 | Det ska gå att ange en tidpunkt som anger när svaret har skapats | DiagnosticReport.issued, Composition.date |
| REQ061 | Det ska gå att ange ett laboratorieinternt id för ett labbsvar | DiagnosticReport.identifier |
| REQ062 | Det ska gå att ange ett universellt unikt id för ett labbsvar | DiagnosticReport.identifier, Bundle.identifier |
| REQ063 | Det ska gå att gruppera ett antal utförda analyser i en analysgrupp. | Composition.section, Observation.hasMember |
| REQ064 | Det ska gå att ange en kommentar som avser alla analyser i en analysgrupp | Composition.section.text |
| REQ065 | Det ska gå att ange en kod på en analysgrupp för att kunna filtrera och sortera resultat | Composition.section.code |
| REQ066 | Det ska gå att ange en tidpunkt då en viss analys har utförts | Observation.effective[x] or Observation.issued |
| REQ067 | Det ska gå att ange en NPU-kod för vilken analys som har utförts | Observation.code |
| REQ068 | Det ska gå att komplettera NPU-koden för utförd analys med en separat kod som anger vilken analysmetod som använts. | Observation.method |
| REQ069 | Det ska gå att ange en status som anger om en analys är klar, avbruten eller pågående då svaret skrevs. | Observation.status |
| REQ070 | Det ska gå att ange en kommentar på en utförd analys | Observation.note |
| REQ071 | Det ska gå att ange om en analys har utförts med en ackrediterad metod | Observation.extension:accredited (from EU Lab) |
| REQ072 | Det ska gå att ange vilken analysutrustning som har använts för att utföra en viss analys | Observation.device |
| REQ073 | Det ska gå att ange vilken analysutrustning som har använts för att utföra en viss analys | Observation.device |
| REQ074 | Det ska gå att ange en kod som resultat från en analys | Observation.valueCodeableConcept |
| REQ075 | Det ska gå att ange ett mätvärde som resultat från en analys (numeriskt värde + enhet) | Observation.valueQuantity |
| REQ076 | Det ska gå att ange en kommentar till resultatet från en analys | Observation.note |
| REQ077 | Det ska gå att markera om ett resultat är patologiskt | Observation.interpretation |
| REQ078 | Det ska gå att markera ett resultat med andra typer av tolkningar från ett kodverk för detta | Observation.interpretation |
| REQ079 | Det ska gå att relatera ett analysresultat med en referens (referensintervall/referensvärde) | Observation.referenceRange |
| REQ080 | Det ska gå att ange att en referens avser en viss population (kodad) | Observation.referenceRange.appliesTo |
| REQ081 | Det ska gå att ange en kommentar till en viss referens | Observation.referenceRange.text |
| REQ082 | Det ska gå att uttrycka en referens textuellt | Observation.referenceRange.text |
| REQ083 | Det ska gå att ange att en viss analys har utförts av en annan utförare inom en annan organisation | Observation.performer |
| REQ084 | Det ska gå att ange ett id för en organisatorisk enhet | Organization.identifier |
| REQ085 | Det ska gå att ange ett namn på en organisatorisk enhet | Organization.name |
| REQ086 | Det ska gå att ange vilken typ av verksamhet en viss organisation bedriver (t.ex mikrobiologiskt laboratorium) | Organization.type |
| REQ087 | Typ av verksamhet ska anges enligt HSA verksamhetskod | Organization.type |
| REQ088 | Ett laboratoriesvar ska kunna referera till den remiss som svaret avser | DiagnosticReport.basedOn |
| REQ089 | För en referrerad remiss ska remiss-id kunna anges | ServiceRequest.identifier |
| REQ090 | För en referrerad remiss ska remisstidpunkt kunna anges | ServiceRequest.authoredOn |
| REQ091 | För en referrerad remiss ska version av remiss kunna anges |  |
| REQ092 | För en referrerad remiss ska en textuell frågeställning kunna anges | ServiceRequest.reasonCode |
| REQ093 | För en referrerad remiss ska efterfrågad tjänst/tjänster kunna anges | ServiceRequest.code |
| REQ094 | För en analys ska man kunna ange vilket prov analysen har utförts på | Observation.specimen |
| REQ095 | För ett prov ska man kunna ange provtagningstidpunkt | Specimen.collection.collected[x] |
| REQ096 | För ett prov ska man kunna ange vilken typ av provmaterial det består av (exempelvis blod, urin, etc.) | Specimen.type |
| REQ097 | För ett prov ska man kunna ange var på patienten ett prov har tagits | Specimen.collection.bodySite |
| REQ098 | För ett prov ska provtagarens provkommentar kunna anges | Specimen.note |
| REQ099 | För ett prov ska ankomsttid till laboratoriet kunna anges | Specimen.receivedTime |
| REQ100 | Det ska vara möjligt att ange att ett prov förvaras i en eller flera provbehållare | Specimen.container |
| REQ101 | Det ska vara möjligt att ange typ av provbehållare | Specimen.container.type |
| REQ102 | Det ska gå att ange vilken patient ett svar avser | DiagnosticReport.subject |
| REQ103 | Det ska gå att ange en identitet för en patient (personnummer, samordningsnummer, nationellt reservnummer) | Patient.identifier (SE Base Patient) |
| REQ104 | Det ska gå att ange vilket datum en patient är född | Patient.birthDate |
| REQ105 | Hälso- och sjukvårdspersonal ska identifieras med HSA-id | Practitioner.identifier (SE Base Practitioner) |
| REQ106 | *(no text in the model)* |  |
| REQ107 | *(no text in the model)* |  |
| REQ108 | *(no text in the model)* |  |
| REQ109 | Det ska vara möjligt att ange vilken befattning en hälso- och sjukvårdspersonal innehar | PractitionerRole.code |
| REQ110 | *(no text in the model)* |  |
| REQ111 | *(no text in the model)* |  |
