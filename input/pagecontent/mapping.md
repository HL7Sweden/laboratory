This page shows how the classes and attributes of the [GLOO 4 information model](information-model.html) are represented in the profiles of this guide. The same mapping is shown under *Mappings* on each profile page (mapping id `gloo4`). If you change one, change the other.

> **Draft.** This mapping is a first proposal, made when the guide was set up. It has not been reviewed by the working group, and the entries marked *to be decided* are open. Inera has a mapping from the service contract to FHIR (EHDS-TK); this mapping is to be aligned with Inera's work rather than duplicate it. See the [issues on GitHub](https://github.com/HL7Sweden/laboratory/issues).

Classes and attributes are given with their Swedish names, as in the information model. The translations are in [Terminology and translations](translations.html).

### Overview

| GLOO 4 class | Profile |
|---|---|
| Laboratoriesvar | [SE Lab Composition](StructureDefinition-SELabComposition.html) and [SE Lab DiagnosticReport](StructureDefinition-SELabDiagnosticReport.html), in a [SE Lab Bundle](StructureDefinition-SELabBundle.html) |
| Analysgrupp | `Composition.section`, or an Observation that groups other Observations (`hasMember`): to be decided |
| Laboratorieanalys, Laboratorieanalysresultat | [SE Lab Observation](StructureDefinition-SELabObservation.html) |
| Referens | `Observation.referenceRange` |
| Prov, Provbehållare, Provrelaterad aktivitet | [SE Lab Specimen](StructureDefinition-SELabSpecimen.html) |
| Remiss | [SE Lab ServiceRequest](StructureDefinition-SELabServiceRequest.html) |
| Patient, Person | [SE Lab Patient](StructureDefinition-SELabPatient.html) |
| Hälso- och sjukvårdspersonal | [SE Lab Practitioner](StructureDefinition-SELabPractitioner.html), [SE Lab PractitionerRole](StructureDefinition-SELabPractitionerRole.html) |
| Organisatorisk enhet | [SE Lab Organization](StructureDefinition-SELabOrganization.html) |
| Signering | `Composition.attester`, `DiagnosticReport.resultsInterpreter`: to be decided |
| Analysutrustning | `Observation.device`, with the profile Device: Measuring of the European guide |
| Kontaktinformation | to be decided |

### Laboratoriesvar

| GLOO 4 | FHIR | Comment |
|---|---|---|
| Laboratoriesvar.id | `DiagnosticReport.identifier`, `Composition.identifier` | The universally unique id (REQ062). |
| Laboratoriesvar.laboratorie-id | `DiagnosticReport.identifier` | The laboratory's id of the work order (LID, REQ061). |
| Laboratoriesvar.typ | `DiagnosticReport.status`, `Composition.status` | Preliminärsvar, delsvar, slutsvar. To be decided: the status codes of FHIR do not distinguish a partial from a preliminary report in the same way. |
| Laboratoriesvar.text | `DiagnosticReport.conclusion` | Comment on the whole report (REQ058). |
| Laboratoriesvar.svarstidpunkt | `DiagnosticReport.issued`, `Composition.date` | |
| Laboratoriesvar.är ansvarig för innehållet i | `DiagnosticReport.performer` (Organization) | Ansvarig enhet (REQ047). |
| Laboratoriesvar.har svarsmottagande | The information recipient extension of the European guide | To be verified. |
| Laboratoriesvar.består av | `Composition.section` | See Analysgrupp. |
| Laboratoriesvar.avser | `DiagnosticReport.subject`, `Composition.subject` | |
| Laboratoriesvar.har ansvarigs | `Composition.attester` | Signering. |
| Laboratoriesvar.har mottgares | to be decided | The recipient's signature. |
| Laboratoriesvar.har medicinskt ansvarig | `DiagnosticReport.performer` (PractitionerRole) | To be verified. |
| Laboratoriesvar.innehåller | to be decided | Kontaktinformation. |
| Laboratoriesvar.besvarar | `DiagnosticReport.basedOn` | Remiss (REQ088). |

### Analysgrupp

| GLOO 4 | FHIR | Comment |
|---|---|---|
| Analysgrupp.namn | `Composition.section.title` | |
| Analysgrupp.listkod | `Composition.section.code` | For filtering and sorting (REQ065). |
| Analysgrupp.gruppkommentar | `Composition.section.text` | REQ064. |
| Analysgrupp.består av | `Composition.section.entry` | The analyses in the group. |

### Laboratorieanalys and Laboratorieanalysresultat

| GLOO 4 | FHIR | Comment |
|---|---|---|
| Laboratorieanalys.id | `Observation.identifier` | |
| Laboratorieanalys.status | `Observation.status` | REQ069. |
| Laboratorieanalys.kod | `Observation.code` | NPU (REQ067). |
| Laboratorieanalys.tid | `Observation.effective[x]` or `Observation.issued` | To be decided. |
| Laboratorieanalys.metod | `Observation.method` | REQ068. |
| Laboratorieanalys.kommentar | `Observation.note` | |
| Laboratorieanalys.ackrediterad metod | `Observation.extension:accredited` | The extension laboratory-accredited, inherited from the European guide (REQ053, REQ071). |
| Laboratorieanalys.har använt | `Observation.device` | Analysutrustning. |
| Laboratorieanalys.har utförande | `Observation.performer` | Utförande enhet (REQ046, REQ083). |
| Laboratorieanalys.avser | `Observation.specimen` | |
| Laboratorieanalys.föranleder fördjupad | `Observation.hasMember` | To be verified. |
| Laboratorieanalysresultat.värde | `Observation.value[x]` | |
| Laboratorieanalysresultat.kommentar | `Observation.note` | |
| Laboratorieanalysresultat.tolkning | `Observation.interpretation` | |
| Laboratorieanalysresultat.negation | to be decided | |
| Laboratorieanalysresultat.jämförs med | `Observation.referenceRange` | |
| Referens.intervall | `Observation.referenceRange.low`, `.high` | |
| Referens.text, Referens.kommentar | `Observation.referenceRange.text` | |
| Referens.population | `Observation.referenceRange.appliesTo` | |

### Prov

| GLOO 4 | FHIR | Comment |
|---|---|---|
| Prov.id | `Specimen.identifier` | |
| Prov.material | `Specimen.type` | |
| Prov.provtagningstidpunkt | `Specimen.collection.collected[x]` | |
| Prov.anatomisk lokalisation | `Specimen.collection.bodySite` | |
| Prov.kommentar | `Specimen.note` | |
| Prov.förvaras i | `Specimen.container` | Provbehållare. |
| Provbehållare.typ | `Specimen.container.type` | |
| Provrelaterad aktivitet | `Specimen.collection.method`, `Specimen.processing` | To be verified. |
| (not in the model) | `Specimen.receivedTime` | Arrival at the laboratory (REQ099). |

### Remiss

| GLOO 4 | FHIR | Comment |
|---|---|---|
| Remiss.remiss-id | `ServiceRequest.identifier` | |
| Remiss.remisstidpunkt | `ServiceRequest.authoredOn` | |
| Remiss.versionsnummer | to be decided | |
| Remiss.frågeställning | `ServiceRequest.reasonCode.text` | |
| Remiss.efterfrågad tjänst | `ServiceRequest.code` | |
| Remiss.kommentar från beställare | `ServiceRequest.note` | |
| Remiss.medicinsk information | `ServiceRequest.supportingInfo` | |
| Remiss.har remittent | `ServiceRequest.requester` | |

### Patient, Hälso- och sjukvårdspersonal and Organisatorisk enhet

| GLOO 4 | FHIR | Comment |
|---|---|---|
| Patient.id | `Patient.identifier` | Personnummer, samordningsnummer or nationellt reservnummer, as in SE Base Patient. |
| Person.namn | `Patient.name` | |
| Person.födelsetidpunkt | `Patient.birthDate` | |
| Person.kön | `Patient.gender` | |
| Hälso- och sjukvårdspersonal.id | `Practitioner.identifier` | HSA-id. |
| Hälso- och sjukvårdspersonal.namn | `Practitioner.name` | |
| Hälso- och sjukvårdspersonal.befattning | `PractitionerRole.code` | |
| Hälso- och sjukvårdspersonal.har uppdrag för | `PractitionerRole.organization` | |
| Organisatorisk enhet.id | `Organization.identifier` | HSA-id. |
| Organisatorisk enhet.namn | `Organization.name` | |
| Organisatorisk enhet.typ av verksamhet | `Organization.type` | HSA verksamhetskod (REQ087). |
