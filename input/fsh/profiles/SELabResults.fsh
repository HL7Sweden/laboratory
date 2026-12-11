// ─────────────────────────────────────────────────────────────────────────────────────────────
// Profiles for the results (analyses), the specimen and the order that the report answers.
// Derived from HL7 Europe Laboratory Report 2.1.0. See SELabReport.fsh for the conventions.
// ─────────────────────────────────────────────────────────────────────────────────────────────

Profile: SELabObservation
Parent: ObservationResultsLaboratoryEu
Id: SELabObservation
Title: "SE Lab Observation"
Description: "A laboratory analysis and its result (Laboratorieanalys and Laboratorieanalysresultat in the GLOO 4 information model). Derived from the HL7 Europe Laboratory Report profile Observation Results: laboratory."
* ^status = #draft

Profile: SELabSpecimen
Parent: SpecimenEu
Id: SELabSpecimen
Title: "SE Lab Specimen"
Description: "The specimen that an analysis was performed on (Prov in the GLOO 4 information model). Derived from the HL7 Europe Laboratory Report profile Specimen: Laboratory."
* ^status = #draft

Profile: SELabServiceRequest
Parent: ServiceRequestLabEu
Id: SELabServiceRequest
Title: "SE Lab ServiceRequest"
Description: "The order (Remiss in the GLOO 4 information model) that the laboratory report answers. Derived from the HL7 Europe Laboratory Report profile ServiceRequest: Laboratory Order."
* ^status = #draft

Mapping: GLOO4-SELabObservation
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabObservation
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
* -> "Laboratorieanalys, Laboratorieanalysresultat"
* identifier -> "Laboratorieanalys.id"
* status -> "Laboratorieanalys.status"
* code -> "Laboratorieanalys.kod (NPU)"
* effective[x] -> "Laboratorieanalys.tid (proposal: effective[x] or issued)"
* performer -> "Laboratorieanalys.har utförande (Organisatorisk enhet)"
* value[x] -> "Laboratorieanalysresultat.värde"
* interpretation -> "Laboratorieanalysresultat.tolkning"
* note -> "Laboratorieanalys.kommentar, Laboratorieanalysresultat.kommentar"
* method -> "Laboratorieanalys.metod"
* extension[accredited] -> "Laboratorieanalys.ackrediterad metod"
* specimen -> "Laboratorieanalys.avser (Prov)"
* device -> "Laboratorieanalys.har använt (Analysutrustning)"
* referenceRange -> "Laboratorieanalysresultat.jämförs med (Referens)"
* referenceRange.low -> "Referens.intervall"
* referenceRange.high -> "Referens.intervall"
* referenceRange.appliesTo -> "Referens.population"
* referenceRange.text -> "Referens.text, Referens.kommentar"
* extension[triggeredBy] -> "Laboratorieanalysresultat.föranleder fördjupad (proposal)"
* hasMember -> "Analysgrupp.består av (if the group is an Observation), or Laboratorieanalysresultat.föranleder fördjupad"

Mapping: GLOO4-SELabSpecimen
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabSpecimen
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
* -> "Prov"
* identifier -> "Prov.id"
* type -> "Prov.material"
* receivedTime -> "Arrival at the laboratory (REQ099): not in the information model"
* collection.collected[x] -> "Prov.provtagningstidpunkt"
* collection.method -> "Provrelaterad aktivitet (proposal)"
* collection.bodySite -> "Prov.anatomisk lokalisation"
* processing -> "Provrelaterad aktivitet (proposal)"
* container -> "Prov.förvaras i (Provbehållare)"
* container.identifier -> "Provbehållare.id"
* container.type -> "Provbehållare.typ"
* note -> "Prov.kommentar"

Mapping: GLOO4-SELabServiceRequest
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabServiceRequest
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
* -> "Remiss"
* identifier -> "Remiss.remiss-id"
* code -> "Remiss.efterfrågad tjänst"
* authoredOn -> "Remiss.remisstidpunkt"
* requester -> "Remiss.har remittent (Hälso- och sjukvårdspersonal)"
* reasonCode -> "Remiss.frågeställning (as text)"
* supportingInfo -> "Remiss.medicinsk information"
* note -> "Remiss.kommentar från beställare"
