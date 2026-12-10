This page shows a draft of how the classes and attributes of the [GLOO 4 information model](information-model.html) can be represented in the profiles of this guide. The same draft is shown under *Mappings* on each profile page (mapping id `gloo4`). If you change one, change the other.

> **Draft for discussion.** The mapping is a starting point for the working group, not a decision. Its purpose is to bring out the questions that the group needs to agree on. The questions are tracked as issues on GitHub, one issue with clinical choices and one with FHIR technical questions for each part of the laboratory report. They are linked from each section below, and collected in [issue #14](https://github.com/HL7Sweden/laboratory/issues/14).

### How the mapping is used

- The aim is consensus in the working group and good quality in what goes into the guide, not that all information in GLOO 4 or in the service contract gets a place in FHIR. Information that the group does not agree on is left out of version 1.
- An element is constrained in the profiles only when the group agrees on the mapping. Until then, the mapping below is only a proposal.
- Inera's mapping from the service contract to FHIR (EHDS-TK) can be used as input, but it has another aim: that no information is lost in the conversion.

Classes and attributes are given with their Swedish names, as in the information model. The translations are in [Terminology and translations](translations.html).

### Overview

| Part of the report | GLOO 4 classes | Profiles | Issues |
|---|---|---|---|
| [Document metadata](#document-metadata) | Laboratoriesvar, Signering, Kontaktinformation | [SE Lab Bundle](StructureDefinition-SELabBundle.html), [SE Lab Composition](StructureDefinition-SELabComposition.html), [SE Lab DiagnosticReport](StructureDefinition-SELabDiagnosticReport.html) | [clinical](https://github.com/HL7Sweden/laboratory/issues/31), [FHIR](https://github.com/HL7Sweden/laboratory/issues/32) |
| [Order](#order) | Remiss | [SE Lab ServiceRequest](StructureDefinition-SELabServiceRequest.html) | [clinical](https://github.com/HL7Sweden/laboratory/issues/33), [FHIR](https://github.com/HL7Sweden/laboratory/issues/34) |
| [Order and report](#order-and-report) | Laboratoriesvar, Remiss | [SE Lab DiagnosticReport](StructureDefinition-SELabDiagnosticReport.html), [SE Lab ServiceRequest](StructureDefinition-SELabServiceRequest.html) | [clinical](https://github.com/HL7Sweden/laboratory/issues/35), [FHIR](https://github.com/HL7Sweden/laboratory/issues/36) |
| [Analysis](#analysis) | Analysgrupp, Laboratorieanalys, Analysutrustning | [SE Lab Composition](StructureDefinition-SELabComposition.html), [SE Lab Observation](StructureDefinition-SELabObservation.html) | [clinical](https://github.com/HL7Sweden/laboratory/issues/37), [FHIR](https://github.com/HL7Sweden/laboratory/issues/38) |
| [Result](#result) | Laboratorieanalysresultat, Referens | [SE Lab Observation](StructureDefinition-SELabObservation.html) | [clinical](https://github.com/HL7Sweden/laboratory/issues/39), [FHIR](https://github.com/HL7Sweden/laboratory/issues/40) |
| [Specimen](#specimen) | Prov, Provbehållare, Provrelaterad aktivitet | [SE Lab Specimen](StructureDefinition-SELabSpecimen.html) | [clinical](https://github.com/HL7Sweden/laboratory/issues/41), [FHIR](https://github.com/HL7Sweden/laboratory/issues/42) |
| [Patient, personnel and organization](#patient-personnel-and-organization) | Patient, Person, Hälso- och sjukvårdspersonal, Organisatorisk enhet | [SE Lab Patient](StructureDefinition-SELabPatient.html), [SE Lab Practitioner](StructureDefinition-SELabPractitioner.html), [SE Lab PractitionerRole](StructureDefinition-SELabPractitionerRole.html), [SE Lab Organization](StructureDefinition-SELabOrganization.html) | [clinical](https://github.com/HL7Sweden/laboratory/issues/43), [FHIR](https://github.com/HL7Sweden/laboratory/issues/44) |

A dash (–) means that the draft has no proposal.

### Document metadata

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/31), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/32).

| GLOO 4 | Proposed FHIR element | Requirements |
|---|---|---|
| Laboratoriesvar.id | `Bundle.identifier`, `Composition.identifier`, `DiagnosticReport.identifier` | REQ023, REQ062 |
| Laboratoriesvar.laboratorie-id | `DiagnosticReport.identifier` | REQ061 |
| Laboratoriesvar.svarstidpunkt | `DiagnosticReport.issued`, `Composition.date` | REQ060 |
| Laboratoriesvar.text | `DiagnosticReport.conclusion` | REQ058 |
| Laboratoriesvar.är ansvarig för innehållet i | `DiagnosticReport.performer` (Organization) | REQ047, REQ052 |
| Laboratoriesvar.har medicinskt ansvarig | `DiagnosticReport.performer` or `.resultsInterpreter` (PractitionerRole) | |
| Laboratoriesvar.har ansvarigs (Signering) | `Composition.attester` | REQ035 |
| Laboratoriesvar.har mottgares (Signering) | – | REQ035 |
| Signering.tidpunkt, Signering.utförs av | `Composition.attester.time`, `.party` | REQ035 |
| Laboratoriesvar.har svarsmottagande | `Composition.extension:informationRecipient` | |
| Laboratoriesvar.innehåller (Kontaktinformation) | – | |
| Laboratoriesvar.avser | `DiagnosticReport.subject`, `Composition.subject` | REQ102 |
| Laboratoriedisciplin (concept model) | `DiagnosticReport.category`, `Composition.category` | REQ034, REQ048 |

### Order

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/33), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/34).

| GLOO 4 | Proposed FHIR element | Requirements |
|---|---|---|
| Remiss.remiss-id | `ServiceRequest.identifier` | REQ089 |
| Remiss.remisstidpunkt | `ServiceRequest.authoredOn` | REQ090 |
| Remiss.versionsnummer | – | REQ091 |
| Remiss.frågeställning | `ServiceRequest.reasonCode.text` | REQ092 |
| Remiss.efterfrågad tjänst | `ServiceRequest.code` | REQ042, REQ093 |
| Remiss.kommentar från beställare | `ServiceRequest.note` | |
| Remiss.medicinsk information | `ServiceRequest.supportingInfo` | |
| Remiss.har remittent | `ServiceRequest.requester` | |

### Order and report

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/35), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/36).

| GLOO 4 | Proposed FHIR element | Requirements |
|---|---|---|
| Laboratoriesvar.besvarar, Remiss.besvarar | `DiagnosticReport.basedOn` | REQ088 |
| Laboratoriesvar.typ (preliminärsvar, delsvar, slutsvar) | `DiagnosticReport.status`, `Composition.status` | REQ027, REQ055–REQ057 |
| (not in the model) report without analyses | – | REQ059 |

### Analysis

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/37), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/38).

| GLOO 4 | Proposed FHIR element | Requirements |
|---|---|---|
| Laboratoriesvar.består av (Analysgrupp) | `Composition.section`, or an Observation with `hasMember` | REQ026, REQ050, REQ063 |
| Analysgrupp.namn | `Composition.section.title` | |
| Analysgrupp.listkod | `Composition.section.code` | REQ033, REQ065 |
| Analysgrupp.gruppkommentar | `Composition.section.text` | REQ064 |
| Analysgrupp.består av | `Composition.section.entry` | |
| Laboratorieanalys.id | `Observation.identifier` | |
| Laboratorieanalys.status | `Observation.status` | REQ069 |
| Laboratorieanalys.kod | `Observation.code` | REQ067 |
| Laboratorieanalys.tid | `Observation.effective[x]` or `Observation.issued` | REQ066 |
| Laboratorieanalys.metod | `Observation.method` | REQ068 |
| Laboratorieanalys.kommentar | `Observation.note` | REQ070 |
| Laboratorieanalys.ackrediterad metod | `Observation.extension:accredited` | REQ053, REQ071 |
| Laboratorieanalys.har använt (Analysutrustning) | `Observation.device` | REQ072, REQ073 |
| Laboratorieanalys.har utförande | `Observation.performer` | REQ046, REQ083 |
| Laboratorieanalys.avser (Prov) | `Observation.specimen` | REQ094 |
| Laboratorieanalys.föranleder fördjupad | `Observation.extension:triggeredBy` or `Observation.hasMember` | |

### Result

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/39), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/40).

| GLOO 4 | Proposed FHIR element | Requirements |
|---|---|---|
| Laboratorieanalysresultat.värde | `Observation.value[x]` | REQ074, REQ075 |
| Laboratorieanalysresultat.typ | – | |
| Laboratorieanalysresultat.kommentar | `Observation.note` | REQ076 |
| Laboratorieanalysresultat.tolkning | `Observation.interpretation` | REQ077, REQ078 |
| Laboratorieanalysresultat.negation | – | |
| Laboratorieanalysresultat.har utförares, har mottagares (Signering) | – | |
| Laboratorieanalysresultat.jämförs med (Referens) | `Observation.referenceRange` | REQ079 |
| Referens.intervall | `Observation.referenceRange.low`, `.high` | |
| Referens.text, Referens.kommentar | `Observation.referenceRange.text` | REQ081, REQ082 |
| Referens.population | `Observation.referenceRange.appliesTo` | REQ080 |

### Specimen

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/41), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/42).

| GLOO 4 | Proposed FHIR element | Requirements |
|---|---|---|
| Prov.id | `Specimen.identifier` | |
| Prov.material | `Specimen.type` | REQ036, REQ096 |
| Prov.provtagningstidpunkt | `Specimen.collection.collected[x]` | REQ051, REQ095 |
| Prov.anatomisk lokalisation | `Specimen.collection.bodySite` | REQ037, REQ097 |
| Prov.kommentar | `Specimen.note` | REQ098 |
| Prov.förvaras i (Provbehållare) | `Specimen.container` | REQ100 |
| Provbehållare.id | `Specimen.container.identifier` | |
| Provbehållare.typ | `Specimen.container.type` | REQ101 |
| Provrelaterad aktivitet | `Specimen.collection.method`, `Specimen.processing` | |
| (not in the model) arrival at the laboratory | `Specimen.receivedTime` | REQ099 |

### Patient, personnel and organization

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/43), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/44).

| GLOO 4 | Proposed FHIR element | Requirements |
|---|---|---|
| Patient.id | `Patient.identifier` | REQ103 |
| Person.namn | `Patient.name` | |
| Person.födelsetidpunkt | `Patient.birthDate` | REQ104 |
| Person.kön | `Patient.gender` | |
| Hälso- och sjukvårdspersonal.id | `Practitioner.identifier` | REQ105 |
| Hälso- och sjukvårdspersonal.namn | `Practitioner.name` | REQ030 |
| Hälso- och sjukvårdspersonal.befattning | `PractitionerRole.code` | REQ109 |
| Hälso- och sjukvårdspersonal.har uppdrag för | `PractitionerRole.organization` | |
| Organisatorisk enhet.id | `Organization.identifier` | REQ084 |
| Organisatorisk enhet.namn | `Organization.name` | REQ085 |
| Organisatorisk enhet.typ av verksamhet | `Organization.type` | REQ086, REQ087 |
