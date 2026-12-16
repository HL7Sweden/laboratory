This page describes what the guide builds on, and the design principles that follow from it. The guide has two technical dependencies, the European laboratory report guide and the Swedish base profiles, and one source of requirements, the service contract GetLaboratoryOrderOutcome (GLOO) 4: its information model and its message model.

The approach of the guide is to **harmonise with the European format**. A system that implements this guide is to conform to HL7 Europe Laboratory Report at the same time, without extra work. The Swedish profiles add what Swedish healthcare needs, within the frame that the European guide sets.

### Dependencies

| Source | Package | What the guide takes from it |
|---|---|---|
| [HL7 Europe Laboratory Report](https://hl7.eu/fhir/laboratory/) | `hl7.fhir.eu.laboratory` 2.1.0 | The structure of the report and the profiles that the Swedish profiles are derived from: Bundle, Composition, DiagnosticReport, Observation, Specimen and ServiceRequest. |
| [Swedish base profiles](https://hl7.se/fhir/ig/base/) | `hl7se.fhir.base` 1.1.0 | The profiles for patient, practitioner, practitioner role and organization, with Swedish identifiers (personnummer, samordningsnummer, HSA-id). |
| The service contract GetLaboratoryOrderOutcome (GLOO) 4 | Included in this guide as logical models of the [information model](information-model.html) and of the [service contract](service-contract.html) (GLOO 4.2) | The clinical [requirements](requirements.html) and [clinical scenarios](clinical-scenarios.html): what a Swedish laboratory report has to be able to express, and how it is exchanged today. |

The European guide in turn depends on HL7 Europe Base (`hl7.fhir.eu.base` 2.0.1), the HL7 Europe extensions (`hl7.fhir.eu.extensions.r4` 1.3.1) and the International Patient Summary (`hl7.fhir.uv.ips` 2.0.1). This guide pins the same versions, so that the European profiles are evaluated with the packages they were published with.

### HL7 Europe Laboratory Report

The European guide is the format for laboratory reports in the European electronic health record exchange format (EEHRxF) and the European Health Data Space (EHDS). Its structure comes from the EHDS logical models of the Xt-EHR Joint Action, in the same way as the requirements of this guide come from GLOO 4.

- **Derived, not copied.** Each report profile in this guide is derived (`Parent`) from the corresponding European profile. The European profiles are not copied into the guide, so that a change in the European guide reaches the Swedish profiles when the dependency is updated.
- **Constraints only narrow.** A Swedish profile can make an element required, limit its cardinality, mark it must support, or bind it to a value set that is a subset of the European binding. It does not relax or contradict a European constraint. An instance that conforms to a Swedish profile therefore conforms to the European profile it is derived from.
- **Same document structure.** The report is a FHIR document (Bundle, Composition and DiagnosticReport), as in the European guide. Where the European guide gives a choice (for example between alternatives for the same information), this guide picks among the European alternatives and does not add new ones.
- **European building blocks first.** Before a Swedish extension, value set or code system is defined, the guide looks for one in the European guide, HL7 Europe Base, IPS or FHIR core. A Swedish extension is only added when none of them fits, and its use is described so that a European receiver can ignore it without losing the meaning of the report.
- **Obligations are inherited.** The obligations and must support flags of the European profiles apply to this guide as well.
- **Conflicts are raised, not worked around.** If a Swedish requirement cannot be met within the European profiles, it is raised as an issue on GitHub. The working group decides whether the requirement is left out of version 1, met in another way, or brought to HL7 Europe as feedback on the European guide.
- **Versions are pinned.** The guide depends on a fixed version of the European guide. Moving to a new version is a change of its own.

### Swedish base profiles

The profiles for patient, practitioner, practitioner role and organization are derived from the Swedish base profiles, so that Swedish identifiers and Swedish rules for these resources are used in the same way as in other Swedish guides. The corresponding European profile (Patient, Practitioner, PractitionerRole and Organization in EU core) is imposed with the extension [imposeProfile](http://hl7.org/fhir/extensions/StructureDefinition-structuredefinition-imposeProfile.html), so that an instance has to conform to both. The Swiss guide [CH LAB-Report](https://fhir.ch/ig/ch-lab-report/) does the same with the Swiss base profiles.

If the Swedish base profiles and the European profiles cannot both be met, the conflict is raised as an issue, in the same way as for the report profiles.

### GLOO 4

GLOO 4 is a source of requirements, not a technical dependency. The guide includes it as two logical models: the [information model](information-model.html), which says what a laboratory report holds, and the [service contract](service-contract.html) (the XML schema and field rules of GLOO 4.2), which shows in detail how it is exchanged today. The guide does not replace the service contract.

- The requirements are worked through with the [mapping](mapping.html) to the profiles. The mapping is a draft that brings out the questions that the working group has to agree on.
- An element is constrained in the profiles only when the group agrees. What the group does not agree on is left out of version 1.
- Where GLOO 4 and the European guide express the same thing in different ways, the European way is used in the profiles, and the GLOO 4 class or attribute is mapped to it.

### Conventions

- **Profile names.** The profiles are named `SELab<Resource>`, with the same value for name and id.
- **Language.** The guide is written in English. The classes and attributes of the GLOO 4 information model are given with their Swedish names; see [Terminology and translations](translations.html).
- **Open questions and decisions** are tracked as [issues on GitHub](https://github.com/HL7Sweden/laboratory/issues), not in the guide.
