This guide includes the information model of the Swedish service contract GetLaboratoryOrderOutcome (GLOO) 4 as FHIR logical models. The model is the source of the clinical [requirements](requirements.html) and [clinical scenarios](clinical-scenarios.html) of the guide. The [mapping](mapping.html) shows where its classes and attributes go in the profiles.

This follows the approach of the HL7 Europe Laboratory Report guide, which takes its requirements from the EHDS logical models of the Xt-EHR Joint Action and maps them to its profiles.

### Source and conversion

The logical models were converted automatically from a Visual Paradigm export (XMI) of the GLOO 4 information model:

- Source: [oskthu2/xmi-to-fsh](https://github.com/oskthu2/xmi-to-fsh), the file `xmi-input/gloo4.xmi`.
- Converter: `scripts/xmi_to_fsh.py` in the same repository. Its own publication of the model is at [oskthu2.github.io/xmi-to-fsh/gloo4](https://oskthu2.github.io/xmi-to-fsh/gloo4/).
- In this guide, the names of the logical models start with `Gloo4` and their ids with `gloo4-`, so that they do not collide with FHIR resources (the model has a class `Patient`) or with the profiles.

> **Not confirmed.** Which version of the GLOO information model the XMI file is, and whether it corresponds to GLOO 4.2, is not confirmed. See the [issues on GitHub](https://github.com/HL7Sweden/laboratory/issues).

### Parts of the model

The XMI file holds more than the information model:

| Part | Content | Status in this guide |
|---|---|---|
| Information model (root level) | The classes that GLOO 4 is built on: Laboratoriesvar, Analysgrupp, Laboratorieanalys, Laboratorieanalysresultat, Referens, Prov, Provbehållare, Remiss, Patient, Person, Hälso- och sjukvårdspersonal, Organisatorisk enhet, Signering, Analysutrustning, Kontaktinformation and Provrelaterad aktivitet. | One logical model, [Laboratoriesvar](StructureDefinition-gloo4-Laboratoriesvar-Dokument.html), with the other classes nested in it. The basis of the [mapping](mapping.html). |
| Concept model (package *Begrepp*) | Concepts in the domain, such as Preliminärsvar, Delsvar, Slutsvar, Resistensbestämning, Mikroorganism and Laboratoriedisciplin. | Included; whether it is to be published is to be decided. |
| Data types (package *Datatyper*) | BL, CV, CV CWE, II, INT, IVL&lt;PQ&gt;, PQ, ST and TS. | Replaced by FHIR data types in the nested model (see below). |
| Code systems (package *Kodverk*) | The value sets (urval) of laboratory medicine, NPU, SNOMED CT SE, HSA verksamhetskod, KV kön, KV befattning and the FHIR DiagnosticReport status. | Included as logical models; to be replaced by value sets. |
| Requirements (package *Krav*) | REQ008–REQ111. | On the page [Requirements](requirements.html). |
| Examples (package *Tillämpningar* and object diagrams) | The clinical scenarios (typfall A, B and C). | On the page [Clinical scenarios](clinical-scenarios.html). The objects of the diagrams are kept as comments in the FSH source, since a nested class cannot be an instance of its own. |

### One nested model

The converter gives one logical model per class, with each association as a reference in both directions. In this guide, the classes of the information model are merged into one logical model with Laboratoriesvar at the root, so that the whole laboratory report can be read as one tree, down to the attributes:

- Each class that Laboratoriesvar holds is nested as a backbone element where the association is: Laboratoriesvar > Analysgrupp > Laboratorieanalys > Laboratorieanalysresultat > Referens, Laboratorieanalys > Prov > Provbehållare and Provrelaterad aktivitet, Laboratoriesvar > Patient > Person, Laboratoriesvar > Remiss > Hälso- och sjukvårdspersonal (remittent), and so on.
- Each association is nested in one direction only, from the whole to the part. The other end, which points back (for example `Analysgrupp.består av` to Laboratoriesvar), is left out. Hälso- och sjukvårdspersonal holds Organisatorisk enhet (`har uppdrag för`), not the other way around.
- A class that is reached in more than one place, such as Organisatorisk enhet, Hälso- och sjukvårdspersonal, Signering and Prov, is nested in each place with the same attributes. A sample that several analyses are performed on is repeated under each analysis, with the same `id`.
- The one cycle, `Laboratorieanalysresultat.föranleder fördjupad` (the further analyses that a result leads to), refers to the structure of Laboratorieanalys (`contentReference`) instead of nesting it again. The other end, `Laboratorieanalys.föranleder fördjupad` with cardinality 1..1, is left out.
- The GLOO data types are FHIR data types: II Identifier, CV Coding, CV CWE CodeableConcept, ST string, TS dateTime, INT integer, BL boolean, PQ Quantity and IVL&lt;PQ&gt; Range. The value of a result (PQ, IVL&lt;PQ&gt;, ST or CV) is a choice of those. The GLOO data type is given in the short description of each element.
- Names, cardinalities and definitions are those of the source model.

### Known limitations of the conversion

- Attributes named `id` are renamed `_id`, which gives a warning in SUSHI for each place the class is nested.
- Attributes whose type the converter could not resolve (`Referens.intervall` and `Provrelaterad aktivitet.tid`) are strings.
- The object diagrams of the clinical scenarios were not converted to instances.

### Logical models

The information model is the logical model [Laboratoriesvar](StructureDefinition-gloo4-Laboratoriesvar-Dokument.html). The logical models of the concept model and the code systems are listed under [Artifacts](artifacts.html).
