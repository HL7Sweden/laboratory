This page lists the **clinical scenarios** that the guide has to be able to express: concrete laboratory reports, each of which is to be expressed as a FHIR example that conforms to the profiles of this guide. The [use cases](use-cases.html) say in which context a report is exchanged. The clinical scenarios say what the report contains.

For version 1, the clinical scenarios are those of the GLOO 4 information model. The model holds them as object diagrams, grouped by *typfall*. Inera's application guidance (*Tillämpningsanvisning för laboratoriemedicin*) calls the same groups *visningsformat* (display formats).

> **Status.** The examples of Inera's application guidance have FHIR examples, see [Examples from Inera's application guidance](#examples-from-ineras-application-guidance) below. They are a first conversion for review: the mapping they follow is a draft, and the open questions are in the [mapping issues on GitHub](https://github.com/HL7Sweden/laboratory/issues?q=is%3Aissue+label%3Amappning).

### Display formats (typfall)

| Typfall | Description |
|---|---|
| A | The majority of laboratory reports. The central parts are analysis (analys), analysis group (analysgrupp), result (analysresultat), specimen (prov) and reference interval (referensintervall). |
| B | Cultures with susceptibility testing: culture or presence of a microorganism, no growth, finding, concentration, susceptibility as SIR and as MIC. |
| C | Analyses tested together (samtest), for example antibody tests against an agent in two specimens. According to the application guidance, format C is not yet supported in NPÖ and 1177 journal. |

### Clinical scenarios of version 1

The identifiers in the first column are those of this guide. The names are those of the object diagrams in the GLOO 4 information model. A FHIR example marked *proposal* is the Inera example whose name matches the object diagram; that the two are the same scenario is to be confirmed.

| Id | Object diagram in GLOO 4 | FHIR example |
|---|---|---|
| A-E01 | Typfall A - E01 - Hepatit B | [inera-1-2-2](Bundle-inera-1-2-2.html) (proposal) |
| A-E02 | Typfall A - E02 - HIV | [inera-1-2-1](Bundle-inera-1-2-1.html) (proposal) |
| A-E03 | Typfall A - E03 - Luftvägsvirus | [inera-1-1-1](Bundle-inera-1-1-1.html) (proposal) |
| A-E04 | Typfall A - E04 - HPV typning | [inera-1-1-3](Bundle-inera-1-1-3.html) (proposal) |
| A-E05 | Typfall A - E05 - ANA | [inera-4-1](Bundle-inera-4-1.html) (proposal) |
| A-E06 | Typfall A - E06 - B-Celler | planned |
| A-E07 | Typfall A - E07 - Csv-Proteinfraktioner | [inera-2-2](Bundle-inera-2-2.html) (proposal) |
| A-E08 | Typfall A - E08 - U-amfetaminer | [inera-3-1](Bundle-inera-3-1.html) (proposal) |
| A-E09 | Typfall A - E09 - Antikropp_kvant | planned |
| A-E10 | Typfall A - E10 - Molekylär_kvant | [inera-1-1-2](Bundle-inera-1-1-2.html) (proposal) |
| A-E11 | Typfall A - E11 - Covid-19 | planned |
| B-E01 | Typfall B - E01 - Blododling_A, Typfall B - E01 - Blododling_B | [inera-1-3-5](Bundle-inera-1-3-5.html), [inera-1-3-6](Bundle-inera-1-3-6.html) (proposal) |
| B-E02 | Typfall B - E02 - Sårodling | [inera-1-3-2](Bundle-inera-1-3-2.html) (proposal) |
| B-E03 | Typfall B - E03 - Urinodling | [inera-1-3-3](Bundle-inera-1-3-3.html) (proposal) |
| B-E04 | Typfall B - E04 - MRSA | [inera-1-3-7](Bundle-inera-1-3-7.html) (proposal) |
| B-E05 | Typfall B - E05 - VRE | [inera-1-3-8](Bundle-inera-1-3-8.html) (proposal) |
| B-E06 | Typfall B - E06 - Mikroskopi | planned |
| B-E07 | Typfall B - E07 - Resistens komplex | planned |
| C-E01 | Typfall C - E01 - Samtest | [inera-1-2-5](Bundle-inera-1-2-5.html) (proposal) |

### Other object diagrams in the model

The model also holds the object diagrams below. Whether they are clinical scenarios of the guide, drafts or tests is to be decided: *Diabetes-diagnostik*, *Urinodling utan resistensbestämning*, *Typfall EBV ny*, *Typfall C-exempel ny*, *Typfall C -samtest update*, *Typfall C_test*, *Test - B-celler*, *Test - Hepatit*, *Test - Luftväg*, *Test - infektionsserologi*, *Test - sårodling* and *Test-Patientnära analys*.

### Examples from Inera's application guidance

Inera's *Tillämpningsanvisning för laboratoriemedicin* (version 5.0, 2024-12-18) has one example per type of laboratory report, each with the GLOO 4 XML of the report (the response of the service contract GetLaboratoryOrderOutcome). Each example is converted into a FHIR document (SE Lab Bundle). The codes (NPU, SNOMED CT) and the values are those of the XML. The column *Scenario* gives the clinical scenario above whose name matches.

| Inera | Example | Format | Scenario | FHIR example |
|---|---|---|---|---|
| [1.1.1](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3298132233/1.1.1+Virus-p+visning+Luftv+gsblock) | Virus-påvisning (Luftvägsblock) | A | A-E03 | [inera-1-1-1](Bundle-inera-1-1-1.html) |
| [1.1.2](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3310813324/1.1.2+Virus-kvantifiering+Adenovirus+och+Hepatit+C) | Virus-kvantifiering (Adenovirus och Hepatit C) | A | A-E10 | [inera-1-1-2](Bundle-inera-1-1-2.html) |
| [1.1.3](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3311239212/1.1.3+Typning+sekvensering+HPV) | Typning/sekvensering (HPV) | A | A-E04 | [inera-1-1-3](Bundle-inera-1-1-3.html) |
| [1.2.1](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354493100/1.2.1+Virusserologi+HIV) | Virusserologi (HIV) | A | A-E02 | [inera-1-2-1](Bundle-inera-1-2-1.html) |
| [1.2.2](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3311140935/1.2.2+Virusserologi+Hepatit+B) | Virusserologi (Hepatit B) | A | A-E01 | [inera-1-2-2](Bundle-inera-1-2-2.html) |
| [1.2.3](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354329266/1.2.3+Virusserologi+CMV+EBV+M+sslingsvirus) | Virusserologi (CMV, EBV, Mässlingsvirus) | A | – | [inera-1-2-3](Bundle-inera-1-2-3.html) |
| [1.2.4](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354198212/1.2.4+Infektionsserologi+VZV+HSV+Borrelia) | Infektionsserologi (VZV, HSV, Borrelia) | A | – | [inera-1-2-4](Bundle-inera-1-2-4.html) |
| [1.2.5](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3352068273/1.2.5+Samtest+Intratekala+antikroppar) | Samtest (Intratekala antikroppar) | C | C-E01 | [inera-1-2-5](Bundle-inera-1-2-5.html) |
| [1.3.1](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3269886304/1.3.1+S+rodling+med+resistensbest+mning-+2+fynd+SIR+MIC) | Sårodling med resistensbestämning- 2 fynd (SIR & MIC) | B | – | [inera-1-3-1](Bundle-inera-1-3-1.html) |
| [1.3.2](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354624412/1.3.2+S+rodling+med+resistensbest+mning+SIR+MIC) | Sårodling med resistensbestämning (SIR & MIC) | B | B-E02 | [inera-1-3-2](Bundle-inera-1-3-2.html) |
| [1.3.3](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354624510/1.3.3+Urinodling+kvantitativ+och+resistensbest+mning+SIR) | Urinodling: kvantitativ och resistensbestämning (SIR) | B | B-E03 | [inera-1-3-3](Bundle-inera-1-3-3.html) |
| [1.3.4](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354690082/1.3.4+Urinodling+utan+resistensbest+mning) | Urinodling utan resistensbestämning | B | – | [inera-1-3-4](Bundle-inera-1-3-4.html) |
| [1.3.5](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354100167/1.3.5+Blododling+med+resistensbest+mning+SIR+MIC) | Blododling med resistensbestämning (SIR & MIC) | B | B-E01 | [inera-1-3-5](Bundle-inera-1-3-5.html) |
| [1.3.6](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3524460703/1.3.6+Blododling+utan+resistensbest+mning+prelimin+rt+svar) | Blododling utan resistensbestämning (preliminärt svar) | B | B-E01 | [inera-1-3-6](Bundle-inera-1-3-6.html) |
| [1.3.7](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354100182/1.3.7+MRSA-screening+odling+och+resistensbest+mning+SIR) | MRSA-screening, odling och resistensbestämning (SIR) | B | B-E04 | [inera-1-3-7](Bundle-inera-1-3-7.html) |
| [1.3.8](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3356164155/1.3.8+VRE-screening+odling+och+resistensbest+mning+SIR+MIC) | VRE-screening, odling och resistensbestämning (SIR & MIC) | B | B-E05 | [inera-1-3-8](Bundle-inera-1-3-8.html) |
| [1.3.9](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3356131415/1.3.9+Mykobakterier+mikroskopi+odling+och+resistensbest+mning+SIR) | Mykobakterier, mikroskopi, odling och resistensbestämning (SIR) | B | – | [inera-1-3-9](Bundle-inera-1-3-9.html) |
| [2.1](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3515154454/2.1+Hematologi+differentialr+kning+av+leukocyter) | Hematologi: differentialräkning av leukocyter | A | – | [inera-2-1](Bundle-inera-2-1.html) |
| [2.2](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3515056185/2.2+Proteinanalyser+proteinfraktioner) | Proteinanalyser: proteinfraktioner | A | A-E07 | [inera-2-2](Bundle-inera-2-2.html) |
| [2.3](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3514957908/2.3+Patientn+ra+analyser+inom+klinisk+kemi) | Patientnära analyser inom klinisk kemi | A | – | [inera-2-3](Bundle-inera-2-3.html) |
| [2.4](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3537863486/2.4+Diabetesdiagnostik) | Diabetesdiagnostik | A | – | [inera-2-4](Bundle-inera-2-4.html) |
| [3.1](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3515187334/3.1+Droger+screening+och+verifiering+av+amfetaminer) | Droger: screening och verifiering av amfetaminer | A | A-E08 | [inera-3-1](Bundle-inera-3-1.html) |
| [4.1](https://inera.atlassian.net/wiki/spaces/OITOF/pages/3501392417/4.1+ANA-diagnostik+ANA-IF+och+ANA+specificiteter) | ANA-diagnostik: ANA-IF och ANA specificiteter | A | A-E05 | [inera-4-1](Bundle-inera-4-1.html) |

The conversion follows the draft in [Mapping from GLOO](mapping.html). Where the draft has no proposal, or the XML has information that the information model does not have, the examples make a choice so that they validate. These choices are not decisions. Each is listed as a question in the mapping issue of its part of the report:

- The patient is not in the XML (it is a parameter of the request), so all examples use the test patient Tolvan Tolvansson, 19121212-1212.
- The XML has no performing laboratory. The examples use an Organization built from the contact information (Kontaktinformation) as `DiagnosticReport.performer` and `Observation.performer`, which EU Lab requires.
- The author and the signature of the record header become `Composition.author` and `Composition.attester`. Where the header has no author, the laboratory is the author.
- The time of the record becomes `Bundle.timestamp`, `Composition.date` and `DiagnosticReport.issued`. The time of sampling becomes `Observation.effectiveDateTime`, and the time of the analysis `Observation.issued`. GLOO times have no time zone; the examples use Swedish time.
- A further analysis (*related* in the XML, for example a susceptibility test of a finding) is an Observation in `hasMember` of the Observation that it belongs to. An analysis with more than one result is an Observation with one Observation per result in `hasMember`.
- The Swedish display name of a code is in `CodeableConcept.text`, and SNOMED CT codes have the Swedish edition as `version`.
- An open interval as a value (`>250`) is a `valueQuantity` with `comparator`. An open reference interval has EU Lab's comparator extension. Units that are UCUM, or have an obvious UCUM code, get one; *kE/L* and *AU/mL* do not.
- Identifier roots that are not OIDs (`LOAD-MOCKS`, `LAB-IDENTIFIER` in the test data) cannot be a `system`, so those identifiers have none.

### Support for a use case

A system supports a use case of this guide when it can exchange (produce or consume, depending on its role) the clinical scenarios that the use case requires. Which clinical scenarios each use case requires, and so what *support* means for each actor, is to be decided together with the scope of version 1.
