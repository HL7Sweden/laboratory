This page lists the **clinical scenarios** that the guide has to be able to express: concrete laboratory reports, each of which is to be expressed as a FHIR example that conforms to the profiles of this guide. The [use cases](use-cases.html) say in which context a report is exchanged. The clinical scenarios say what the report contains.

For version 1, the clinical scenarios are those of the GLOO 4 information model. The model holds them as object diagrams, grouped by *typfall*. Inera's application guidance (*Tillämpningsanvisning för laboratoriemedicin*) calls the same groups *visningsformat* (display formats).

> **Status.** No clinical scenario has a FHIR example yet. The object diagrams were not converted into instances by the conversion from XMI to FSH, so each example is to be written from the object diagram and the application guidance. See the [issues on GitHub](https://github.com/HL7Sweden/laboratory/issues).

### Display formats (typfall)

| Typfall | Description |
|---|---|
| A | The majority of laboratory reports. The central parts are analysis (analys), analysis group (analysgrupp), result (analysresultat), specimen (prov) and reference interval (referensintervall). |
| B | Cultures with susceptibility testing: culture or presence of a microorganism, no growth, finding, concentration, susceptibility as SIR and as MIC. |
| C | Analyses tested together (samtest), for example antibody tests against an agent in two specimens. According to the application guidance, format C is not yet supported in NPÖ and 1177 journal. |

### Clinical scenarios of version 1

The identifiers in the first column are those of this guide. The names are those of the object diagrams in the GLOO 4 information model.

| Id | Object diagram in GLOO 4 | FHIR example |
|---|---|---|
| A-E01 | Typfall A - E01 - Hepatit B | planned |
| A-E02 | Typfall A - E02 - HIV | planned |
| A-E03 | Typfall A - E03 - Luftvägsvirus | planned |
| A-E04 | Typfall A - E04 - HPV typning | planned |
| A-E05 | Typfall A - E05 - ANA | planned |
| A-E06 | Typfall A - E06 - B-Celler | planned |
| A-E07 | Typfall A - E07 - Csv-Proteinfraktioner | planned |
| A-E08 | Typfall A - E08 - U-amfetaminer | planned |
| A-E09 | Typfall A - E09 - Antikropp_kvant | planned |
| A-E10 | Typfall A - E10 - Molekylär_kvant | planned |
| A-E11 | Typfall A - E11 - Covid-19 | planned |
| B-E01 | Typfall B - E01 - Blododling_A, Typfall B - E01 - Blododling_B | planned |
| B-E02 | Typfall B - E02 - Sårodling | planned |
| B-E03 | Typfall B - E03 - Urinodling | planned |
| B-E04 | Typfall B - E04 - MRSA | planned |
| B-E05 | Typfall B - E05 - VRE | planned |
| B-E06 | Typfall B - E06 - Mikroskopi | planned |
| B-E07 | Typfall B - E07 - Resistens komplex | planned |
| C-E01 | Typfall C - E01 - Samtest | planned |

### Other object diagrams in the model

The model also holds the object diagrams below. Whether they are clinical scenarios of the guide, drafts or tests is to be decided: *Diabetes-diagnostik*, *Urinodling utan resistensbestämning*, *Typfall EBV ny*, *Typfall C-exempel ny*, *Typfall C -samtest update*, *Typfall C_test*, *Test - B-celler*, *Test - Hepatit*, *Test - Luftväg*, *Test - infektionsserologi*, *Test - sårodling* and *Test-Patientnära analys*.

### Support for a use case

A system supports a use case of this guide when it can exchange (produce or consume, depending on its role) the clinical scenarios that the use case requires. Which clinical scenarios each use case requires, and so what *support* means for each actor, is to be decided together with the scope of version 1.
