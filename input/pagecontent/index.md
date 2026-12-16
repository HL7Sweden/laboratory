### HL7 Sweden Laboratory Report

> **Work in progress.** This is a first draft of the guide, set up so that the working group has something to work on. The scope of version 1 is not decided yet: see the [issues on GitHub](https://github.com/HL7Sweden/laboratory/issues).

This FHIR implementation guide, published by HL7 Sweden, describes how a laboratory report (laboratoriesvar) is represented in FHIR in Sweden. It is one of the Swedish implementable guides from HL7 Sweden, alongside the guide for [medical alert information (UMI)](https://build.fhir.org/ig/HL7Sweden/hl7.fhir.r4.ig.medicalalertinformation/branches/develop/), and it is organised in the same way.

### Where the guide comes from

The guide harmonises with the European format: its profiles are **derived** from [HL7 Europe Laboratory Report](https://hl7.eu/fhir/laboratory/) 2.1.0, so that an instance that conforms to this guide also conforms to the European guide, and so to the format that the European Health Data Space (EHDS) builds on. The profiles for patient, practitioner and organization come from the [Swedish base profiles](https://hl7.se/fhir/ig/base/), and the clinical requirements from the information model of the service contract GetLaboratoryOrderOutcome (GLOO) 4.

The dependencies, and the design principles that follow from them, are described on the page [Dependencies and design principles](dependencies.html).

### Use cases and clinical scenarios

The guide separates two things:

- **Use cases** describe the *context of use*: who exchanges laboratory reports with whom, and why (for example a healthcare professional reading results from another region, or a patient reading their own results). See [Use cases](use-cases.html).
- **Clinical scenarios** describe *what the report has to be able to express*: concrete laboratory reports, from simple clinical chemistry to cultures with susceptibility testing. Each clinical scenario is to be expressed as a FHIR example. See [Clinical scenarios](clinical-scenarios.html).

The Swiss guide [CH LAB-Report](https://fhir.ch/ig/ch-lab-report/) calls its clinical scenarios *use cases*. This guide keeps the two apart, so that the support for a use case can be defined as the support for a set of clinical scenarios.

### Profiles

| Profile | Derived from | GLOO 4 |
|---|---|---|
| [SE Lab Bundle](StructureDefinition-SELabBundle.html) | Bundle: Laboratory Report (EU) | |
| [SE Lab Composition](StructureDefinition-SELabComposition.html) | Composition: Laboratory Report (EU) | Laboratoriesvar, Analysgrupp |
| [SE Lab DiagnosticReport](StructureDefinition-SELabDiagnosticReport.html) | DiagnosticReport: Laboratory Report (EU) | Laboratoriesvar |
| [SE Lab Observation](StructureDefinition-SELabObservation.html) | Observation Results: laboratory (EU) | Laboratorieanalys, Laboratorieanalysresultat, Referens |
| [SE Lab Specimen](StructureDefinition-SELabSpecimen.html) | Specimen: Laboratory (EU) | Prov, Provbehållare |
| [SE Lab ServiceRequest](StructureDefinition-SELabServiceRequest.html) | ServiceRequest: Laboratory Order (EU) | Remiss |
| [SE Lab Patient](StructureDefinition-SELabPatient.html) | SE Base Patient, imposes Patient (EU core) | Patient, Person |
| [SE Lab Practitioner](StructureDefinition-SELabPractitioner.html) | SE Base Practitioner, imposes Practitioner (EU core) | Hälso- och sjukvårdspersonal |
| [SE Lab PractitionerRole](StructureDefinition-SELabPractitionerRole.html) | SE Base PractitionerRole, imposes PractitionerRole (EU core) | Hälso- och sjukvårdspersonal |
| [SE Lab Organization](StructureDefinition-SELabOrganization.html) | SE Base Organization, imposes Organization (EU core) | Organisatorisk enhet |

The profiles add no Swedish constraints yet.

### The working group

The guide is developed by a working group under the management of [HL7 Sweden](http://hl7.se). The work is tracked as issues in the [GitHub repository](https://github.com/HL7Sweden/laboratory/issues).
