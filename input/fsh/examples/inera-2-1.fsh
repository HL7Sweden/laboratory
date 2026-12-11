// Generated from the GLOO 4 XML in Inera's example 2.1 Hematologi: differentialräkning av leukocyter.
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3515154454/2.1+Hematologi+differentialr+kning+av+leukocyter
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-2-1
InstanceOf: Bundle
Title: "Inera 2.1 Hematologi: differentialräkning av leukocyter"
Description: "Example 2.1 *Hematologi: differentialräkning av leukocyter* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3515154454/2.1+Hematologi+differentialr+kning+av+leukocyter"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:c4137325-b788-5bca-b7aa-3a9466529854"
* type = #document
* timestamp = "2018-03-03T08:30:00+01:00"
* entry[0].fullUrl = "urn:uuid:c184ad11-c98f-573f-be9f-814f57455089"
* entry[0].resource = Inera2-1-Composition
* entry[1].fullUrl = "urn:uuid:a31a5b35-2485-5760-aae8-fcfe15abc377"
* entry[1].resource = Inera2-1-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* entry[2].resource = Inera2-1-Patient-1
* entry[3].fullUrl = "urn:uuid:3c6ad536-6f75-5cf1-99eb-e042ef330c04"
* entry[3].resource = Inera2-1-Organization-lab
* entry[4].fullUrl = "urn:uuid:30ed8409-2d51-56b5-a81d-855650303edf"
* entry[4].resource = Inera2-1-Organization-recipient
* entry[5].fullUrl = "urn:uuid:74cc9889-dae4-5dc0-a53e-9aa67092c6a8"
* entry[5].resource = Inera2-1-Organization-requester
* entry[6].fullUrl = "urn:uuid:790319ca-cfbd-52ef-80cc-d2dee45c1277"
* entry[6].resource = Inera2-1-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:addc8873-3696-5105-beec-df08c50516ba"
* entry[7].resource = Inera2-1-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:87b10b3c-3683-52ab-a26f-d9e25da94c12"
* entry[8].resource = Inera2-1-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:f93ea5ad-5239-56b2-a943-955f04890133"
* entry[9].resource = Inera2-1-Practitioner-author
* entry[10].fullUrl = "urn:uuid:ab7a98b0-97ce-58f2-aa69-0d60e56eb0a8"
* entry[10].resource = Inera2-1-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:14e3641d-f746-5ad1-9fff-97b94ed18564"
* entry[11].resource = Inera2-1-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:1b4288a4-1fc6-5e01-926a-78aa077ad931"
* entry[12].resource = Inera2-1-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:6f7c4f66-6dc0-5b2e-b700-6de38313bb21"
* entry[13].resource = Inera2-1-Specimen-1
* entry[14].fullUrl = "urn:uuid:6fd6cf82-0ac1-56ad-ac93-c37fccacf475"
* entry[14].resource = Inera2-1-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:b5c81165-a603-5d6d-8434-a8777bfb8278"
* entry[15].resource = Inera2-1-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:80823cb4-4d0f-540e-a0bd-485442a03755"
* entry[16].resource = Inera2-1-Observation-g1a3
* entry[17].fullUrl = "urn:uuid:8c2f6450-a864-57f7-8ca1-dc635bce52eb"
* entry[17].resource = Inera2-1-Observation-g1a4
* entry[18].fullUrl = "urn:uuid:1b995381-ea4f-5dc9-86c9-9e254cd6c44a"
* entry[18].resource = Inera2-1-Observation-g1a5
* entry[19].fullUrl = "urn:uuid:e57f6812-9a9e-5b64-ba56-f261b6651dde"
* entry[19].resource = Inera2-1-Observation-g1a6
* entry[20].fullUrl = "urn:uuid:d3a2d64e-dff1-530b-9699-f9173f943764"
* entry[20].resource = Inera2-1-Observation-g2a1

Instance: Inera2-1-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "c184ad11-c98f-573f-be9f-814f57455089"
* extension[informationRecipient].valueReference.reference = "urn:uuid:30ed8409-2d51-56b5-a81d-855650303edf"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:a31a5b35-2485-5760-aae8-fcfe15abc377"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-16"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* date = "2018-03-03T08:30:00+01:00"
* author[0].reference = "urn:uuid:ab7a98b0-97ce-58f2-aa69-0d60e56eb0a8"
* title = "Laboratoriesvar – Hematologi: differentialräkning av leukocyter"
* attester[0].mode = #legal
* attester[0].time = "2018-03-04T08:30:00+01:00"
* attester[0].party.reference = "urn:uuid:1b4288a4-1fc6-5e01-926a-78aa077ad931"
* section[0].title = "Analyser"
* section[0].code.coding[0].system = "http://npu-terminology.org"
* section[0].code.coding[0].code = #NPU18156
* section[0].code.text = "B—Diff, maskinell"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>B—Neutrofila granulocyter</td><td>6,3 x10^9/L</td></tr><tr><td>B—Eosinofila granulocyter</td><td>0,3 x10^9/L</td></tr><tr><td>B—Basofila granulocyter</td><td>0,2 x10^9/L</td></tr><tr><td>B—Lymfocyter</td><td>5 x10^9/L</td></tr><tr><td>B—Monocyter</td><td>5 x10^9/L</td></tr><tr><td>B—Leukocyter</td><td>5 x10^9/L</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:6fd6cf82-0ac1-56ad-ac93-c37fccacf475"
* section[0].entry[1].reference = "urn:uuid:b5c81165-a603-5d6d-8434-a8777bfb8278"
* section[0].entry[2].reference = "urn:uuid:80823cb4-4d0f-540e-a0bd-485442a03755"
* section[0].entry[3].reference = "urn:uuid:8c2f6450-a864-57f7-8ca1-dc635bce52eb"
* section[0].entry[4].reference = "urn:uuid:1b995381-ea4f-5dc9-86c9-9e254cd6c44a"
* section[0].entry[5].reference = "urn:uuid:e57f6812-9a9e-5b64-ba56-f261b6651dde"
* section[1].title = "Patientnära analyser"
* section[1].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[1].text.status = #generated
* section[1].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>B—Hemoglobin (Hb)</td><td>125 g/L</td></tr></table></div>"
* section[1].entry[0].reference = "urn:uuid:d3a2d64e-dff1-530b-9699-f9173f943764"

Instance: Inera2-1-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "a31a5b35-2485-5760-aae8-fcfe15abc377"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:c184ad11-c98f-573f-be9f-814f57455089"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-16"
* identifier[1].value = "LAB-IDENTIFIER-16"
* basedOn[0].reference = "urn:uuid:87b10b3c-3683-52ab-a26f-d9e25da94c12"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* issued = "2018-03-03T08:30:00+01:00"
* performer[0].reference = "urn:uuid:3c6ad536-6f75-5cf1-99eb-e042ef330c04"
* specimen[0].reference = "urn:uuid:6f7c4f66-6dc0-5b2e-b700-6de38313bb21"
* result[0].reference = "urn:uuid:6fd6cf82-0ac1-56ad-ac93-c37fccacf475"
* result[1].reference = "urn:uuid:b5c81165-a603-5d6d-8434-a8777bfb8278"
* result[2].reference = "urn:uuid:80823cb4-4d0f-540e-a0bd-485442a03755"
* result[3].reference = "urn:uuid:8c2f6450-a864-57f7-8ca1-dc635bce52eb"
* result[4].reference = "urn:uuid:1b995381-ea4f-5dc9-86c9-9e254cd6c44a"
* result[5].reference = "urn:uuid:e57f6812-9a9e-5b64-ba56-f261b6651dde"
* result[6].reference = "urn:uuid:d3a2d64e-dff1-530b-9699-f9173f943764"

Instance: Inera2-1-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "e736de95-59a0-58dc-859f-0d777f712662"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera2-1-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "3c6ad536-6f75-5cf1-99eb-e042ef330c04"
* name = "Laboratoriemedicin Norrbotten"
* telecom[0].system = #phone
* telecom[0].value = "0920-123 456 789"

Instance: Inera2-1-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "30ed8409-2d51-56b5-a81d-855650303edf"
* name = "Hematologen, Norrbotten"

Instance: Inera2-1-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "74cc9889-dae4-5dc0-a53e-9aa67092c6a8"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Hematologen, Norrbotten"

Instance: Inera2-1-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "790319ca-cfbd-52ef-80cc-d2dee45c1277"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Anna Eriksson"

Instance: Inera2-1-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "addc8873-3696-5105-beec-df08c50516ba"
* practitioner.reference = "urn:uuid:790319ca-cfbd-52ef-80cc-d2dee45c1277"
* organization.reference = "urn:uuid:74cc9889-dae4-5dc0-a53e-9aa67092c6a8"
* code[0].text = "Läkare"

Instance: Inera2-1-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "87b10b3c-3683-52ab-a26f-d9e25da94c12"
* identifier[0].value = "RID-16"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* authoredOn = "2018-03-03T08:30:00+01:00"
* requester.reference = "urn:uuid:addc8873-3696-5105-beec-df08c50516ba"
* reasonCode[0].text = "Infektion?"

Instance: Inera2-1-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "f93ea5ad-5239-56b2-a943-955f04890133"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera2-1-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "ab7a98b0-97ce-58f2-aa69-0d60e56eb0a8"
* practitioner.reference = "urn:uuid:f93ea5ad-5239-56b2-a943-955f04890133"
* code[0].text = "Läkare"

Instance: Inera2-1-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "14e3641d-f746-5ad1-9fff-97b94ed18564"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera2-1-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "1b4288a4-1fc6-5e01-926a-78aa077ad931"
* practitioner.reference = "urn:uuid:14e3641d-f746-5ad1-9fff-97b94ed18564"
* code[0].text = "Läkare"

Instance: Inera2-1-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "6f7c4f66-6dc0-5b2e-b700-6de38313bb21"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119297000
* type.text = "blod"
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* request[0].reference = "urn:uuid:87b10b3c-3683-52ab-a26f-d9e25da94c12"
* collection.collectedDateTime = "2018-03-03T08:30:00+01:00"

Instance: Inera2-1-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "6fd6cf82-0ac1-56ad-ac93-c37fccacf475"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-16"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU02902
* code.text = "B—Neutrofila granulocyter"
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* effectiveDateTime = "2018-03-03T08:30:00+01:00"
* issued = "2018-03-03T10:05:00+01:00"
* performer[0].reference = "urn:uuid:3c6ad536-6f75-5cf1-99eb-e042ef330c04"
* specimen.reference = "urn:uuid:6f7c4f66-6dc0-5b2e-b700-6de38313bb21"
* basedOn[0].reference = "urn:uuid:87b10b3c-3683-52ab-a26f-d9e25da94c12"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #708058007
* method.text = "flödescytometri"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 6.3
* valueQuantity.unit = "x10^9/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"10*9/L"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* note[+].text = "Angivelse av kommentar som rör laboratorieanalysresultatet"
* referenceRange[0].text = "1,6-5,9"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-1-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "b5c81165-a603-5d6d-8434-a8777bfb8278"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-16"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU01933
* code.text = "B—Eosinofila granulocyter"
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* effectiveDateTime = "2018-03-03T08:30:00+01:00"
* issued = "2018-03-03T10:10:00+01:00"
* performer[0].reference = "urn:uuid:3c6ad536-6f75-5cf1-99eb-e042ef330c04"
* specimen.reference = "urn:uuid:6f7c4f66-6dc0-5b2e-b700-6de38313bb21"
* basedOn[0].reference = "urn:uuid:87b10b3c-3683-52ab-a26f-d9e25da94c12"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #708058007
* method.text = "flödescytometri"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 0.3
* valueQuantity.unit = "x10^9/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"10*9/L"
* referenceRange[0].high.value = 0.5
* referenceRange[0].high.unit = "x10^9/L"
* referenceRange[0].high.system = "http://unitsofmeasure.org"
* referenceRange[0].high.code = #"10*9/L"
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-1-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "80823cb4-4d0f-540e-a0bd-485442a03755"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-16"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU01349
* code.text = "B—Basofila granulocyter"
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* effectiveDateTime = "2018-03-03T08:30:00+01:00"
* issued = "2018-03-03T10:15:00+01:00"
* performer[0].reference = "urn:uuid:3c6ad536-6f75-5cf1-99eb-e042ef330c04"
* specimen.reference = "urn:uuid:6f7c4f66-6dc0-5b2e-b700-6de38313bb21"
* basedOn[0].reference = "urn:uuid:87b10b3c-3683-52ab-a26f-d9e25da94c12"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #708058007
* method.text = "flödescytometri"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 0.2
* valueQuantity.unit = "x10^9/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"10*9/L"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].high.value = 0.1
* referenceRange[0].high.unit = "x10^9/L"
* referenceRange[0].high.system = "http://unitsofmeasure.org"
* referenceRange[0].high.code = #"10*9/L"
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-1-Observation-g1a4
InstanceOf: SELabObservation
Usage: #inline
* id = "8c2f6450-a864-57f7-8ca1-dc635bce52eb"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-16"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU02636
* code.text = "B—Lymfocyter"
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* effectiveDateTime = "2018-03-03T08:30:00+01:00"
* issued = "2018-03-03T10:20:00+01:00"
* performer[0].reference = "urn:uuid:3c6ad536-6f75-5cf1-99eb-e042ef330c04"
* specimen.reference = "urn:uuid:6f7c4f66-6dc0-5b2e-b700-6de38313bb21"
* basedOn[0].reference = "urn:uuid:87b10b3c-3683-52ab-a26f-d9e25da94c12"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #708058007
* method.text = "flödescytometri"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 5
* valueQuantity.unit = "x10^9/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"10*9/L"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].text = "1,1-3,5"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-1-Observation-g1a5
InstanceOf: SELabObservation
Usage: #inline
* id = "1b995381-ea4f-5dc9-86c9-9e254cd6c44a"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-16"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU02840
* code.text = "B—Monocyter"
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* effectiveDateTime = "2018-03-03T08:30:00+01:00"
* issued = "2018-03-03T10:25:00+01:00"
* performer[0].reference = "urn:uuid:3c6ad536-6f75-5cf1-99eb-e042ef330c04"
* specimen.reference = "urn:uuid:6f7c4f66-6dc0-5b2e-b700-6de38313bb21"
* basedOn[0].reference = "urn:uuid:87b10b3c-3683-52ab-a26f-d9e25da94c12"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #708058007
* method.text = "flödescytometri"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 5
* valueQuantity.unit = "x10^9/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"10*9/L"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].text = "0,2-0,8"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-1-Observation-g1a6
InstanceOf: SELabObservation
Usage: #inline
* id = "e57f6812-9a9e-5b64-ba56-f261b6651dde"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-16"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU02593
* code.text = "B—Leukocyter"
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* effectiveDateTime = "2018-03-03T08:30:00+01:00"
* issued = "2018-03-03T10:25:00+01:00"
* performer[0].reference = "urn:uuid:3c6ad536-6f75-5cf1-99eb-e042ef330c04"
* specimen.reference = "urn:uuid:6f7c4f66-6dc0-5b2e-b700-6de38313bb21"
* basedOn[0].reference = "urn:uuid:87b10b3c-3683-52ab-a26f-d9e25da94c12"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #708058007
* method.text = "flödescytometri"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 5
* valueQuantity.unit = "x10^9/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"10*9/L"
* referenceRange[0].text = "3,5-8,8"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-1-Observation-g2a1
InstanceOf: SELabObservation
Usage: #inline
* id = "d3a2d64e-dff1-530b-9699-f9173f943764"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-16"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU28309
* code.text = "B—Hemoglobin (Hb)"
* subject.reference = "urn:uuid:e736de95-59a0-58dc-859f-0d777f712662"
* effectiveDateTime = "2018-03-03T08:30:00+01:00"
* issued = "2018-03-03T10:05:00+01:00"
* performer[0].reference = "urn:uuid:3c6ad536-6f75-5cf1-99eb-e042ef330c04"
* specimen.reference = "urn:uuid:6f7c4f66-6dc0-5b2e-b700-6de38313bb21"
* basedOn[0].reference = "urn:uuid:87b10b3c-3683-52ab-a26f-d9e25da94c12"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #65831000052108
* method.text = "patientnära analys"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 125
* valueQuantity.unit = "g/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #g/L
* referenceRange[0].text = "117-153"
* referenceRange[0].appliesTo[0].text = "vuxna"
