This guide includes the information model of the Swedish service contract GetLaboratoryOrderOutcome (GLOO) 4 as FHIR logical models. The model is the source of the clinical [requirements](requirements.html) and [clinical scenarios](clinical-scenarios.html) of the guide. The [mapping](mapping.html) shows where its classes and attributes go in the profiles.

This follows the approach of the HL7 Europe Laboratory Report guide, which takes its requirements from the EHDS logical models of the Xt-EHR Joint Action and maps them to its profiles.

### Source and conversion

The logical models were converted automatically from a Visual Paradigm export (XMI) of the GLOO 4 information model:

- Source: [oskthu2/xmi-to-fsh](https://github.com/oskthu2/xmi-to-fsh), the file `xmi-input/gloo4.xmi`.
- Converter: `scripts/xmi_to_fsh.py` in the same repository. Its own publication of the model is at [oskthu2.github.io/xmi-to-fsh/gloo4](https://oskthu2.github.io/xmi-to-fsh/gloo4/).
- In this guide, the names of the logical models start with `Gloo4` and their ids with `gloo4-`, so that they do not collide with FHIR resources (the model has a class `Patient`) or with the profiles.

> **Open questions.** Which version of the GLOO information model the XMI file is, and whether it corresponds to GLOO 4.2, is not confirmed. The application guidance from Inera is at version 5.0 (2024-12-18) and lists the versions 4.0 to 5.0. See [Open issues](open-issues.html).

### Parts of the model

The XMI file holds more than the information model:

| Part | Content | Status in this guide |
|---|---|---|
| Information model (root level) | The classes that GLOO 4 is built on: Laboratoriesvar, Analysgrupp, Laboratorieanalys, Laboratorieanalysresultat, Referens, Prov, Provbehållare, Remiss, Patient, Person, Hälso- och sjukvårdspersonal, Organisatorisk enhet, Signering, Analysutrustning, Kontaktinformation and Provrelaterad aktivitet. | The basis of the [mapping](mapping.html). |
| Concept model (package *Begrepp*) | Concepts in the domain, such as Preliminärsvar, Delsvar, Slutsvar, Resistensbestämning, Mikroorganism and Laboratoriedisciplin. | Included; whether it is to be published is to be decided. |
| Data types (package *Datatyper*) | CV, CV CWE, II, INT, IVL&lt;PQ&gt;, PQ, ST and TS. | Included as logical models. |
| Code systems (package *Kodverk*) | The value sets (urval) of laboratory medicine, NPU, SNOMED CT SE, HSA verksamhetskod, KV kön, KV befattning and the FHIR DiagnosticReport status. | Included as logical models; to be replaced by value sets. |
| Requirements (package *Krav*) | REQ008–REQ111. | On the page [Requirements](requirements.html). |
| Examples (package *Tillämpningar* and object diagrams) | The clinical scenarios (typfall A, B and C). | On the page [Clinical scenarios](clinical-scenarios.html). Only reference intervals were converted to instances. |

### Known limitations of the conversion

- Associations are converted in both directions, so that a class can have an attribute that points back to the class that holds it (for example `Analysgrupp.bestarAv` to Laboratoriesvar).
- Attributes named `id` are renamed `_id`, which gives a warning in SUSHI.
- The object diagrams of the clinical scenarios were not converted.

### Logical models

The logical models are listed under [Artifacts](artifacts.html). The root of the information model is [Gloo4Informationsmodell](StructureDefinition-gloo4-Informationsmodell.html), and the laboratory report itself is [Laboratoriesvar](StructureDefinition-gloo4-Laboratoriesvar-Dokument.html).
