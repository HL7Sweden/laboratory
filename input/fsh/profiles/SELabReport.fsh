// ─────────────────────────────────────────────────────────────────────────────────────────────
// Profiles for the laboratory report as a FHIR document.
//
// Each profile is derived from (Parent:) the corresponding profile in HL7 Europe Laboratory
// Report 2.1.0, so that an instance that conforms to the Swedish profile also conforms to the
// European one. The Swedish constraints are added as the requirements from the GLOO 4
// information model are worked through (see the page Requirements and the GitHub issues).
//
// The Mapping blocks give a first, unverified draft of where the classes and attributes of the
// GLOO 4 information model go. The page Mapping from GLOO shows the same mapping: if you change
// one, change the other.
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

Mapping: GLOO4-SELabComposition
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabComposition
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Informationsmodell"
* -> "Laboratoriesvar"
* identifier -> "Laboratoriesvar.id"
* status -> "Laboratoriesvar.typ (preliminärsvar, delsvar, slutsvar), via the EU ConceptMap from DiagnosticReport.status"
* subject -> "Laboratoriesvar.avser (Patient)"
* date -> "Laboratoriesvar.svarstidpunkt"
* attester -> "Laboratoriesvar.har ansvarigs (Signering)"
* attester.time -> "Signering.tidpunkt"
* attester.party -> "Signering.utförs av (Hälso- och sjukvårdspersonal)"
* section -> "Analysgrupp (title: Analysgrupp.namn, code: Analysgrupp.listkod, text: Analysgrupp.gruppkommentar)"

Mapping: GLOO4-SELabDiagnosticReport
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabDiagnosticReport
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Informationsmodell"
* -> "Laboratoriesvar"
* identifier -> "Laboratoriesvar.id (universally unique), Laboratoriesvar.laboratorie-id (LID)"
* basedOn -> "Laboratoriesvar.besvarar (Remiss)"
* status -> "Laboratoriesvar.typ (preliminärsvar, delsvar, slutsvar): to be decided, see the issue on report types"
* category -> "Laboratoriedisciplin (to be verified)"
* subject -> "Laboratoriesvar.avser (Patient)"
* issued -> "Laboratoriesvar.svarstidpunkt"
* performer -> "Laboratoriesvar.är ansvarig för innehållet i (Organisatorisk enhet), Laboratoriesvar.har medicinskt ansvarig (Hälso- och sjukvårdspersonal)"
* resultsInterpreter -> "Laboratoriesvar.har ansvarigs (Signering): to be decided"
* specimen -> "Prov"
* result -> "Laboratorieanalys"
* conclusion -> "Laboratoriesvar.text"
