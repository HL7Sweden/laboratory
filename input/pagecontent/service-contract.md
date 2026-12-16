This page describes the service contract GetLaboratoryOrderOutcome (GLOO) 4.2 as FHIR logical models, at the level of detail of the XML schema. The [GLOO 4 information model](information-model.html) says *what* a Swedish laboratory report holds. The service contract says *how* it is exchanged today: the elements of the message, their data types and cardinalities, and the field rules for each element.

The models are a source for the guide, in the same way as the information model. They make it possible to see, element by element, where the information in a laboratory report of today goes in the profiles of this guide. This guide does not describe the service contract, and it does not replace it.

### Logical models

| Model | Content |
|---|---|
| [GetLaboratoryOrderOutcome 4.2: laboratoryOrderOutcome](StructureDefinition-Gloo4TkLaboratoryOrderOutcome.html) | One laboratory report in the response: `header` (access control, record, author and signature) and `body` (the report, the referral, the groups of analyses, the analyses, specimens and results, the receiving unit, the signature and the contact information). |
| [GetLaboratoryOrderOutcome 4.2: request](StructureDefinition-Gloo4TkGetLaboratoryOrderOutcome.html) | The search parameters of the request: patient, care unit, care giver, date period, source system, specimen and referral identifiers. |

The complex data types of the service contract are logical models of their own:

| Data type | Content |
|---|---|
| [IIType](StructureDefinition-Gloo4TkIIType.html) | Identifier: `root` (OID) and `extension`. |
| [CVType](StructureDefinition-Gloo4TkCVType.html) | Coded value: `code`, `codeSystem`, `codeSystemName`, `codeSystemVersion`, `displayName` and `originalText`, with rule 4.1 of the TKB as an invariant. |
| [PQType](StructureDefinition-Gloo4TkPQType.html) | Physical quantity: `value` and `unit`. |
| [PQIntervalType](StructureDefinition-Gloo4TkPQIntervalType.html) | Interval of physical quantities: `low`, `lowClosed`, `high`, `highClosed` and `unit`. |
| [TimePeriodType](StructureDefinition-Gloo4TkTimePeriodType.html) | Period of time stamps: `start` and `end`. |
| [DatePeriodType](StructureDefinition-Gloo4TkDatePeriodType.html) | Period of dates: `start` and `end`. |
| [AnyValueType](StructureDefinition-Gloo4TkAnyValueType.html) | The value of a result: one and only one of `cv`, `pq`, `intervalPQ` and `st`. |

### Sources

Both sources are in the release 4.2.3 of the service domain [riv.clinicalprocess.healthcond.actoutcome](https://bitbucket.org/rivta-domains/riv.clinicalprocess.healthcond.actoutcome/src/4.2.3/):

- **The XML schemas** give the elements, their order, nesting, data types and cardinalities: `clinicalprocess_healthcond_actoutcome_4.2.xsd`, with the extensions in `_4.1_ext.xsd` and `_4.2_ext.xsd`, and `GetLaboratoryOrderOutcomeResponder_4.2.xsd`.
- **The service contract description** ([TKB 4.2.3](https://bitbucket.org/rivta-domains/riv.clinicalprocess.healthcond.actoutcome/raw/4.2.3/docs/TKB_clinicalprocess_healthcond_actoutcome.docx)) gives the field rules of GetLaboratoryOrderOutcome (the description and cardinality of each element), the rules (regler) that apply to them, the descriptions of the data types and the mapping table between the XML schema and the information model.

### How the models are made

The models are generated from the sources, and are not edited by hand.

- The elements are nested as in the XML schema, and keep the names of the schema. The exceptions are `id` and `extension`, which are called `identifier` and `extensionValue` in the models, since they would collide with `Element.id` and `Element.extension`. The short description of each element gives the name and type in the schema.
- The definitions are the descriptions in the field rules of the TKB, in Swedish. The rules that apply to an element are in its comment.
- Where the field rules give a stricter cardinality than the XML schema (for example `accountableCareUnit`, 1..1 in the field rules and 0..1 in the schema), the models have the cardinality of the field rules, and the comment gives that of the schema. Elements that the field rules say are not to be used (`lockTime`, `signature/orgUnit`) are 0..0.
- The simple types are FHIR primitives: `TimeStampType` (YYYYMMDDhhmmss) is `dateTime`, `DateType` (YYYYMMDD) is `date`, and `UUIDType` and `DecimalPrimitiveType` (a decimal with `.` or `,`) are `string`.
- `analysis/result/related`, the further analyses that a result leads to (for example susceptibility testing of a finding in a culture), refers back to `analysis`.
- The extension points of the schema (`xs:any`) are left out.
- The rules that can be checked on one element are invariants: rule 3.1 (a group with more than one analysis has a name or a code), rule 4.1 (CVType), and the rules that one and only one value, and at least one of the limits of an interval, is given.

### Mappings

The model of the response has two mappings, shown under *Mappings* on its page:

- **GLOO 4 information model** (`gloo4-tk-gloo4`): the class and attribute of the information model that each element corresponds to, from the mapping table in the TKB.
- **Profiles of this guide** (`gloo4-tk-selab`): the proposed FHIR element, from the page [Mapping from GLOO](mapping.html). Like that page, it is a draft for discussion, and the questions it raises are tracked as issues on GitHub.
