// ─────────────────────────────────────────────────────────────────────────────────────────────
// Profiles for the laboratory report as a FHIR document.
//
// Each profile is derived from (Parent:) the corresponding profile in HL7 Europe Laboratory
// Report 2.1.0, so that an instance that conforms to the Swedish profile also conforms to the
// European one. The Swedish constraints are added as the requirements from the GLOO 4
// information model are worked through (see the page Requirements and the GitHub issues).
//
// The Mapping blocks give a draft for discussion of where the classes and attributes of the
// GLOO 4 information model can go. The questions it raises are tracked as GitHub issues, one for
// clinical choices and one for FHIR technical questions per part of the report (label mappning).
// An element is constrained only when the working group agrees. The page Mapping from GLOO
// shows the same mapping: if you change one, change the other.
// ─────────────────────────────────────────────────────────────────────────────────────────────

Profile: SELabBundle
Parent: BundleLabReportEu
Id: SELabBundle
Title: "SE Lab Bundle"
Description: "The Swedish laboratory report as a FHIR document (Bundle of type document). Derived from the HL7 Europe Laboratory Report profile Bundle: Laboratory Report."
* ^status = #draft

Profile: SELabComposition
Parent: CompositionLabReportEu
Id: SELabComposition
Title: "SE Lab Composition"
Description: "The Composition of the Swedish laboratory report: the document header and the sections that group the results (analysgrupper). Derived from the HL7 Europe Laboratory Report profile Composition: Laboratory Report."
* ^status = #draft

Profile: SELabDiagnosticReport
Parent: DiagnosticReportLabEu
Id: SELabDiagnosticReport
Title: "SE Lab DiagnosticReport"
Description: "The Swedish laboratory report (Laboratoriesvar in the GLOO 4 information model). Derived from the HL7 Europe Laboratory Report profile DiagnosticReport: Laboratory Report."
* ^status = #draft

Mapping: GLOO4-SELabBundle
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabBundle
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
* -> "Laboratoriesvar"
* identifier -> "Laboratoriesvar.id"

Mapping: GLOO4-SELabComposition
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabComposition
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
* -> "Laboratoriesvar"
* identifier -> "Laboratoriesvar.id"
* status -> "Laboratoriesvar.typ (preliminärsvar, delsvar, slutsvar), via the EU ConceptMap from DiagnosticReport.status"
* category -> "Laboratoriedisciplin (concept model)"
* subject -> "Laboratoriesvar.avser (Patient)"
* date -> "Laboratoriesvar.svarstidpunkt"
* extension[informationRecipient] -> "Laboratoriesvar.har svarsmottagande (Organisatorisk enhet)"
* attester -> "Laboratoriesvar.har ansvarigs (Signering)"
* attester.time -> "Signering.tidpunkt"
* attester.party -> "Signering.utförs av (Hälso- och sjukvårdspersonal)"
* section -> "Analysgrupp (title: Analysgrupp.namn, code: Analysgrupp.listkod, text: Analysgrupp.gruppkommentar)"

Mapping: GLOO4-SELabDiagnosticReport
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabDiagnosticReport
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
* -> "Laboratoriesvar"
* identifier -> "Laboratoriesvar.id (universally unique), Laboratoriesvar.laboratorie-id (LID)"
* basedOn -> "Laboratoriesvar.besvarar (Remiss)"
* status -> "Laboratoriesvar.typ (preliminärsvar, delsvar, slutsvar)"
* category -> "Laboratoriedisciplin (concept model)"
* subject -> "Laboratoriesvar.avser (Patient)"
* issued -> "Laboratoriesvar.svarstidpunkt"
* performer -> "Laboratoriesvar.är ansvarig för innehållet i (Organisatorisk enhet), Laboratoriesvar.har medicinskt ansvarig (Hälso- och sjukvårdspersonal)"
* resultsInterpreter -> "Laboratoriesvar.har medicinskt ansvarig (alternative to performer)"
* specimen -> "Prov"
* result -> "Laboratorieanalys"
* conclusion -> "Laboratoriesvar.text"
