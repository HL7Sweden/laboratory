This page shows a draft of how the classes and attributes of the [GLOO 4 information model](information-model.html) can be represented in the profiles of this guide. The same draft is shown under *Mappings* on each profile page (mapping id `gloo4`). If you change one, change the other.

> **Draft for discussion.** The mapping is a starting point for the working group, not a decision. Its purpose is to bring out the questions that the group needs to agree on. The questions are tracked as issues on GitHub, one issue with clinical choices and one with FHIR technical questions for each part of the laboratory report. They are linked from each section below, and collected in [issue #14](https://github.com/HL7Sweden/laboratory/issues/14).

### How the mapping is used

- The aim is consensus in the working group and good quality in what goes into the guide, not that all information in GLOO 4 or in the service contract gets a place in FHIR. Information that the group does not agree on is left out of version 1.
- An element is constrained in the profiles only when the group agrees on the mapping. Until then, the mapping below is only a proposal.
- Inera's mapping from the service contract to FHIR (EHDS-TK) can be used as input, but it has another aim: that no information is lost in the conversion.

Classes and attributes are given with their Swedish names, as in the information model. The translations are in [Terminology and translations](translations.html).

### Source of the tables

The tables list every class, attribute and association of the information model (the [nested logical model](StructureDefinition-gloo4-Laboratoriesvar-Dokument.html)), grouped by part of the report. The first three columns are taken from the mapping table between the information model, the message model and NI 2020:1 in the service contract description, [TKB clinicalprocess:healthcond:actoutcome 4.2.3](https://bitbucket.org/rivta-domains/riv.clinicalprocess.healthcond.actoutcome/raw/4.2.3/docs/TKB_clinicalprocess_healthcond_actoutcome.docx) (GetLaboratoryOrderOutcome). The column *Proposed FHIR element* is added in this guide. The same proposal is shown, element by element of the XML schema, in the mapping of the [logical model of the service contract](service-contract.html).

- The TKB table has one row per attribute of a class. Here, a class that is used in more than one role (Signering, Hälso- och sjukvårdspersonal, Organisatorisk enhet) has rows for each role, and the service contract element for that role.
- The TKB table has no rows for the associations. For them, the service contract element is taken from the field rules of the same document.
- The XSD paths are shortened: `//*:body/*:referral/*:identifier` is written `body/referral/identifier`.
- The service contract elements that the TKB table says cannot be mapped to the information model are listed under [Document metadata](#document-metadata).
- A dash (–) in the column *Proposed FHIR element* means that the draft has no proposal. An empty cell in the other columns means that the TKB says nothing.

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

### Document metadata

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/31), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/32).

Laboratoriesvar.typ and Laboratoriesvar.besvarar are under [Order and report](#order-and-report), and Laboratoriesvar.består av is under [Analysis](#analysis).

| GLOO 4 | Service contract (TKB 4.2.3) | NI 2020:1 | Proposed FHIR element | Requirements |
|---|---|---|---|---|
| Laboratoriesvar.id | `header/record/id`, `body/identifier` | no counterpart | `Bundle.identifier`, `Composition.identifier`, `DiagnosticReport.identifier` | REQ023, REQ062 |
| Laboratoriesvar.laboratorie-id | `body/laboratoryIdentifier` | Organisation.id | `DiagnosticReport.identifier` | REQ061 |
| Laboratoriesvar.text | `body/text` | no counterpart | `DiagnosticReport.conclusion` | REQ058 |
| Laboratoriesvar.svarstidpunkt | `header/record/timestamp` | no counterpart | `DiagnosticReport.issued`, `Composition.date` | REQ060 |
| Laboratoriesvar.avser (Patient) | `header/accessControlHeader/patientId` |  | `DiagnosticReport.subject`, `Composition.subject` | REQ102 |
| Laboratoriesvar.är ansvarig för innehållet i (Organisatorisk enhet) | `header/accessControlHeader/accountableCareGiver`, `header/accessControlHeader/accountableCareUnit` |  | `DiagnosticReport.performer` (Organization) | REQ047, REQ052 |
| Laboratoriesvar.har medicinskt ansvarig (Hälso- och sjukvårdspersonal) | no explicit counterpart; `header/author` (who documented the report) is the closest |  | `DiagnosticReport.performer` or `.resultsInterpreter` (PractitionerRole) |  |
| Laboratoriesvar.har ansvarigs (Signering) | `header/signature` |  | `Composition.attester` | REQ035 |
| Signering.tidpunkt (har ansvarigs) | `header/signature/timestamp` | Deltagande.tid | `Composition.attester.time` | REQ035 |
| Signering.utförs av (har ansvarigs) | `header/signature/id`, `name`, `byRole` |  | `Composition.attester.party` | REQ035 |
| Laboratoriesvar.har mottgares (Signering) | `body/recipientSignature` |  | – | REQ035 |
| Signering.tidpunkt (har mottgares) | `body/recipientSignature/timestamp` | Deltagande.tid | – |  |
| Signering.utförs av (har mottgares) | `body/recipientSignature/id`, `name`, `byRole` |  | – |  |
| Laboratoriesvar.har svarsmottagande (Organisatorisk enhet) | `body/recipientUnit` |  | `Composition.extension:informationRecipient` |  |
| Laboratoriesvar.innehåller (Kontaktinformation) | `body/contactInformation` |  | – |  |
| Kontaktinformation.text | `body/contactInformation/text` | no counterpart; can refer to Organisation.namn, Organisation.adress, Organisation.elektroniskAdress, Hälso- och sjukvårdspersonal.adress or Hälso- och sjukvårdspersonal.elektroniskAdress | – |  |
| Laboratoriedisciplin (concept model, not an attribute of the information model) |  |  | `DiagnosticReport.category`, `Composition.category` | REQ034, REQ048 |
| (cannot be mapped to the information model) | `header/accessControlHeader/careProcessId` | Individanpassad vårdprocess.id | – |  |
| (cannot be mapped to the information model) | `header/accessControlHeader/lockTime` | cannot be mapped | – |  |
| (cannot be mapped to the information model) | `header/accessControlHeader/blockComparisonTime` | cannot be mapped | – |  |
| (cannot be mapped to the information model) | `header/accessControlHeader/approvedForPatient` | cannot be mapped | – |  |
| (cannot be mapped to the information model) | `header/sourceSystemId` | cannot be mapped | – |  |
| (cannot be mapped to the information model) | `header/author/timestamp` | cannot be mapped | – |  |

### Order

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/33), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/34).

| GLOO 4 | Service contract (TKB 4.2.3) | NI 2020:1 | Proposed FHIR element | Requirements |
|---|---|---|---|---|
| Remiss.remiss-id | `body/referral/identifier` | no counterpart | `ServiceRequest.identifier` | REQ089 |
| Remiss.remisstidpunkt | `body/referral/timestamp` | Vårdbegäran.tidpunkt | `ServiceRequest.authoredOn` | REQ090 |
| Remiss.versionsnummer | `body/referral/version` | no counterpart | – | REQ091 |
| Remiss.frågeställning | `body/referral/question` | Vårdbegäran.orsak | `ServiceRequest.reasonCode.text` | REQ092 |
| Remiss.efterfrågad tjänst | `body/referral/requestedCareService` | Aktivitet.kod | `ServiceRequest.code` | REQ042, REQ093 |
| Remiss.kommentar från beställare | `body/referral/referralInformation/referralComment` | no counterpart | `ServiceRequest.note` |  |
| Remiss.medicinsk information | `body/referral/referralInformation/referralMedicalInformation` | no counterpart | `ServiceRequest.supportingInfo` |  |
| Remiss.har remittent (Hälso- och sjukvårdspersonal) | `body/referral/requester` (`id`, `name`, `byRole`) |  | `ServiceRequest.requester` |  |
| Hälso- och sjukvårdspersonal.har uppdrag för (remittent) | `body/referral/requester/orgUnit` (`id`, `name`) |  | `PractitionerRole.organization` of the requester |  |

### Order and report

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/35), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/36).

| GLOO 4 | Service contract (TKB 4.2.3) | NI 2020:1 | Proposed FHIR element | Requirements |
|---|---|---|---|---|
| Laboratoriesvar.besvarar (Remiss) | `body/referral` |  | `DiagnosticReport.basedOn` | REQ088 |
| Laboratoriesvar.typ (preliminärsvar, delsvar, slutsvar) | `body/type` | no counterpart | `DiagnosticReport.status`, `Composition.status` | REQ027, REQ055–REQ057 |
| (not in the model) report without analyses |  |  | – | REQ059 |

### Analysis

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/37), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/38).

| GLOO 4 | Service contract (TKB 4.2.3) | NI 2020:1 | Proposed FHIR element | Requirements |
|---|---|---|---|---|
| Laboratoriesvar.består av (Analysgrupp) | `body/groupOfAnalyses` |  | `Composition.section`, or an Observation with `hasMember` | REQ026, REQ050, REQ063 |
| Analysgrupp.namn | `body/groupOfAnalyses/name` | no direct counterpart | `Composition.section.title` |  |
| Analysgrupp.listkod | `body/groupOfAnalyses/code` | Observation.typ | `Composition.section.code` | REQ033, REQ065 |
| Analysgrupp.gruppkommentar | `body/groupOfAnalyses/comment` | Observation.beskrivning | `Composition.section.text` | REQ064 |
| Analysgrupp.består av (Laboratorieanalys) | `body/groupOfAnalyses/analysis` |  | `Composition.section.entry` |  |
| Laboratorieanalys.id | `body/groupOfAnalyses/analysis/identifier` | Uppgift i patientjournal.id | `Observation.identifier` |  |
| Laboratorieanalys.status | `body/groupOfAnalyses/analysis/status` | Aktivitet.status | `Observation.status` | REQ069 |
| Laboratorieanalys.kod | `body/groupOfAnalyses/analysis/code` | Aktivitet.kod | `Observation.code` | REQ067 |
| Laboratorieanalys.tid | `body/groupOfAnalyses/analysis/timestamp` | Aktivitet.tid | `Observation.effective[x]` or `Observation.issued` | REQ066 |
| Laboratorieanalys.metod | `body/groupOfAnalyses/analysis/method` | Aktivitet.metod | `Observation.method` | REQ068 |
| Laboratorieanalys.kommentar | `body/groupOfAnalyses/analysis/comment` | Aktivitet.beskrivning | `Observation.note` | REQ070 |
| Laboratorieanalys.ackrediterad metod | `body/groupOfAnalyses/analysis/accredited` | no counterpart | `Observation.extension:accredited` | REQ053, REQ071 |
| Laboratorieanalys.har använt (Analysutrustning) | `body/groupOfAnalyses/analysis/device` |  | `Observation.device` | REQ072, REQ073 |
| Analysutrustning.id | `body/groupOfAnalyses/analysis/device/identifier` | Resurs.id | `Device.identifier` (no profile in this guide) |  |
| Analysutrustning.typ | no counterpart | Resurs.typ | `Device.type` (no profile in this guide) |  |
| Analysutrustning.beskrivning | no counterpart | no counterpart | – |  |
| Laboratorieanalys.har utförande (Organisatorisk enhet) | no counterpart |  | `Observation.performer` | REQ046, REQ083 |
| Laboratorieanalys.avser (Prov) | `body/groupOfAnalyses/analysis/specimen` |  | `Observation.specimen` | REQ094 |
| Laboratorieanalys.har resultat (Laboratorieanalysresultat) | `body/groupOfAnalyses/analysis/result` |  | the same `Observation`, see [Result](#result) |  |

### Result

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/39), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/40).

| GLOO 4 | Service contract (TKB 4.2.3) | NI 2020:1 | Proposed FHIR element | Requirements |
|---|---|---|---|---|
| Laboratorieanalysresultat.typ | `body/groupOfAnalyses/analysis/result/type` | Observation.typ | – |  |
| Laboratorieanalysresultat.värde | `body/groupOfAnalyses/analysis/result/value` | Observation.värde | `Observation.value[x]` | REQ074, REQ075 |
| Laboratorieanalysresultat.kommentar | `body/groupOfAnalyses/analysis/result/comment` | Observation.beskrivning | `Observation.note` | REQ076 |
| Laboratorieanalysresultat.tolkning | `body/groupOfAnalyses/analysis/result/interpretation` | no direct counterpart; can be expressed with Observation.värde, Observation.beskrivning | `Observation.interpretation` | REQ077, REQ078 |
| Laboratorieanalysresultat.negation | no counterpart | Observation.negation | – |  |
| Laboratorieanalysresultat.jämförs med (Referens) | `body/groupOfAnalyses/analysis/result/reference` |  | `Observation.referenceRange` | REQ079 |
| Referens.intervall | `body/groupOfAnalyses/analysis/result/reference/interval` | no counterpart | `Observation.referenceRange.low`, `.high` |  |
| Referens.text | `body/groupOfAnalyses/analysis/result/reference/description` | no counterpart | `Observation.referenceRange.text` | REQ082 |
| Referens.population | `body/groupOfAnalyses/analysis/result/reference/population` | no counterpart | `Observation.referenceRange.appliesTo` | REQ080 |
| Referens.kommentar | `body/groupOfAnalyses/analysis/result/reference/comment` | no counterpart | `Observation.referenceRange.text` | REQ081 |
| Laboratorieanalysresultat.har utförares (Signering) | `body/groupOfAnalyses/analysis/result/performerSignature` |  | – |  |
| Signering.tidpunkt (har utförares) | `body/groupOfAnalyses/analysis/result/performerSignature/timestamp` | Deltagande.tid | – |  |
| Signering.utförs av (har utförares) | `body/groupOfAnalyses/analysis/result/performerSignature/id`, `name`, `byRole` |  | – |  |
| Laboratorieanalysresultat.har mottagares (Signering) | `body/groupOfAnalyses/analysis/result/recipientSignature` |  | – |  |
| Signering.tidpunkt (har mottagares) | `body/groupOfAnalyses/analysis/result/recipientSignature/timestamp` | Deltagande.tid | – |  |
| Signering.utförs av (har mottagares) | `body/groupOfAnalyses/analysis/result/recipientSignature/id`, `name`, `byRole` |  | – |  |
| Laboratorieanalysresultat.föranleder fördjupad (Laboratorieanalys) | no counterpart |  | `Observation.extension:triggeredBy` or `Observation.hasMember` |  |

### Specimen

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/41), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/42).

| GLOO 4 | Service contract (TKB 4.2.3) | NI 2020:1 | Proposed FHIR element | Requirements |
|---|---|---|---|---|
| Prov.id | `body/groupOfAnalyses/analysis/specimen/identifier` | Resurs.id | `Specimen.identifier` |  |
| Prov.material | `body/groupOfAnalyses/analysis/specimen/material` (`code` and `codeSystem`, or `originalText`) | no direct counterpart; can be expressed with Resursegenskap.typ, Resursegenskap.värde | `Specimen.type` | REQ036, REQ096 |
| Prov.provtagningstidpunkt | `body/groupOfAnalyses/analysis/specimen/timestamp` | no direct counterpart; can be expressed with Resursegenskap.typ, Resursegenskap.värde | `Specimen.collection.collected[x]` | REQ051, REQ095 |
| Prov.anatomisk lokalisation | `body/groupOfAnalyses/analysis/specimen/anatomicalLocation` (`code` and `codeSystem`, or `originalText`) | no direct counterpart; can be expressed with Resursegenskap.typ, Resursegenskap.värde | `Specimen.collection.bodySite` | REQ037, REQ097 |
| Prov.kommentar | `body/groupOfAnalyses/analysis/specimen/comment` | no direct counterpart; can be expressed with Resursegenskap.typ, Resursegenskap.värde | `Specimen.note` | REQ098 |
| Prov.förvaras i (Provbehållare) | `body/groupOfAnalyses/analysis/specimen/container` |  | `Specimen.container` | REQ100 |
| Provbehållare.id | `body/groupOfAnalyses/analysis/specimen/container/identifier` | Resurs.id | `Specimen.container.identifier` |  |
| Provbehållare.typ | `body/groupOfAnalyses/analysis/specimen/container/type` | Resurs.typ | `Specimen.container.type` | REQ101 |
| Prov.avser (Provrelaterad aktivitet) | `body/groupOfAnalyses/analysis/specimen/activity` |  | `Specimen.collection.method`, `Specimen.processing` |  |
| Provrelaterad aktivitet.kod | `body/groupOfAnalyses/analysis/specimen/activity/code` | Aktivitet.kod | – |  |
| Provrelaterad aktivitet.tid | `body/groupOfAnalyses/analysis/specimen/activity/time` | Aktivitet.tid | – |  |
| Provrelaterad aktivitet.metod | `body/groupOfAnalyses/analysis/specimen/activity/method` | Aktivitet.metod | – |  |
| (not in the model) arrival at the laboratory |  |  | `Specimen.receivedTime` | REQ099 |

### Patient, personnel and organization

Issues: [clinical choices](https://github.com/HL7Sweden/laboratory/issues/43), [FHIR technical questions](https://github.com/HL7Sweden/laboratory/issues/44).

The roles in which these classes are used (for example the requester, the signer or the receiving unit) are listed in the sections above. This section gives the attributes of the classes, with the service contract elements of all roles.

| GLOO 4 | Service contract (TKB 4.2.3) | NI 2020:1 | Proposed FHIR element | Requirements |
|---|---|---|---|---|
| Patient.id | `header/accessControlHeader/patientId`, `header/accessControlHeader/originalPatientId` | Patient.id | `Patient.identifier` | REQ103 |
| Patient.antar rollen (Person) |  |  | the same `Patient` |  |
| Person.id | `header/accessControlHeader/patientId`, `header/accessControlHeader/originalPatientId` | Person.person-id | `Patient.identifier` |  |
| Person.namn | no counterpart | Person.förnamn, Person.efternamn, Person.mellannamn | `Patient.name` |  |
| Person.födelsetidpunkt | no counterpart | Person.födelsedatum | `Patient.birthDate` | REQ104 |
| Person.kön | no counterpart | Person.kön | `Patient.gender` |  |
| Hälso- och sjukvårdspersonal.id | `header/author/id`, `header/signature/id`, `body/recipientSignature/id`, `body/groupOfAnalyses/analysis/result/recipientSignature/id`, `body/groupOfAnalyses/analysis/result/performerSignature/id`, `body/referral/requester/id` | Hälso- och sjukvårdspersonal.id | `Practitioner.identifier` | REQ105 |
| Hälso- och sjukvårdspersonal.namn | `header/author/name`, `header/signature/name`, `body/recipientSignature/name`, `body/groupOfAnalyses/analysis/result/recipientSignature/name`, `body/groupOfAnalyses/analysis/result/performerSignature/name`, `body/referral/requester/name` | Person.förnamn, Person.efternamn, Person.mellannamn | `Practitioner.name` | REQ030 |
| Hälso- och sjukvårdspersonal.befattning | `header/author/byRole`, `header/signature/byRole`, `body/recipientSignature/byRole`, `body/groupOfAnalyses/analysis/result/recipientSignature/byRole`, `body/groupOfAnalyses/analysis/result/performerSignature/byRole`, `body/referral/requester/byRole` | Hälso- och sjukvårdspersonal.befattning | `PractitionerRole.code` | REQ109 |
| Hälso- och sjukvårdspersonal.har uppdrag för (Organisatorisk enhet) | `header/author/orgUnit`, `body/referral/requester/orgUnit` |  | `PractitionerRole.organization` |  |
| Organisatorisk enhet.id | `header/accessControlHeader/accountableCareGiver`, `header/accessControlHeader/accountableCareUnit`, `body/referral/requester/orgUnit/id`, `body/recipientUnit/id`, `header/author/orgUnit/id` | Organisation.id | `Organization.identifier` | REQ084 |
| Organisatorisk enhet.namn | `body/referral/requester/orgUnit/name`, `body/recipientUnit/name`, `header/author/orgUnit/name` | Organisation.namn | `Organization.name` | REQ085 |
| Organisatorisk enhet.typ av verksamhet | no counterpart | Organisation.typ | `Organization.type` | REQ086, REQ087 |
