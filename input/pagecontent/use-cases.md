This page describes the **use cases** of the guide: the contexts in which laboratory reports are exchanged and used in Sweden. The use cases say *who* exchanges the report and *why*. *What* the report has to be able to express is described as [clinical scenarios](clinical-scenarios.html).

> **Not decided.** Which use cases version 1 of the guide covers is not decided. The use cases below are candidates, taken from the GLOO 4 information model, from the requirements REQ017–REQ019 and from the work with the European Health Data Space (EHDS). See the [issues on GitHub](https://github.com/HL7Sweden/laboratory/issues).

### The use cases in the GLOO 4 information model

The use case diagram *Användningsfall* in the GLOO 4 information model has two use cases:

| GLOO 4 use case | Actor | Description (from the model) |
|---|---|---|
| Ta del av patientens analysresultat | Hälso- och sjukvårdspersonal | Hälso- och sjukvårdspersonal tar del av de resultat som framkommit i en analys av provmaterial taget från en viss patient. |
| Läsa egna analysresultat | Patient | En patient tar del av sina egna analysresultat. |

The application guidance for GLOO (*Tillämpningsanvisning för laboratoriemedicin*, Inera) names the national services Nationell patientöversikt (NPÖ) and 1177 journal as consumers.

### Candidate use cases

#### UC-1: A healthcare professional reads laboratory results from another care provider

A healthcare professional reads the laboratory results of a patient that were produced for another care provider, for example in a cross-organisational service such as NPÖ, in accordance with the rules for sammanhållen journalföring.

- **Actors:** the producing system (the laboratory information system or the EHR of the care provider), the consuming system (an access service or an EHR).
- **GLOO 4:** *Ta del av patientens analysresultat*; REQ018.

#### UC-2: A patient reads their own laboratory results

A patient reads their own laboratory results, for example in 1177 journal or another service for residents.

- **Actors:** the producing system, a service for residents.
- **GLOO 4:** *Läsa egna analysresultat*; REQ017. The presentation requirements REQ020–REQ022 apply.

#### UC-3: Laboratory results across borders (EHDS)

Laboratory results of a Swedish patient are made available in another member state of the EU, and the patient's own access to them, as a priority category of the European Health Data Space. This is the use case that the HL7 Europe Laboratory Report guide is made for.

- **Actors:** the national contact point for eHealth, the producing system.
- **Source:** HL7 Europe Laboratory Report; the EHDS regulation.

#### UC-4: The laboratory sends the report to the ordering unit

The laboratory sends the report, preliminary, partial or final, to the unit that ordered the analyses (remitterande enhet), and to the units that are to receive a copy.

- **Actors:** the laboratory information system, the EHR of the ordering unit.
- **GLOO 4:** REQ011, REQ031 (from order to report), REQ055–REQ057.

#### UC-5: Secondary use and follow-up

Laboratory results are used for follow-up, quality registries or research.

- **GLOO 4:** REQ019.

### Actors and their obligations

Whether the requirements differ between the actors of the use cases (for example between a system that produces a report and a system that presents it to a patient) is to be decided once the use cases of version 1 are settled. The obligations of the European guide are inherited by the profiles.
