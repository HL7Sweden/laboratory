// ─────────────────────────────────────────────────────────────────────────────────────────────
// The service contract GetLaboratoryOrderOutcome 4.2 (riv.clinicalprocess.healthcond.actoutcome
// 4.2.3) as FHIR logical models. GENERATED: do not edit by hand.
//
// Sources, both at https://bitbucket.org/rivta-domains/riv.clinicalprocess.healthcond.actoutcome/src/4.2.3/:
//   - the XML schemas (schemas/core_components/clinicalprocess_healthcond_actoutcome_4.2.xsd,
//     _4.1_ext.xsd, _4.2_ext.xsd and schemas/interactions/GetLaboratoryOrderOutcomeInteraction/
//     GetLaboratoryOrderOutcomeResponder_4.2.xsd): the elements, their order, nesting and types;
//   - the TKB (docs/TKB_clinicalprocess_healthcond_actoutcome.docx): the field rules (definitions,
//     cardinalities), the rules (regler), the data types (chapter 5) and the mapping table between
//     the XML schema and the information model.
// The mapping to the profiles (Mapping gloo4-tk-selab) is taken from the page Mapping from GLOO
// (input/pagecontent/mapping.md). If that page changes, generate this file again.
//
// Rules for the conversion:
//   - one logical model for the response (LaboratoryOrderOutcome, one laboratory report) and one
//     for the request (GetLaboratoryOrderOutcome); the elements are nested as in the XML schema;
//   - the element names are those of the XML schema, except id and extension, which are identifier and
//     extensionValue (they would collide with Element.id and Element.extension); the name in the
//     schema is in the short;
//   - the cardinality is that of the field rules where it is stricter than the XML schema; the
//     cardinality of the schema is then in the comment;
//   - the complex data types of the contract (IIType, CVType, PQType, PQIntervalType,
//     TimePeriodType, DatePeriodType, AnyValueType) are logical models of their own; the simple
//     types are FHIR primitives: TimeStampType dateTime, DateType date, UUIDType and
//     DecimalPrimitiveType string. The type in the contract is in the short;
//   - analysis/result/related (AnalysisType) is a contentReference to analysis;
//   - the extension points (xs:any namespace="##other") are left out;
//   - the definition is the description in the field rules, in Swedish; rules are in the comment.
// ─────────────────────────────────────────────────────────────────────────────────────────────

Logical: Gloo4TkLaboratoryOrderOutcome
Id: Gloo4TkLaboratoryOrderOutcome
Title: "GetLaboratoryOrderOutcome 4.2: laboratoryOrderOutcome"
Description: "Ett laboratoriesvar i svaret från tjänstekontraktet GetLaboratoryOrderOutcome 4.2 (riv.clinicalprocess.healthcond.actoutcome 4.2.3), med elementen i XML-schemat och beskrivningarna i TKB:ns fältregler."
Parent: Base
Characteristics: #can-be-target
* header 1..1 BackboneElement "header (HeaderType)"
* header ^definition = "Innehåller information som är gemensam för uppgifter i patientjournalen som tillgängliggörs, exempelvis information om vilken hälso- och sjukvårdspersonal som är angiven som författare av en uppgift samt information om signering."
* header.accessControlHeader 1..1 BackboneElement "accessControlHeader (AccessControlHeaderType)"
* header.accessControlHeader ^definition = "Information som används för kontroll av åtkomst. Tjänstekonsumenten får enbart ta del av uppgifterna i AccessControlHeaderType innan övrig information om uppgift i patientjournal kan bearbetas."
* header.accessControlHeader.accountableCareGiver 1..1 Gloo4TkIIType "accountableCareGiver (IIType)"
* header.accessControlHeader.accountableCareGiver ^definition = "Id för uppgiftsägande vårdgivare [R15].
I första hand HSA-id, i andra hand organisationsnummer.
Om HSA-id används:
root sätts till OID för HSA-katalogen (1.2.752.129.2.1.4.1)
extension sätts till HSA-id
Om organisationsnummer används:
root sätts till OID för organisationsnummer (1.2.752.29.4.3)
extension sätts till organisationsnumret. Enskild näringsidkare har i rollen som juridisk person sitt personnummer som organisationsnummer."
* header.accessControlHeader.accountableCareGiver ^comment = "Regel 2.1: Fältet krävs för spärrhantering, åtkomstkontroll samt loggning enligt PDL. Om HSA-id för vårdenhet och vårdgivare inte kan lämnas kommer elementet inte visas upp av tjänstekonsumenter inom sammanhållen journalföring."
* header.accessControlHeader.accountableCareUnit 1..1 Gloo4TkIIType "accountableCareUnit (IIType)"
* header.accessControlHeader.accountableCareUnit ^definition = "HSA-id för vårdenheten [R15] där uppgiften är dokumenterad.
root sätts till OID för HSA-katalogen (1.2.752.129.2.1.4.1)
extension sätts till HSA-id"
* header.accessControlHeader.accountableCareUnit ^comment = "Kardinalitet i XML-schemat: 0..1. Kardinaliteten ovan är den i TKB:ns fältregler.
Regel 2.1: Fältet krävs för spärrhantering, åtkomstkontroll samt loggning enligt PDL. Om HSA-id för vårdenhet och vårdgivare inte kan lämnas kommer elementet inte visas upp av tjänstekonsumenter inom sammanhållen journalföring."
* header.accessControlHeader.originalPatientId 0..1 Gloo4TkIIType "originalPatientId (IIType)"
* header.accessControlHeader.originalPatientId ^definition = "Personidentifieraren som den tillgängliggjorda uppgiften lagrades under då den skapades. Detta fält anges endast då det skiljer sig från patientId, exempelvis då patienten tidigare erhållit vård som dokumenterats under ett samordningsnummer för att sedan bli folkbokförd i Sverige och få ett personnummer.
root sätts till OID för typ av personidentifierare.
För personnummer ska Skatteverkets OID för personnummer (1.2.752.129.2.1.3.1) användas.
För samordningsnummer skall Skatteverkets OID för samordningsnummer (1.2.752.129.2.1.3.3) användas.
För andra typer av personidentifierare sätts root till aktuell OID.
extension sätts till patientens identifierare. Anges med 12 tecken utan avskiljare."
* header.accessControlHeader.careProcessId 0..1 string "careProcessId (UUIDType)"
* header.accessControlHeader.careProcessId ^definition = "Id för den individanpassade vårdprocess som uppgiften journalförts inom ramen för. Består av ett lokalt genererat UUID."
* header.accessControlHeader.lockTime 0..0 dateTime "lockTime (TimeStampType, YYYYMMDDhhmmss)"
* header.accessControlHeader.lockTime ^definition = "(No description in the field rules of the TKB.)"
* header.accessControlHeader.lockTime ^comment = "Kardinalitet i XML-schemat: 0..1. Kardinaliteten ovan är den i TKB:ns fältregler.
Regel 2.2: Detta element skall ej användas. Enligt SOSFS 2016:40 ska det ej längre finnas möjlighet att låsa osignerade journalanteckningar"
* header.accessControlHeader.blockComparisonTime 1..1 dateTime "blockComparisonTime (TimeStampType, YYYYMMDDhhmmss)"
* header.accessControlHeader.blockComparisonTime ^definition = "Den tidpunkt mot vilken spärrkontroll sker vid åtkomst med syftet sammanhållen journalföring. Gäller både yttre (mellan vårdgivare) och inre (mellan vårdenheter) spärr.
I detta fält anges provtagningstidpunkt. Om ett svar innehåller analyser utförda på olika prov anges tidpunkt för det senast tagna provet."
* header.accessControlHeader.approvedForPatient 1..1 boolean "approvedForPatient (boolean)"
* header.accessControlHeader.approvedForPatient ^definition = "Ansvarig vårdpersonals beslut, alternativt verksamhetens policy och regler (men- och sekretessprövning), huruvida uppgiften får delas till patient för ändamålet patients åtkomst (Individens direktåtkomst).
Om uppgiften beslutas delas sätts värdet till true, i annat fall till false. False innebär att uppgiften inte får delas till patient.
Notera att värdet kan, för samma uppgift, förändras med tiden på grund av att rådrumstid har passerats, eller att verksamheten ändrat policy för vad som lämnas ut till patient. I sådana fall skall källsystemet uppdatera engagemangsindex."
* header.accessControlHeader.patientId 0..1 Gloo4TkIIType "patientId (IIType)"
* header.accessControlHeader.patientId ^definition = "Personidentifierare för patienten.
root sätts till OID för typ av personidentifierare.
För personnummer ska Skatteverkets OID för personnummer (1.2.752.129.2.1.3.1) användas.
För samordningsnummer skall Skatteverkets OID för samordningsnummer (1.2.752.129.2.1.3.3) användas.
För andra typer av personidentifierare sätts root till aktuell OID.
extension sätts till patientens identifierare. Anges med 12 tecken utan avskiljare.
Obligatorisk vid nyanslutning"
* header.sourceSystemId 1..1 Gloo4TkIIType "sourceSystemId (IIType)"
* header.sourceSystemId ^definition = "Det källsystem som uppgiften lagras i.
root sätts till OID för HSA-katalogen (1.2.752.129.2.1.4.1)
extension sätts till källsystemets HSA-id"
* header.record 1..1 BackboneElement "record (RecordType)"
* header.record ^definition = "Information avseende uppgiften som tillgängliggörs."
* header.record.identifier 1..1 Gloo4TkIIType "id (IIType)"
* header.record.identifier ^definition = "Identifierare för uppgift i patientjournal.
Identifieraren ska vara konsistent och beständig mellan olika majorversioner av ett tjänstekontrakt. Detta för att en tjänstekonsument ska kunna ta bort dubbletter från de tjänsteproducenter som producerar via flera majorversioner. Ett exempel på detta är att en vårdkontakt ska ha samma identifierare i majorversion 3 och 4 av ett tjänstekontrakt för att läsa vårdkontakter.
Identifieraren ska även vara konsistent och beständig mellan olika tjänstekontrakt. Ett exempel på detta är att samma remiss-identitet ska användas i ett tjänstekontrakt för att läsa remisser, samt tjänstekontraktet som läser remissvar som refererar till den ursprungliga remissen.
Motsvarar Laboratoriesvar.id i informationsspecifikationen [R6]"
* header.record.timestamp 1..1 dateTime "timestamp (TimeStampType, YYYYMMDDhhmmss)"
* header.record.timestamp ^definition = "Den tidpunkt då uppgiften skapades i tjänsteproducentens källsystem. Denna information ska vara beständig även om tjänsteproducenten migrerat uppgiften från ett källsystem till en annat.
Motsvarar Laboratoriesvar.svarstidpunkt i informationsspecifikationen [R6]"
* header.author 0..1 BackboneElement "author (AuthorType)"
* header.author ^definition = "Information avseende dokumentation av uppgiften som tillgängliggörs.
Notera att den som registrerar uppgiften från annan källa, exempelvis en medicinsk sekreterare som transkriberar ett diktat, inte avses."
* header.author.identifier 0..1 Gloo4TkIIType "id (IIType)"
* header.author.identifier ^definition = "HSA-id för hälso- och sjukvårdspersonal som dokumenterat uppgiften som tillgängliggörs.
root sätts till OID för HSA-id (1.2.752.129.2.1.4.1)
extension sätts till HSA-id"
* header.author.name 0..1 string "name (string)"
* header.author.name ^definition = "Namn på hälso- och sjukvårdspersonal. Anges med tilltalsnamn och efternamn."
* header.author.timestamp 1..1 dateTime "timestamp (TimeStampType, YYYYMMDDhhmmss)"
* header.author.timestamp ^definition = "Tidpunkt då uppgiften dokumenterades eller senast uppdaterades.
I de fall då uppgiften ursprungligen dokumenterats eller uppdaterats i ett annat informationssystem än tjänsteproducentens källsystem (t.ex. laboratorieinformationssystem), ska tidpunkten spegla informationen från systemet där uppgiften ursprungligen dokumenterades."
* header.author.byRole 0..1 Gloo4TkCVType "byRole (CVType)"
* header.author.byRole ^definition = "Information om hälso- och sjukvårdspersonalens befattning så som den var angiven i HSA-katalogen vid dokumentationstidpunkten.
Anges med HSAs kodverk Befattning  (OID: 1.2.752.129.2.2.1.4).
Om kod inte är tillgänglig anges befattning som klartext i datatypens attribut originalText."
* header.author.orgUnit 0..1 BackboneElement "orgUnit (OrgUnitType)"
* header.author.orgUnit ^definition = "Den organisation som hälso- och sjukvårdspersonalen är uppdragstagare på."
* header.author.orgUnit.identifier 0..1 Gloo4TkIIType "id (IIType)"
* header.author.orgUnit.identifier ^definition = "(No description in the field rules of the TKB.)"
* header.author.orgUnit.name 1..1 string "name (string)"
* header.author.orgUnit.name ^definition = "(No description in the field rules of the TKB.)"
* header.signature 0..1 BackboneElement "signature (AuthorType)"
* header.signature ^definition = "Information avseende signering av laboratoriesvaret.
Laboratoriesvaret signeras av en medicinskt ansvarig hälso- och sjukvårdspersonal på den ansvariga enheten.
Den ansvariga enheten kan vara den remissmottagande enheten eller den utförande enheten (exempelvis vid patientnära analyser)."
* header.signature.identifier 0..1 Gloo4TkIIType "id (IIType)"
* header.signature.identifier ^definition = "HSA-id för hälso- och sjukvårdspersonal som signerat uppgiften som tillgängliggörs.
root sätts till OID för HSA-id (1.2.752.129.2.1.4.1)
extension sätts till HSA-id"
* header.signature.name 0..1 string "name (string)"
* header.signature.name ^definition = "Namn på hälso- och sjukvårdspersonal. Anges med tilltalsnamn och efternamn."
* header.signature.timestamp 1..1 dateTime "timestamp (TimeStampType, YYYYMMDDhhmmss)"
* header.signature.timestamp ^definition = "Tidpunkt då uppgiften signerades."
* header.signature.byRole 0..1 Gloo4TkCVType "byRole (CVType)"
* header.signature.byRole ^definition = "Information om hälso- och sjukvårdspersonalens befattning så som den var angiven i HSA-katalogen vid signeringstidpunkten.
Anges med HSAs kodverk Befattning  (OID: 1.2.752.129.2.2.1.4).
Om kod inte är tillgänglig anges befattning i klartext i datatypens attribut originalText."
* header.signature.orgUnit 0..0 BackboneElement "orgUnit (OrgUnitType)"
* header.signature.orgUnit ^definition = "Anges ej för Signature"
* header.signature.orgUnit ^comment = "Kardinalitet i XML-schemat: 0..1. Kardinaliteten ovan är den i TKB:ns fältregler."
* header.signature.orgUnit.identifier 0..1 Gloo4TkIIType "id (IIType)"
* header.signature.orgUnit.identifier ^definition = "(No description in the field rules of the TKB.)"
* header.signature.orgUnit.name 1..1 string "name (string)"
* header.signature.orgUnit.name ^definition = "(No description in the field rules of the TKB.)"
* body 1..1 BackboneElement "body (LaboratoryOrderOutcomeBodyType)"
* body ^definition = "Information om laboratoriesvaret."
* body.identifier 1..1 Gloo4TkIIType "identifier (IIType)"
* body.identifier ^definition = "Angivelse av identitetsbeteckning för laboratoriesvaret."
* body.laboratoryIdentifier 0..1 Gloo4TkIIType "laboratoryIdentifier (IIType)"
* body.laboratoryIdentifier ^definition = "Angivelse av identitetsbeteckning för laboratoriets arbetsorder.
Benämns även som LID."
* body.type 1..1 Gloo4TkCVType "type (CVType)"
* body.type ^definition = "Kod för status av laboratoriesvar. Använd FHIR value set Diagnostic Report Status. Giltiga koder är final, partial eller preliminary. Se kodverket för beskrivning av respektive kod.
code:  En av koderna final, partial eller preliminary
codeSystem:  2.16.840.1.113883.4.642.3.235
displayName: Klartext motsvarande den använda koden."
* body.text 0..1 string "text (string)"
* body.text ^definition = "Angivelse av utlåtande eller kommentar som gäller hela laboratoriesvaret."
* body.referral 0..1 BackboneElement "referral (ReferralType)"
* body.referral ^definition = "Den remiss som ligger till grund för svaret."
* body.referral.identifier 1..1 Gloo4TkIIType "identifier (IIType)"
* body.referral.identifier ^definition = "Angivelse av identitetsbeteckning för remissen.
root: logisk adress
extension: remissens id, även kallad RID"
* body.referral.timestamp 1..1 dateTime "timestamp (TimeStampType, YYYYMMDDhhmmss)"
* body.referral.timestamp ^definition = "Tidsangivelse för när remiss skapats."
* body.referral.version 0..1 integer "version (integer)"
* body.referral.version ^definition = "Version av remiss."
* body.referral.question 0..1 string "question (string)"
* body.referral.question ^definition = "Remissens frågeställning."
* body.referral.requestedCareService 0..* Gloo4TkCVType "requestedCareService (CVType)"
* body.referral.requestedCareService ^definition = "Kod för efterfrågad tjänst från utbudskatalog.
Det finns inget kodverk eller urval utpekat för detta attribut. Regel 3.4
Om kod ej kan anges kan datatypens attribut originalText användas för en fritextrepresentation."
* body.referral.requestedCareService ^comment = "Regel 3.4: Tjänstekonsumenten kan i sin egen dokumentation hänvisa till en interaktionsöverenskommelse för att specificera giltiga kodverk eller urval för detta attribut. Om ingen sådan hänvisning finns krävs att tjänstekonsumenten kan hantera alla producerade koder. Detta görs vanligen genom att presentera displayName i sin helhet."
* body.referral.requester 0..1 BackboneElement "requester (ActorType)"
* body.referral.requester ^definition = "Hälso- och sjukvårdspersonal som skrivit remiss."
* body.referral.requester.identifier 0..1 Gloo4TkIIType "id (IIType)"
* body.referral.requester.identifier ^definition = "HSA-id för hälso- och sjukvårdspersonal.
root sätts till OID för HSA-id (1.2.752.129.2.1.4.1)
extension sätts till HSA-id"
* body.referral.requester.name 0..1 string "name (string)"
* body.referral.requester.name ^definition = "Namn på hälso- och sjukvårdspersonal"
* body.referral.requester.byRole 0..1 Gloo4TkCVType "byRole (CVType)"
* body.referral.requester.byRole ^definition = "Information om hälso- och sjukvårdspersonalens befattning. Om möjligt skall kod från HSA:s kodverk Befattning (OID: 1.2.752.129.2.2.1.4) [R3] användas för att ange personens befattning så som den var angiven i HSA-katalogen vid tidpunkten. Om kod inte är tillgänglig anges befattning i klartext i CV-typens attribut originalText."
* body.referral.requester.orgUnit 0..1 BackboneElement "orgUnit (OrgUnitType)"
* body.referral.requester.orgUnit ^definition = "Den organisation som remittenten är uppdragstagare på. För detta fält är det obligatoriskt att ange både orgUnitType.id samt orgUnitType.name."
* body.referral.requester.orgUnit.identifier 0..1 Gloo4TkIIType "id (IIType)"
* body.referral.requester.orgUnit.identifier ^definition = "(No description in the field rules of the TKB.)"
* body.referral.requester.orgUnit.name 1..1 string "name (string)"
* body.referral.requester.orgUnit.name ^definition = "(No description in the field rules of the TKB.)"
* body.referral.referralInformation 0..1 BackboneElement "referralInformation (ReferralInformationType)"
* body.referral.referralInformation ^definition = "Ytterligare information från beställaren."
* body.referral.referralInformation.referralComment 0..1 string "referralComment (string)"
* body.referral.referralInformation.referralComment ^definition = "Kommentar på beställningen av laboratorieundersökningen."
* body.referral.referralInformation.referralMedicalInformation 0..1 string "referralMedicalInformation (string)"
* body.referral.referralInformation.referralMedicalInformation ^definition = "Medicinsk information som angetts i beställningen relaterad till laboratorieundersökningen."
* body.groupOfAnalyses 0..* BackboneElement "groupOfAnalyses (GroupOfAnalysesType)"
* body.groupOfAnalyses ^definition = "Grupperar ett antal analyser som utförs på ett eller flera prov från samma provgivare och som man väljer att betrakta som en enhet. Detta är en möjlighet för ett laboratorium att för ett givet svar kommentera en egen vald mängd analyser med en gemensam gruppkommentar. En grupp som endast innehåller en enda analys utan angivelse av name eller code ska tolkas som att analysen inte är grupperad. Det är inte tillåtet att ha en grupp med flera analyser utan att ange attributet name eller code."
* body.groupOfAnalyses ^comment = "Regel 3.1: Om en groupOfAnalyses innehåller fler än en analysis måste attributet name eller code vara angivet."
* body.groupOfAnalyses.name 0..1 string "name (string)"
* body.groupOfAnalyses.name ^definition = "Namn eller benämning för hela analysgruppen.
Obligatorisk om attributet comment anges."
* body.groupOfAnalyses.comment 0..1 string "comment (string)"
* body.groupOfAnalyses.comment ^definition = "Kommentar för hela analysgruppen. Om en kommentar anges ska även attributet name anges."
* body.groupOfAnalyses.code 0..1 Gloo4TkCVType "code (CVType)"
* body.groupOfAnalyses.code ^definition = "Listkoder (NPU) som fungerar som en rubrik-kod för de ingående analyserna.
code.code: Kod från “Urval analyskoder laboratoriemedicin” (se [R16])
code.codeSystem: 1.2.752.108.1
Regel 3.5
Om kod ej kan anges kan datatypens attribut originalText användas för en fritextrepresentation."
* body.groupOfAnalyses.code ^comment = "Regel 3.5: Observera att urvalet kan komma att kompletteras över tid vilket medför att nyttjare av tjänstekontraktet behöver vara förberedda på att nya koder kan tillkomma utan att versionen på tjänstekontraktet uppdateras."
* body.groupOfAnalyses.analysis 1..* BackboneElement "analysis (AnalysisType)"
* body.groupOfAnalyses.analysis ^definition = "Utförd analys."
* body.groupOfAnalyses.analysis.identifier 0..1 Gloo4TkIIType "identifier (IIType)"
* body.groupOfAnalyses.analysis.identifier ^definition = "Id för utförd analys."
* body.groupOfAnalyses.analysis.timestamp 0..1 dateTime "timestamp (TimeStampType, YYYYMMDDhhmmss)"
* body.groupOfAnalyses.analysis.timestamp ^definition = "Den tidpunkt då analysen utfördes."
* body.groupOfAnalyses.analysis.code 1..1 Gloo4TkCVType "code (CVType)"
* body.groupOfAnalyses.analysis.code ^definition = "Kod (NPU) för den analys som utförts.
code.code: Kod från “Urval analyskoder laboratoriemedicin” (se [R16])
code.codeSystem: 1.2.752.108.1
Regel 3.5
Om kod ej kan anges kan datatypens attribut originalText användas för en fritextrepresentation."
* body.groupOfAnalyses.analysis.code ^comment = "Regel 3.5: Observera att urvalet kan komma att kompletteras över tid vilket medför att nyttjare av tjänstekontraktet behöver vara förberedda på att nya koder kan tillkomma utan att versionen på tjänstekontraktet uppdateras."
* body.groupOfAnalyses.analysis.method 0..1 Gloo4TkCVType "method (CVType)"
* body.groupOfAnalyses.analysis.method ^definition = "Kod (SNOMED-CT-SE) för den typ av tillvägagångssätt för utförandet av analysen som avses.
code.code: Kod från Urval analysmetod laboratoriemedicin (OID 1.2.752.129.5.1.18) (se [R10])
code.codeSystem:  1.2.752.116.2.1.1
Regel 3.5
Om kod ej kan anges kan datatypens attribut originalText användas för en fritextrepresentation."
* body.groupOfAnalyses.analysis.method ^comment = "Regel 3.5: Observera att urvalet kan komma att kompletteras över tid vilket medför att nyttjare av tjänstekontraktet behöver vara förberedda på att nya koder kan tillkomma utan att versionen på tjänstekontraktet uppdateras."
* body.groupOfAnalyses.analysis.status 0..1 Gloo4TkCVType "status (CVType)"
* body.groupOfAnalyses.analysis.status ^definition = "Kod (SNOMED-CT-SE) för analysens status.
code.code: Kod från Urval analysstatus laboratoriemedicin (OID 1.2.752.129.5.1.6) (se [R10])
code.codeSystem:  1.2.752.116.2.1.1
Regel 3.5
Om status utelämnas ska detta tolkas som att analysen är slutförd. Fritextalternativ kan ej anges i datatypens attribut originalText."
* body.groupOfAnalyses.analysis.status ^comment = "Regel 3.5: Observera att urvalet kan komma att kompletteras över tid vilket medför att nyttjare av tjänstekontraktet behöver vara förberedda på att nya koder kan tillkomma utan att versionen på tjänstekontraktet uppdateras."
* body.groupOfAnalyses.analysis.comment 0..1 string "comment (string)"
* body.groupOfAnalyses.analysis.comment ^definition = "Kommentar för enskild analys, exempelvis att svaret inte får användas för biobanksinfo."
* body.groupOfAnalyses.analysis.accredited 0..1 boolean "accredited (boolean)"
* body.groupOfAnalyses.analysis.accredited ^definition = "Om analysen är ackrediterad sätts fältet till true.
Om analysen inte är ackrediterad sätts fältet till false.
Om analysens ackrediteringsstatus är okänd utelämnas elementet."
* body.groupOfAnalyses.analysis.specimen 0..* BackboneElement "specimen (SpecimenType)"
* body.groupOfAnalyses.analysis.specimen ^definition = "Information om ett prov."
* body.groupOfAnalyses.analysis.specimen ^comment = "Regel 3.2: I schematypen analysis är specimen optional, men detta gäller bara relaterade analyser (som ärver specimeninformation från den översta analysen i en hierarki)."
* body.groupOfAnalyses.analysis.specimen.identifier 0..1 Gloo4TkIIType "identifier (IIType)"
* body.groupOfAnalyses.analysis.specimen.identifier ^definition = "Identitetsbeteckning för ett prov."
* body.groupOfAnalyses.analysis.specimen.material 0..1 Gloo4TkCVType "material (CVType)"
* body.groupOfAnalyses.analysis.specimen.material ^definition = "Kod (SNOMED-CT-SE) för typ av provmaterial.
Koden för provmaterial kan även innefatta information om provtagningsmetod.
code: Kod från Urval provtyp laboratoriemedicin (OID 1.2.752.129.5.1.13) (se [R10])
codeSystem: 1.2.752.116.2.1.1
Regel 3.5
Om kodad representation av provmaterialtyp från nationellt urval saknas kan datatypens attribut originalText användas för en fritextrepresentation."
* body.groupOfAnalyses.analysis.specimen.material ^comment = "Regel 3.5: Observera att urvalet kan komma att kompletteras över tid vilket medför att nyttjare av tjänstekontraktet behöver vara förberedda på att nya koder kan tillkomma utan att versionen på tjänstekontraktet uppdateras."
* body.groupOfAnalyses.analysis.specimen.timestamp 1..1 dateTime "timestamp (TimeStampType, YYYYMMDDhhmmss)"
* body.groupOfAnalyses.analysis.specimen.timestamp ^definition = "Angivelse av den tidpunkt då provet är taget."
* body.groupOfAnalyses.analysis.specimen.anatomicalLocation 0..1 Gloo4TkCVType "anatomicalLocation (CVType)"
* body.groupOfAnalyses.analysis.specimen.anatomicalLocation ^definition = "Kod (SNOMED-CT-SE) som anger var provet är taget.
Exempel: höger arm, vänster njure.
code: Kod från Urval anatomisk lokalisation laboratoriemedicin (OID 1.2.752.129.5.1.7) (se [R10])
codeSystem: 1.2.752.116.2.1.1
Regel 3.5
Om kodad representation av lokalisation från nationellt urval saknas används endast CV-attributet originalText för att ange textuellt alternativ."
* body.groupOfAnalyses.analysis.specimen.anatomicalLocation ^comment = "Regel 3.5: Observera att urvalet kan komma att kompletteras över tid vilket medför att nyttjare av tjänstekontraktet behöver vara förberedda på att nya koder kan tillkomma utan att versionen på tjänstekontraktet uppdateras."
* body.groupOfAnalyses.analysis.specimen.comment 0..1 string "comment (string)"
* body.groupOfAnalyses.analysis.specimen.comment ^definition = "Angivelse av kommentar om enskilt prov."
* body.groupOfAnalyses.analysis.specimen.activity 0..* BackboneElement "activity (SpecimenRelatedActivityType)"
* body.groupOfAnalyses.analysis.specimen.activity ^definition = "Håller information om aktiviteter relaterade till hantering av provet.
Inkluderar även t.ex. aktiviteter i samband med transport, frysning, förvaring, bearbetning och delning i sekundärprov."
* body.groupOfAnalyses.analysis.specimen.activity.code 1..1 Gloo4TkCVType "code (CVType)"
* body.groupOfAnalyses.analysis.specimen.activity.code ^definition = "Kod (SNOMED-CT-SE) för provrelaterad aktivitet.
code: Kod från  SNOMED-CT-SE
codeSystem: 1.2.752.116.2.1.1
Det finns inget urval utpekat för detta attribut. Regel 3.4"
* body.groupOfAnalyses.analysis.specimen.activity.code ^comment = "Regel 3.4: Tjänstekonsumenten kan i sin egen dokumentation hänvisa till en interaktionsöverenskommelse för att specificera giltiga kodverk eller urval för detta attribut. Om ingen sådan hänvisning finns krävs att tjänstekonsumenten kan hantera alla producerade koder. Detta görs vanligen genom att presentera displayName i sin helhet."
* body.groupOfAnalyses.analysis.specimen.activity.time 1..1 Gloo4TkTimePeriodType "time (TimePeriodType)"
* body.groupOfAnalyses.analysis.specimen.activity.time ^definition = "Angivelse av tidpunkt eller tidsintervall då den provrelaterade aktiviteten utfördes.
Om tidpunkt anges sätts start- och sluttid till samma tidpunkt."
* body.groupOfAnalyses.analysis.specimen.activity.method 0..1 Gloo4TkCVType "method (CVType)"
* body.groupOfAnalyses.analysis.specimen.activity.method ^definition = "Kod (SNOMED-CT-SE) för metod för provrelaterad aktivitet.
code:  Kod från  SNOMED-CT-SE
codeSystem: 1.2.752.116.2.1.1
Det finns inget urval utpekat för detta attribut. Regel 3.4"
* body.groupOfAnalyses.analysis.specimen.activity.method ^comment = "Regel 3.4: Tjänstekonsumenten kan i sin egen dokumentation hänvisa till en interaktionsöverenskommelse för att specificera giltiga kodverk eller urval för detta attribut. Om ingen sådan hänvisning finns krävs att tjänstekonsumenten kan hantera alla producerade koder. Detta görs vanligen genom att presentera displayName i sin helhet."
* body.groupOfAnalyses.analysis.specimen.container 0..* BackboneElement "container (SpecimenContainerType)"
* body.groupOfAnalyses.analysis.specimen.container ^definition = "Information om den eller de provbehållare som provet förvaras i."
* body.groupOfAnalyses.analysis.specimen.container.identifier 0..* Gloo4TkIIType "identifier (IIType)"
* body.groupOfAnalyses.analysis.specimen.container.identifier ^definition = "Identitetsbeteckning för en provbehållare."
* body.groupOfAnalyses.analysis.specimen.container.type 1..1 Gloo4TkCVType "type (CVType)"
* body.groupOfAnalyses.analysis.specimen.container.type ^definition = "Kod (SNOMED-CT-SE) för typ av provbehållare.
code: Kod från Urval provbehållare laboratoriemedicin (OID 1.2.752.129.5.1.12) (se [R10])
codeSystem: 1.2.752.116.2.1.1
Regel 3.5
Om kod saknas anges typ av provbehållare i orginalText
Om typ av provbehållartyp är okänd anges ”ospecificerad” i attributet originalText"
* body.groupOfAnalyses.analysis.specimen.container.type ^comment = "Regel 3.5: Observera att urvalet kan komma att kompletteras över tid vilket medför att nyttjare av tjänstekontraktet behöver vara förberedda på att nya koder kan tillkomma utan att versionen på tjänstekontraktet uppdateras."
* body.groupOfAnalyses.analysis.device 0..* BackboneElement "device (DeviceType)"
* body.groupOfAnalyses.analysis.device ^definition = "Information om den utrustning som använts för att utföra analysen."
* body.groupOfAnalyses.analysis.device.identifier 1..1 Gloo4TkIIType "identifier (IIType)"
* body.groupOfAnalyses.analysis.device.identifier ^definition = "Identitetsbeteckningen för en analysutrustning."
* body.groupOfAnalyses.analysis.result 0..* BackboneElement "result (LaboratoryAnalysisResultType)"
* body.groupOfAnalyses.analysis.result ^definition = "Klassen LaboratoryAnalysisResultType håller information om resultat av den utförda analysen.
Detta resultat kan exempelvis bestå av ett mätvärde inom laboratoriedisciplinen kemi, ett fynd av en viss bakterieart eller en textuell beskrivning av analysresultatet. Utöver detta kan en kommentar avseende analysresultatet anges separat."
* body.groupOfAnalyses.analysis.result.type 0..1 Gloo4TkCVType "type (CVType)"
* body.groupOfAnalyses.analysis.result.type ^definition = "Kod för typ av laboratorieanalysresultat.
code: Enligt urval från tillämpningsanvisning
codeSystem: 1.2.752.108.1 (om NPU-kod) eller 1.2.752.116.2.1.1 (om Snomed CT)"
* body.groupOfAnalyses.analysis.result.value 1..1 Gloo4TkAnyValueType "value (AnyValueType)"
* body.groupOfAnalyses.analysis.result.value ^definition = "Angivelse av utfall av den utförda analysen angiven med en och endast en av datatyperna (se kapitel 5 för beskrivning av respektive datatyp):
PQType – mätbart värde
PQIntervalType - intervall av mätbart värde
String – textuellt svar
CVType – kodat värde"
* body.groupOfAnalyses.analysis.result.value ^comment = "Regel 3.3: Om enhet till provsvar ej finns anges unit som tom sträng."
* body.groupOfAnalyses.analysis.result.comment 0..1 string "comment (string)"
* body.groupOfAnalyses.analysis.result.comment ^definition = "Angivelse av kommentar som rör laboratorieanalysresultatet."
* body.groupOfAnalyses.analysis.result.interpretation 0..* Gloo4TkCVType "interpretation (CVType)"
* body.groupOfAnalyses.analysis.result.interpretation ^definition = "Kod (SNOMED-CT-SE) för en tolkning av laboratorieanalysresultatet.
code:  Kod från Urval tolkning resultat laboratoriemedicin (OID 1.2.752.129.5.1.14) (se [R10])
codeSystem: 1.2.752.116.2.1.1
En sådan tolkning kan vara att analysresultatet ligger utanför aktuellt referensintervall, vilket även benämns som patologisk markör.
Regel 3.5
Om kod ej kan anges används CV-typens attribut originalText som fritextalternativ."
* body.groupOfAnalyses.analysis.result.interpretation ^comment = "Regel 3.5: Observera att urvalet kan komma att kompletteras över tid vilket medför att nyttjare av tjänstekontraktet behöver vara förberedda på att nya koder kan tillkomma utan att versionen på tjänstekontraktet uppdateras."
* body.groupOfAnalyses.analysis.result.reference 0..1 BackboneElement "reference (ReferenceType)"
* body.groupOfAnalyses.analysis.result.reference ^definition = "Information om vilket referensintervall eller referensvärde som gäller för ett resultat."
* body.groupOfAnalyses.analysis.result.reference.interval 0..1 Gloo4TkPQIntervalType "interval (PQIntervalType)"
* body.groupOfAnalyses.analysis.result.reference.interval ^definition = "Angivelse av referensintervall som numeriskt värde av mätvärden. Ett referensvärde anges genom att antingen ange ett intervall från det lägre värdet till det högre värdet som sätts till referensvärdet, alternativt från referensvärde som start på intervallet utan angivelse av intervallets slut för att ange att normalvärde ligger över referensvärdet."
* body.groupOfAnalyses.analysis.result.reference.interval ^comment = "Regel 3.3: Om enhet till provsvar ej finns anges unit som tom sträng."
* body.groupOfAnalyses.analysis.result.reference.description 0..1 string "description (string)"
* body.groupOfAnalyses.analysis.result.reference.description ^definition = "Textuell beskrivning av referensintervall.
Ett och endast ett av attributen interval och description ska anges."
* body.groupOfAnalyses.analysis.result.reference.population 0..1 string "population (string)"
* body.groupOfAnalyses.analysis.result.reference.population ^definition = "Angivelse av den referenspopulation som ligger till grund för angivet referensintervall."
* body.groupOfAnalyses.analysis.result.reference.comment 0..1 string "comment (string)"
* body.groupOfAnalyses.analysis.result.reference.comment ^definition = "Angivelse av kommentar för det angivna referensintervallet."
* body.groupOfAnalyses.analysis.result.recipientSignature 0..1 BackboneElement "recipientSignature (SignatureType)"
* body.groupOfAnalyses.analysis.result.recipientSignature ^definition = "Information avseende signering av en enskild analys.
Analysen signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när den förs in i patientjournalen."
* body.groupOfAnalyses.analysis.result.recipientSignature.identifier 0..1 Gloo4TkIIType "id (IIType)"
* body.groupOfAnalyses.analysis.result.recipientSignature.identifier ^definition = "Root sätts till OID för HSA (1.2.752.129.2.1.4.1)
Extension sätts till HSA-id för hälso- och sjukvårdspersonal"
* body.groupOfAnalyses.analysis.result.recipientSignature.name 0..1 string "name (string)"
* body.groupOfAnalyses.analysis.result.recipientSignature.name ^definition = "Namn på hälso- och sjukvårdspersonal."
* body.groupOfAnalyses.analysis.result.recipientSignature.timestamp 1..1 dateTime "timestamp (TimeStampType, YYYYMMDDhhmmss)"
* body.groupOfAnalyses.analysis.result.recipientSignature.timestamp ^definition = "Tidpunkt för signering."
* body.groupOfAnalyses.analysis.result.recipientSignature.byRole 0..1 Gloo4TkCVType "byRole (CVType)"
* body.groupOfAnalyses.analysis.result.recipientSignature.byRole ^definition = "Information om hälso- och sjukvårdspersonalens befattning så som den var angiven i HSA-katalogen vid dokumentationstidpunkten.
Anges med HSAs kodverk Befattning (OID: 1.2.752.129.2.2.1.4).
Om kod inte är tillgänglig anges befattning som klartext i datatypens attribut originalText."
* body.groupOfAnalyses.analysis.result.performerSignature 0..1 BackboneElement "performerSignature (SignatureType)"
* body.groupOfAnalyses.analysis.result.performerSignature ^definition = "Information avseende signering av en enskild analys.
Analysen signeras av den hälso- och sjukvårdspersonal som utför analysen."
* body.groupOfAnalyses.analysis.result.performerSignature.identifier 0..1 Gloo4TkIIType "id (IIType)"
* body.groupOfAnalyses.analysis.result.performerSignature.identifier ^definition = "Root sätts till OID för HSA (1.2.752.129.2.1.4.1)
Extension sätts till HSA-id för hälso- och sjukvårdspersonal"
* body.groupOfAnalyses.analysis.result.performerSignature.name 0..1 string "name (string)"
* body.groupOfAnalyses.analysis.result.performerSignature.name ^definition = "Namn på hälso- och sjukvårdspersonal."
* body.groupOfAnalyses.analysis.result.performerSignature.timestamp 1..1 dateTime "timestamp (TimeStampType, YYYYMMDDhhmmss)"
* body.groupOfAnalyses.analysis.result.performerSignature.timestamp ^definition = "Tidpunkt då signering genomfördes."
* body.groupOfAnalyses.analysis.result.performerSignature.byRole 0..1 Gloo4TkCVType "byRole (CVType)"
* body.groupOfAnalyses.analysis.result.performerSignature.byRole ^definition = "Information om hälso- och sjukvårdspersonalens befattning så som den var angiven i HSA-katalogen vid dokumentationstidpunkten.
Anges med HSAs kodverk Befattning (OID: 1.2.752.129.2.2.1.4).
Om kod inte är tillgänglig anges befattning som klartext i datatypens attribut originalText."
* body.groupOfAnalyses.analysis.result.related 0..* contentReference #Gloo4TkLaboratoryOrderOutcome.body.groupOfAnalyses.analysis "related (AnalysisType)"
* body.groupOfAnalyses.analysis.result.related ^definition = "Relaterade analyser, till exempel mikrobiologiska odlingssvar där resistensbestämning görs på fynd."
* body.recipientUnit 1..1 BackboneElement "recipientUnit (OrgUnitType)"
* body.recipientUnit ^definition = "Mottagande enhet."
* body.recipientUnit.identifier 0..1 Gloo4TkIIType "id (IIType)"
* body.recipientUnit.identifier ^definition = "Identitet för mottagande enhet."
* body.recipientUnit.name 1..1 string "name (string)"
* body.recipientUnit.name ^definition = "Namn på mottagande enhet."
* body.recipientSignature 0..1 BackboneElement "recipientSignature (SignatureType)"
* body.recipientSignature ^definition = "Information avseende signering av laboratoriesvaret.
Laboratoriesvaret signeras av hälso- och sjukvårdspersonal på den remissvarsmottagande enheten när det förs in i patientjournalen."
* body.recipientSignature.identifier 0..1 Gloo4TkIIType "id (IIType)"
* body.recipientSignature.identifier ^definition = "Root sätts till OID för HSA (1.2.752.129.2.1.4.1)
Extension sätts till HSA-id för hälso- och sjukvårdspersonal"
* body.recipientSignature.name 0..1 string "name (string)"
* body.recipientSignature.name ^definition = "Namn på hälso- och sjukvårdspersonal"
* body.recipientSignature.timestamp 1..1 dateTime "timestamp (TimeStampType, YYYYMMDDhhmmss)"
* body.recipientSignature.timestamp ^definition = "Tidpunkt för signering."
* body.recipientSignature.byRole 0..1 Gloo4TkCVType "byRole (CVType)"
* body.recipientSignature.byRole ^definition = "Information om hälso- och sjukvårdspersonalens befattning så som den var angiven i HSA-katalogen vid dokumentationstidpunkten.
Anges med HSAs kodverk Befattning (OID: 1.2.752.129.2.2.1.4).
Om kod inte är tillgänglig anges befattning som klartext i datatypens attribut originalText."
* body.contactInformation 0..1 BackboneElement "contactInformation (ContactInformationType)"
* body.contactInformation ^definition = "Information om var eller till vem vården kan vända sig vid frågor om laboratoriesvaret."
* body.contactInformation.text 1..1 string "text (string)"
* body.contactInformation.text ^definition = "Textuell beskrivning av kontaktinformation.
Det kan t.ex. vara telefonnummer och öppettider till en kundtjänst, ett namn på en kontaktperson."
* body obeys gloo4-tk-3-1

Logical: Gloo4TkGetLaboratoryOrderOutcome
Id: Gloo4TkGetLaboratoryOrderOutcome
Title: "GetLaboratoryOrderOutcome 4.2: request"
Description: "Begäran i tjänstekontraktet GetLaboratoryOrderOutcome 4.2 (riv.clinicalprocess.healthcond.actoutcome 4.2.3): sökparametrarna, med beskrivningarna i TKB:ns fältregler."
Parent: Base
Characteristics: #can-be-target
* careUnitHSAId 0..* Gloo4TkIIType "careUnitHSAId (IIType)"
* careUnitHSAId ^definition = "Filtrering på vårdenhet vilket motsvarar accountableCareUnit i svaret.

root sätts till OID (1.2.752.129.2.1.4.1) för HSA
extension sätts till HSA-id på vårdenhet"
* careGiverHSAId 0..* Gloo4TkIIType "careGiverHSAId (IIType)"
* careGiverHSAId ^definition = "Filtrering på vårdgivare vilket motsvarar accountableCareGiver i svaret.

root sätts till OID (1.2.752.129.2.1.4.1) för HSA
extension sätts till HSA-id på vårdgivare"
* patientId 1..1 Gloo4TkIIType "patientId (IIType)"
* patientId ^definition = "Begränsar sökningen till angiven personidentifierare för en patient. Tjänsteproducenten ska i svaret leverera alla uppgifter kopplad till patienten, dvs. även uppgifter som har registrerats på andra, till individen, kopplade personidentifierare.
root sätts till OID för typ av personidentifierare.
För personnummer ska Skatteverkets OID för personnummer (1.2.752.129.2.1.3.1) användas.
För samordningsnummer skall Skatteverkets OID för samordningsnummer (1.2.752.129.2.1.3.3) användas.
För andra typer av personidentifierare sätts root till aktuell OID.
extension sätts till patientens identifierare. Anges med 12 tecken utan avskiljare.
OBS lokal reservidentitet kan ej användas tillsammans med EI och aggregerande tjänster då dessa komponenter idag inte är anpassade för att stödja typ av id, inga uppdateringar till EI ska göras av en tjänsteproducent för lokal reservidentitet.
En tjänstekonsument som vill begära mha. lokal reservidentitet måste därmed använda sig av systemadressering och ha vetskap om vilken OID för den specifika lokala reservidentitet som gäller vid anrop mot en specifik tjänsteproducent."
* patientId ^comment = "Regel 1.1: När patientId.root är satt till OID för personnummer eller samordningsnummer så ska patientId.extension vara 12 tecken."
* datePeriod 0..1 Gloo4TkDatePeriodType "datePeriod (DatePeriodType)"
* datePeriod ^definition = "Begränsar sökningen till det angivna intervallet. Begränsningen innebär att endast poster returneras där provtagningstidpunkten (//*:body/*:groupOfAnalyses /*:analysis/*:specimen /*:timestamp) i svaret ligger inom sökintervallets start- och slutdatumet.
Notera att sökintervallet beskrivs som ett datumintervall. Vid jämförelse med tidpunkter ska hela det dygn som anges i slutdatum betraktas som en del av sökintervallet.
Om svaret omfattar analyser på flera prover tagna vid olika tidpunkter räcker det om någon av dessa ligger inom sökintervallet."
* sourceSystemHSAId 0..1 Gloo4TkIIType "sourceSystemHSAId (IIType)"
* sourceSystemHSAId ^definition = "Begränsar sökningen till anteckningar som är skapade i angivet system.
root sätts till OID för HSA-katalogen (1.2.752.129.2.1.4.1)
extension sätts till källsystemets HSA-id."
* sourceSystemHSAId ^comment = "Regel 1.2: Värdet på detta fält måste överensstämma med värdet på logicalAddress i anropets tekniska kuvertering (ex. SOAP-header).
Det innebär i praktiken att aggregerande tjänster inte används när detta fält anges.
Ska anges vid begäran på reservnummer."
* specimenIdentifier 0..* Gloo4TkIIType "specimenIdentifier (IIType)"
* specimenIdentifier ^definition = "Begränsar sökningen till angivna prov-identiteter."
* referralIdentifier 0..* Gloo4TkIIType "referralIdentifier (IIType)"
* referralIdentifier ^definition = "Begränsar sökningen till angivna remiss-identiteter"

Invariant: gloo4-tk-3-1
Description: "Regel 3.1: Om en groupOfAnalyses innehåller fler än en analysis måste attributet name eller code vara angivet."
Severity: #error
Expression: "groupOfAnalyses.all(analysis.count() > 1 implies (name.exists() or code.exists()))"

Logical: Gloo4TkIIType
Id: Gloo4TkIIType
Title: "IIType"
Description: "Identifierare (II) i tjänstekontraktet."
Parent: Base
* root 1..1 string "root (string)"
* root ^definition = "En identifierare som i sig själv eller tillsammans med värdet för extension är universellt unik. Om extension anges är root en unik identifierare av namnrymden för värdet som anges i extension."
* extensionValue 1..1 string "extension (string)"
* extensionValue ^definition = "En identifierare som tillsammans med värdet för root är universellt unik. Används om värdet på root inte är universellt unikt.
OBS! I schemafilen för GetLaboratoryOrderOutcome finns ett fel som innebär att både extension och root måste anges i datatypen IIType när information skickas med detta tjänstekontrakt. Se AB-2.7 i arkitekturella beslut för mer information [R1]"

Logical: Gloo4TkCVType
Id: Gloo4TkCVType
Title: "CVType"
Description: "Kodat värde (CV) i tjänstekontraktet."
Parent: Base
* code 0..1 string "code (string)"
* code ^definition = "Kod eller uttryck definierad enligt kodverket."
* codeSystem 0..1 string "codeSystem (string)"
* codeSystem ^definition = "Kodverket som definierar koden."
* codeSystemName 0..1 string "codeSystemName (string)"
* codeSystemName ^definition = "Kodverkets namn i klartext."
* codeSystemVersion 0..1 string "codeSystemVersion (string)"
* codeSystemVersion ^definition = "Versionsangivelse som har definierats specifikt för det givna kodverket."
* displayName 0..1 string "displayName (string)"
* displayName ^definition = "Den läsbara representationen (klartext) av koden eller uttrycket som definieras av kodverket."
* originalText 0..1 string "originalText (string)"
* originalText ^definition = "Texten så som sedd och/eller vald av användaren som har matat in den, och som representerar användarens avsedda betydelse."
* obeys gloo4-tk-cv

Invariant: gloo4-tk-cv
Description: "Regel 4.1: code eller originalText ska anges. Om code anges ska codeSystem och displayName anges, och då ska originalText inte anges."
Severity: #error
Expression: "(code.exists() or originalText.exists()) and (code.exists() implies (codeSystem.exists() and displayName.exists() and originalText.empty())) and (originalText.exists() implies (code.empty() and codeSystem.empty() and displayName.empty()))"

Logical: Gloo4TkPQType
Id: Gloo4TkPQType
Title: "PQType"
Description: "Fysisk storhet (PQ) i tjänstekontraktet: mätetal och enhet."
Parent: Base
* value 1..1 string "value (DecimalPrimitiveType, decimal with . or ,)"
* value ^definition = "Mätetal mätt i enheten som anges av ”unit”."
* unit 1..1 string "unit (string)"
* unit ^definition = "Enhet enligt [http://unitsofmeasure.org/ucum.html UCUM]"

Logical: Gloo4TkPQIntervalType
Id: Gloo4TkPQIntervalType
Title: "PQIntervalType"
Description: "Intervall av fysiska storheter (IVL PQ) i tjänstekontraktet."
Parent: Base
* low 0..1 string "low (DecimalPrimitiveType, decimal with . or ,)"
* low ^definition = "Mätetal mätt i enheten som anges av ”unit”. Minst ett av fälten low och high måste anges."
* lowClosed 0..1 boolean "lowClosed (boolean)"
* lowClosed ^definition = "Angivelse av om värdet är en del av intervallet eller ej.
Exempel:
lowClosed = true och low = 5 motsvarar intervallet ≥ 5
lowClosed = false och low = 5 motsvarar intervallet > 5"
* high 0..1 string "high (DecimalPrimitiveType, decimal with . or ,)"
* high ^definition = "Mätetal mätt i enheten som anges av ”unit”. Minst ett av fälten low och high måste anges."
* highClosed 0..1 boolean "highClosed (boolean)"
* highClosed ^definition = "Angivelse av om värdet är en del av intervallet eller ej.
Exempel:
highClosed = true och high = 5 motsvarar intervallet ≤ 5
highClosed = false och high = 5 motsvarar intervallet <5"
* unit 1..1 string "unit (string)"
* unit ^definition = "Enhet enligt [http://unitsofmeasure.org/ucum.html UCUM]"
* obeys gloo4-tk-pqinterval

Invariant: gloo4-tk-pqinterval
Description: "Minst ett av low och high ska anges."
Severity: #error
Expression: "low.exists() or high.exists()"

Logical: Gloo4TkTimePeriodType
Id: Gloo4TkTimePeriodType
Title: "TimePeriodType"
Description: "Tidsperiod med start- och sluttid i tjänstekontraktet."
Parent: Base
* start 0..1 dateTime "start (TimeStampType, YYYYMMDDhhmmss)"
* start ^definition = "Periodens starttid. Minst ett av start och end skall anges."
* end 0..1 dateTime "end (TimeStampType, YYYYMMDDhhmmss)"
* end ^definition = "Periodens sluttid. Minst ett av start och end skall anges."
* obeys gloo4-tk-timeperiod

Invariant: gloo4-tk-timeperiod
Description: "Minst ett av start och end ska anges."
Severity: #error
Expression: "start.exists() or end.exists()"

Logical: Gloo4TkDatePeriodType
Id: Gloo4TkDatePeriodType
Title: "DatePeriodType"
Description: "Datumperiod med start- och slutdatum i tjänstekontraktet."
Parent: Base
* start 0..1 date "start (DateType, YYYYMMDD)"
* start ^definition = "Periodens startdatum. Minst ett av start och end skall anges."
* end 0..1 date "end (DateType, YYYYMMDD)"
* end ^definition = "Periodens startdatum. Minst ett av start och end skall anges."
* obeys gloo4-tk-dateperiod

Invariant: gloo4-tk-dateperiod
Description: "Minst ett av start och end ska anges."
Severity: #error
Expression: "start.exists() or end.exists()"

Logical: Gloo4TkAnyValueType
Id: Gloo4TkAnyValueType
Title: "AnyValueType"
Description: "Värdet av ett analysresultat i tjänstekontraktet: ett och endast ett av cv, pq, intervalPQ och st (regel 002 i constraints.xml)."
Parent: Base
* cv 0..1 Gloo4TkCVType "cv (CVType)"
* cv ^definition = "(No description in the TKB.)"
* pq 0..1 Gloo4TkPQType "pq (PQType)"
* pq ^definition = "(No description in the TKB.)"
* intervalPQ 0..1 Gloo4TkPQIntervalType "intervalPQ (PQIntervalType)"
* intervalPQ ^definition = "(No description in the TKB.)"
* st 0..1 string "st (string)"
* st ^definition = "(No description in the TKB.)"
* obeys gloo4-tk-anyvalue

Invariant: gloo4-tk-anyvalue
Description: "En och endast en av cv, pq, intervalPQ och st ska anges."
Severity: #error
Expression: "(cv.count() + pq.count() + intervalPQ.count() + st.count()) = 1"

Mapping: Gloo4TkLaboratoryOrderOutcome-Gloo4
Id: gloo4-tk-gloo4
Title: "GLOO 4 information model"
Source: Gloo4TkLaboratoryOrderOutcome
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
Description: "The mapping between the XML schema and the information model, from the TKB of GetLaboratoryOrderOutcome 4.2.3."
* -> "Laboratoriesvar"
* header.accessControlHeader.accountableCareGiver -> "Organisatorisk enhet.id"
* header.accessControlHeader.accountableCareUnit -> "Organisatorisk enhet.id"
* header.accessControlHeader.originalPatientId -> "Patient.id, Person.id"
* header.accessControlHeader.patientId -> "Patient.id, Person.id"
* header.record.identifier -> "Laboratoriesvar.id"
* header.record.timestamp -> "Laboratoriesvar.svarstidpunkt"
* header.author.identifier -> "Hälso- och sjukvårdspersonal.id"
* header.author.name -> "Hälso- och sjukvårdspersonal.namn"
* header.author.byRole -> "Hälso- och sjukvårdspersonal.befattning"
* header.author.orgUnit.identifier -> "Organisatorisk enhet.id"
* header.author.orgUnit.name -> "Organisatorisk enhet.namn"
* header.signature.identifier -> "Hälso- och sjukvårdspersonal.id"
* header.signature.name -> "Hälso- och sjukvårdspersonal.namn"
* header.signature.timestamp -> "Signering.tidpunkt"
* header.signature.byRole -> "Hälso- och sjukvårdspersonal.befattning"
* body.identifier -> "Laboratoriesvar.id"
* body.laboratoryIdentifier -> "Laboratoriesvar.laboratorie-id"
* body.type -> "Laboratoriesvar.typ"
* body.text -> "Laboratoriesvar.text"
* body.referral.identifier -> "Remiss.remiss-id"
* body.referral.timestamp -> "Remiss.remisstidpunkt"
* body.referral.version -> "Remiss.versionsnummer"
* body.referral.question -> "Remiss.frågeställning"
* body.referral.requestedCareService -> "Remiss.efterfrågad tjänst"
* body.referral.requester.identifier -> "Hälso- och sjukvårdspersonal.id"
* body.referral.requester.name -> "Hälso- och sjukvårdspersonal.namn"
* body.referral.requester.byRole -> "Hälso- och sjukvårdspersonal.befattning"
* body.referral.requester.orgUnit.identifier -> "Organisatorisk enhet.id"
* body.referral.requester.orgUnit.name -> "Organisatorisk enhet.namn"
* body.referral.referralInformation.referralComment -> "Remiss.kommentar från beställare"
* body.referral.referralInformation.referralMedicalInformation -> "Remiss.medicinsk information"
* body.groupOfAnalyses.name -> "Analysgrupp.namn"
* body.groupOfAnalyses.comment -> "Analysgrupp.gruppkommentar"
* body.groupOfAnalyses.code -> "Analysgrupp.listkod"
* body.groupOfAnalyses.analysis.identifier -> "Laboratorieanalys.id"
* body.groupOfAnalyses.analysis.timestamp -> "Laboratorieanalys.tid"
* body.groupOfAnalyses.analysis.code -> "Laboratorieanalys.kod"
* body.groupOfAnalyses.analysis.method -> "Laboratorieanalys.metod"
* body.groupOfAnalyses.analysis.status -> "Laboratorieanalys.status"
* body.groupOfAnalyses.analysis.comment -> "Laboratorieanalys.kommentar"
* body.groupOfAnalyses.analysis.accredited -> "Laboratorieanalys.ackrediterad metod"
* body.groupOfAnalyses.analysis.specimen.identifier -> "Prov.id"
* body.groupOfAnalyses.analysis.specimen.material -> "Prov.material"
* body.groupOfAnalyses.analysis.specimen.timestamp -> "Prov.provtagningstidpunkt"
* body.groupOfAnalyses.analysis.specimen.anatomicalLocation -> "Prov.anatomisk lokalisation"
* body.groupOfAnalyses.analysis.specimen.comment -> "Prov.kommentar"
* body.groupOfAnalyses.analysis.specimen.activity.code -> "Provrelaterad aktivitet.kod"
* body.groupOfAnalyses.analysis.specimen.activity.time -> "Provrelaterad aktivitet.tid"
* body.groupOfAnalyses.analysis.specimen.activity.method -> "Provrelaterad aktivitet.metod"
* body.groupOfAnalyses.analysis.specimen.container.identifier -> "Provbehållare.id"
* body.groupOfAnalyses.analysis.specimen.container.type -> "Provbehållare.typ"
* body.groupOfAnalyses.analysis.device.identifier -> "Analysutrustning.id"
* body.groupOfAnalyses.analysis.result.type -> "Laboratorieanalysresultat.typ"
* body.groupOfAnalyses.analysis.result.value -> "Laboratorieanalysresultat.värde"
* body.groupOfAnalyses.analysis.result.comment -> "Laboratorieanalysresultat.kommentar"
* body.groupOfAnalyses.analysis.result.interpretation -> "Laboratorieanalysresultat.tolkning"
* body.groupOfAnalyses.analysis.result.reference.interval -> "Referens.intervall"
* body.groupOfAnalyses.analysis.result.reference.description -> "Referens.text"
* body.groupOfAnalyses.analysis.result.reference.population -> "Referens.population"
* body.groupOfAnalyses.analysis.result.reference.comment -> "Referens.kommentar"
* body.groupOfAnalyses.analysis.result.recipientSignature.identifier -> "Hälso- och sjukvårdspersonal.id"
* body.groupOfAnalyses.analysis.result.recipientSignature.name -> "Hälso- och sjukvårdspersonal.namn"
* body.groupOfAnalyses.analysis.result.recipientSignature.timestamp -> "Signering.tidpunkt"
* body.groupOfAnalyses.analysis.result.recipientSignature.byRole -> "Hälso- och sjukvårdspersonal.befattning"
* body.groupOfAnalyses.analysis.result.performerSignature.identifier -> "Hälso- och sjukvårdspersonal.id"
* body.groupOfAnalyses.analysis.result.performerSignature.name -> "Hälso- och sjukvårdspersonal.namn"
* body.groupOfAnalyses.analysis.result.performerSignature.timestamp -> "Signering.tidpunkt"
* body.groupOfAnalyses.analysis.result.performerSignature.byRole -> "Hälso- och sjukvårdspersonal.befattning"
* body.recipientUnit.identifier -> "Organisatorisk enhet.id"
* body.recipientUnit.name -> "Organisatorisk enhet.namn"
* body.recipientSignature.identifier -> "Hälso- och sjukvårdspersonal.id"
* body.recipientSignature.name -> "Hälso- och sjukvårdspersonal.namn"
* body.recipientSignature.timestamp -> "Signering.tidpunkt"
* body.recipientSignature.byRole -> "Hälso- och sjukvårdspersonal.befattning"
* body.contactInformation.text -> "Kontaktinformation.text"

Mapping: Gloo4TkLaboratoryOrderOutcome-SELab
Id: gloo4-tk-selab
Title: "Profiles of this guide (draft)"
Source: Gloo4TkLaboratoryOrderOutcome
Target: "mapping.html"
Description: "Draft: the proposed FHIR elements, from the page Mapping from GLOO. The questions it raises are tracked as GitHub issues (label mappning)."
* -> "Bundle (SELabBundle)"
* header.accessControlHeader.accountableCareGiver -> "DiagnosticReport.performer, Organization.identifier"
* header.accessControlHeader.accountableCareUnit -> "DiagnosticReport.performer, Organization.identifier"
* header.accessControlHeader.originalPatientId -> "Patient.identifier"
* header.accessControlHeader.patientId -> "DiagnosticReport.subject, Composition.subject, Patient.identifier"
* header.record.identifier -> "Bundle.identifier, Composition.identifier, DiagnosticReport.identifier"
* header.record.timestamp -> "DiagnosticReport.issued, Composition.date"
* header.author.identifier -> "Practitioner.identifier"
* header.author.name -> "Practitioner.name"
* header.author.byRole -> "PractitionerRole.code"
* header.author.orgUnit -> "PractitionerRole.organization"
* header.author.orgUnit.identifier -> "Organization.identifier"
* header.author.orgUnit.name -> "Organization.name"
* header.signature -> "Composition.attester"
* header.signature.identifier -> "Composition.attester.party, Practitioner.identifier"
* header.signature.name -> "Composition.attester.party, Practitioner.name"
* header.signature.timestamp -> "Composition.attester.time"
* header.signature.byRole -> "Composition.attester.party, PractitionerRole.code"
* body.identifier -> "Bundle.identifier, Composition.identifier, DiagnosticReport.identifier"
* body.laboratoryIdentifier -> "DiagnosticReport.identifier"
* body.type -> "DiagnosticReport.status, Composition.status"
* body.text -> "DiagnosticReport.conclusion"
* body.referral -> "DiagnosticReport.basedOn"
* body.referral.identifier -> "ServiceRequest.identifier"
* body.referral.timestamp -> "ServiceRequest.authoredOn"
* body.referral.question -> "ServiceRequest.reasonCode.text"
* body.referral.requestedCareService -> "ServiceRequest.code"
* body.referral.requester -> "ServiceRequest.requester"
* body.referral.requester.identifier -> "Practitioner.identifier"
* body.referral.requester.name -> "Practitioner.name"
* body.referral.requester.byRole -> "PractitionerRole.code"
* body.referral.requester.orgUnit -> "PractitionerRole.organization"
* body.referral.requester.orgUnit.identifier -> "Organization.identifier"
* body.referral.requester.orgUnit.name -> "Organization.name"
* body.referral.referralInformation.referralComment -> "ServiceRequest.note"
* body.referral.referralInformation.referralMedicalInformation -> "ServiceRequest.supportingInfo"
* body.groupOfAnalyses -> "Composition.section, hasMember"
* body.groupOfAnalyses.name -> "Composition.section.title"
* body.groupOfAnalyses.comment -> "Composition.section.text"
* body.groupOfAnalyses.code -> "Composition.section.code"
* body.groupOfAnalyses.analysis -> "Composition.section.entry"
* body.groupOfAnalyses.analysis.identifier -> "Observation.identifier"
* body.groupOfAnalyses.analysis.timestamp -> "Observation.effective[x], Observation.issued"
* body.groupOfAnalyses.analysis.code -> "Observation.code"
* body.groupOfAnalyses.analysis.method -> "Observation.method"
* body.groupOfAnalyses.analysis.status -> "Observation.status"
* body.groupOfAnalyses.analysis.comment -> "Observation.note"
* body.groupOfAnalyses.analysis.accredited -> "Observation.extension:accredited"
* body.groupOfAnalyses.analysis.specimen -> "Observation.specimen"
* body.groupOfAnalyses.analysis.specimen.identifier -> "Specimen.identifier"
* body.groupOfAnalyses.analysis.specimen.material -> "Specimen.type"
* body.groupOfAnalyses.analysis.specimen.timestamp -> "Specimen.collection.collected[x]"
* body.groupOfAnalyses.analysis.specimen.anatomicalLocation -> "Specimen.collection.bodySite"
* body.groupOfAnalyses.analysis.specimen.comment -> "Specimen.note"
* body.groupOfAnalyses.analysis.specimen.activity -> "Specimen.collection.method, Specimen.processing"
* body.groupOfAnalyses.analysis.specimen.container -> "Specimen.container"
* body.groupOfAnalyses.analysis.specimen.container.identifier -> "Specimen.container.identifier"
* body.groupOfAnalyses.analysis.specimen.container.type -> "Specimen.container.type"
* body.groupOfAnalyses.analysis.device -> "Observation.device"
* body.groupOfAnalyses.analysis.device.identifier -> "Device.identifier"
* body.groupOfAnalyses.analysis.result -> "Observation"
* body.groupOfAnalyses.analysis.result.value -> "Observation.value[x]"
* body.groupOfAnalyses.analysis.result.comment -> "Observation.note"
* body.groupOfAnalyses.analysis.result.interpretation -> "Observation.interpretation"
* body.groupOfAnalyses.analysis.result.reference -> "Observation.referenceRange"
* body.groupOfAnalyses.analysis.result.reference.interval -> "Observation.referenceRange.low, .high"
* body.groupOfAnalyses.analysis.result.reference.description -> "Observation.referenceRange.text"
* body.groupOfAnalyses.analysis.result.reference.population -> "Observation.referenceRange.appliesTo"
* body.groupOfAnalyses.analysis.result.reference.comment -> "Observation.referenceRange.text"
* body.groupOfAnalyses.analysis.result.recipientSignature.identifier -> "Practitioner.identifier"
* body.groupOfAnalyses.analysis.result.recipientSignature.name -> "Practitioner.name"
* body.groupOfAnalyses.analysis.result.recipientSignature.byRole -> "PractitionerRole.code"
* body.groupOfAnalyses.analysis.result.performerSignature.identifier -> "Practitioner.identifier"
* body.groupOfAnalyses.analysis.result.performerSignature.name -> "Practitioner.name"
* body.groupOfAnalyses.analysis.result.performerSignature.byRole -> "PractitionerRole.code"
* body.recipientUnit -> "Composition.extension:informationRecipient"
* body.recipientUnit.identifier -> "Organization.identifier"
* body.recipientUnit.name -> "Organization.name"
* body.recipientSignature.identifier -> "Practitioner.identifier"
* body.recipientSignature.name -> "Practitioner.name"
* body.recipientSignature.byRole -> "PractitionerRole.code"
