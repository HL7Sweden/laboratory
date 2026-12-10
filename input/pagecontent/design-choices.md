This page records the design choices of the guide, and the reasons for them.

### Derived from HL7 Europe Laboratory Report 2.1.0

The working group decided that the Swedish guide is derived from HL7 Europe Laboratory Report 2.1.0. In this guide, *derived* means that each Swedish profile has the European profile as its parent (`Parent:` in FSH), and that the guide depends on the package `hl7.fhir.eu.laboratory` 2.1.0. The European profiles are not copied into the guide.

The alternative, to copy the European profiles and change them, was not chosen, because:

- An instance that conforms to a derived profile also conforms to the European profile. This can be shown with the validator, which matters for the exchange across borders in the European Health Data Space.
- A copy has to be compared with each new version of the European guide by hand. With a dependency, a new version is taken in by changing the version number and building the guide.
- A copy can drift from the European guide without anyone noticing.

The previous content of this repository was a copy of an earlier version of the European guide (from February 2025). It has been replaced by the derived profiles. It is still in the history of the repository.

### Swedish base profiles, with the European profiles imposed

For patient, practitioner, practitioner role and organization, Sweden has base profiles ([hl7se.fhir.base](https://hl7.se/fhir/ig/base/)) with the Swedish identifiers. These profiles cannot have both the Swedish base profile and the European profile as parent. As in the Swiss guide CH LAB-Report, the profiles of this guide are derived from the Swedish base profiles, and the European profile is imposed with the extension [imposeProfile](https://hl7.org/fhir/extensions/StructureDefinition-structuredefinition-imposeProfile.html): an instance has to conform to both.

### Organised as the other Swedish guides

The guide is organised in the same way as the guide for medical alert information (UMI) from HL7 Sweden: the template `se-template`, the dependency on `hl7se.fhir.base`, a package id that starts with `hl7se.`, texts in English with the Swedish names of the classes and attributes of the source model, a mapping page from the source model, and a page for terminology and translations.

From the Swiss guide CH LAB-Report, the guide takes the way the profiles are derived (above) and the idea of a page per clinical scenario with a FHIR example.

### Use cases and clinical scenarios are kept apart

See [Home](index.html#use-cases-and-clinical-scenarios).
