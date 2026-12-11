// Generated from the GLOO 4 XML in Inera's example 1.1.1 Virus-påvisning (Luftvägsblock).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3298132233/1.1.1+Virus-p+visning+Luftv+gsblock
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-1-1
InstanceOf: Bundle
Title: "Inera 1.1.1 Virus-påvisning (Luftvägsblock)"
Description: "Example 1.1.1 *Virus-påvisning (Luftvägsblock)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A, clinical scenario A-E03. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3298132233/1.1.1+Virus-p+visning+Luftv+gsblock"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:649a2a9f-fff4-58eb-835a-ce54810959c5"
* type = #document
* timestamp = "2018-04-16T16:00:00+02:00"
* entry[0].fullUrl = "urn:uuid:a39f3191-01dd-5a4f-92ed-73e3ef8a2da9"
* entry[0].resource = Inera1-1-1-Composition
* entry[1].fullUrl = "urn:uuid:0bbc6565-b505-522f-a398-6d4a4028cde0"
* entry[1].resource = Inera1-1-1-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:93b01409-759d-5413-ac6e-96b41940b07f"
* entry[2].resource = Inera1-1-1-Patient-1
* entry[3].fullUrl = "urn:uuid:ad8db861-dc59-5286-b4a2-0e5b21539403"
* entry[3].resource = Inera1-1-1-Organization-lab
* entry[4].fullUrl = "urn:uuid:546459f8-96f8-5be2-b054-20f96b655a02"
* entry[4].resource = Inera1-1-1-Organization-recipient
* entry[5].fullUrl = "urn:uuid:c5ba25cc-8a70-5245-b757-3f8814c4eef0"
* entry[5].resource = Inera1-1-1-Organization-requester
* entry[6].fullUrl = "urn:uuid:df2b8ebe-eddf-5b0a-973f-a2b841ef4b50"
* entry[6].resource = Inera1-1-1-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:4d8d851c-70dd-5d2c-bdf7-f276a53d68d1"
* entry[7].resource = Inera1-1-1-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:98b9822f-5c78-5c0a-82dd-04dbd73febf1"
* entry[8].resource = Inera1-1-1-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:cbe13e5d-f05e-5cc3-a2eb-b18fe7fda8c7"
* entry[9].resource = Inera1-1-1-Practitioner-author
* entry[10].fullUrl = "urn:uuid:bbe220af-2814-57f6-8d15-98c9c3e3724d"
* entry[10].resource = Inera1-1-1-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:53de6985-6ae8-5dda-b1e0-18bec025261a"
* entry[11].resource = Inera1-1-1-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:66d8f81a-9a6f-5de4-91fb-56139d73cbb0"
* entry[12].resource = Inera1-1-1-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:57014673-1a58-56a3-a4d9-9a69a6a2f383"
* entry[13].resource = Inera1-1-1-Specimen-1
* entry[14].fullUrl = "urn:uuid:ef6ae903-5b1c-54f9-92fe-0e42142a0646"
* entry[14].resource = Inera1-1-1-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:02a0210c-eb50-59dd-a05c-e01c7144d659"
* entry[15].resource = Inera1-1-1-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:47526634-166c-568c-a41b-5334f2877b71"
* entry[16].resource = Inera1-1-1-Observation-g1a3
* entry[17].fullUrl = "urn:uuid:abbe7f4c-1b46-54ce-a46d-be1fac606f65"
* entry[17].resource = Inera1-1-1-Observation-g1a4

Instance: Inera1-1-1-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "a39f3191-01dd-5a4f-92ed-73e3ef8a2da9"
* extension[informationRecipient].valueReference.reference = "urn:uuid:546459f8-96f8-5be2-b054-20f96b655a02"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:0bbc6565-b505-522f-a398-6d4a4028cde0"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-22"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:93b01409-759d-5413-ac6e-96b41940b07f"
* date = "2018-04-16T16:00:00+02:00"
* author[0].reference = "urn:uuid:bbe220af-2814-57f6-8d15-98c9c3e3724d"
* title = "Laboratoriesvar – Virus-påvisning (Luftvägsblock)"
* attester[0].mode = #legal
* attester[0].time = "2018-04-17T16:00:00+02:00"
* attester[0].party.reference = "urn:uuid:66d8f81a-9a6f-5de4-91fb-56139d73cbb0"
* section[0].title = "Luftvägsblock"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>Nf—Influensa A-RNA</td><td>påvisad</td></tr><tr><td>Nf—Influensa B-RNA</td><td>inte påvisad</td></tr><tr><td>Nf—RS-virus-RNA</td><td>inte påvisad</td></tr><tr><td>Nf—SARS-CoV 2-RNA</td><td>påvisad</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:ef6ae903-5b1c-54f9-92fe-0e42142a0646"
* section[0].entry[1].reference = "urn:uuid:02a0210c-eb50-59dd-a05c-e01c7144d659"
* section[0].entry[2].reference = "urn:uuid:47526634-166c-568c-a41b-5334f2877b71"
* section[0].entry[3].reference = "urn:uuid:abbe7f4c-1b46-54ce-a46d-be1fac606f65"

Instance: Inera1-1-1-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "0bbc6565-b505-522f-a398-6d4a4028cde0"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:a39f3191-01dd-5a4f-92ed-73e3ef8a2da9"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-22"
* identifier[1].value = "LAB-IDENTIFIER-22"
* basedOn[0].reference = "urn:uuid:98b9822f-5c78-5c0a-82dd-04dbd73febf1"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:93b01409-759d-5413-ac6e-96b41940b07f"
* issued = "2018-04-16T16:00:00+02:00"
* performer[0].reference = "urn:uuid:ad8db861-dc59-5286-b4a2-0e5b21539403"
* specimen[0].reference = "urn:uuid:57014673-1a58-56a3-a4d9-9a69a6a2f383"
* result[0].reference = "urn:uuid:ef6ae903-5b1c-54f9-92fe-0e42142a0646"
* result[1].reference = "urn:uuid:02a0210c-eb50-59dd-a05c-e01c7144d659"
* result[2].reference = "urn:uuid:47526634-166c-568c-a41b-5334f2877b71"
* result[3].reference = "urn:uuid:abbe7f4c-1b46-54ce-a46d-be1fac606f65"

Instance: Inera1-1-1-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "93b01409-759d-5413-ac6e-96b41940b07f"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-1-1-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "ad8db861-dc59-5286-b4a2-0e5b21539403"
* name = "Laboratoriemedicin Dalarna"
* telecom[0].system = #phone
* telecom[0].value = "023-123 456 789"

Instance: Inera1-1-1-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "546459f8-96f8-5be2-b054-20f96b655a02"
* name = "Ortopedisk avdelning, Dalarna"

Instance: Inera1-1-1-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "c5ba25cc-8a70-5245-b757-3f8814c4eef0"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Ortopedisk avdelning, Dalarna"

Instance: Inera1-1-1-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "df2b8ebe-eddf-5b0a-973f-a2b841ef4b50"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Lars Johansson"

Instance: Inera1-1-1-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "4d8d851c-70dd-5d2c-bdf7-f276a53d68d1"
* practitioner.reference = "urn:uuid:df2b8ebe-eddf-5b0a-973f-a2b841ef4b50"
* organization.reference = "urn:uuid:c5ba25cc-8a70-5245-b757-3f8814c4eef0"
* code[0].text = "Läkare"

Instance: Inera1-1-1-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "98b9822f-5c78-5c0a-82dd-04dbd73febf1"
* identifier[0].value = "RID-22"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:93b01409-759d-5413-ac6e-96b41940b07f"
* authoredOn = "2018-04-16T16:00:00+02:00"
* requester.reference = "urn:uuid:4d8d851c-70dd-5d2c-bdf7-f276a53d68d1"
* reasonCode[0].text = "Luftvägsinfektion?"

Instance: Inera1-1-1-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "cbe13e5d-f05e-5cc3-a2eb-b18fe7fda8c7"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera1-1-1-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "bbe220af-2814-57f6-8d15-98c9c3e3724d"
* practitioner.reference = "urn:uuid:cbe13e5d-f05e-5cc3-a2eb-b18fe7fda8c7"
* code[0].text = "Läkare"

Instance: Inera1-1-1-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "53de6985-6ae8-5dda-b1e0-18bec025261a"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera1-1-1-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "66d8f81a-9a6f-5de4-91fb-56139d73cbb0"
* practitioner.reference = "urn:uuid:53de6985-6ae8-5dda-b1e0-18bec025261a"
* code[0].text = "Läkare"

Instance: Inera1-1-1-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "57014673-1a58-56a3-a4d9-9a69a6a2f383"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #258500001
* type.text = "nasofarynxsekret"
* subject.reference = "urn:uuid:93b01409-759d-5413-ac6e-96b41940b07f"
* request[0].reference = "urn:uuid:98b9822f-5c78-5c0a-82dd-04dbd73febf1"
* collection.collectedDateTime = "2018-04-16T16:00:00+02:00"

Instance: Inera1-1-1-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "ef6ae903-5b1c-54f9-92fe-0e42142a0646"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-22"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU18055
* code.text = "Nf—Influensa A-RNA"
* subject.reference = "urn:uuid:93b01409-759d-5413-ac6e-96b41940b07f"
* effectiveDateTime = "2018-04-16T16:00:00+02:00"
* issued = "2018-04-16T20:30:00+02:00"
* performer[0].reference = "urn:uuid:ad8db861-dc59-5286-b4a2-0e5b21539403"
* specimen.reference = "urn:uuid:57014673-1a58-56a3-a4d9-9a69a6a2f383"
* basedOn[0].reference = "urn:uuid:98b9822f-5c78-5c0a-82dd-04dbd73febf1"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #258066000
* method.text = "PCR"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260373001
* valueCodeableConcept.text = "påvisad"

Instance: Inera1-1-1-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "02a0210c-eb50-59dd-a05c-e01c7144d659"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-22"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU18060
* code.text = "Nf—Influensa B-RNA"
* subject.reference = "urn:uuid:93b01409-759d-5413-ac6e-96b41940b07f"
* effectiveDateTime = "2018-04-16T16:00:00+02:00"
* issued = "2018-04-16T20:30:00+02:00"
* performer[0].reference = "urn:uuid:ad8db861-dc59-5286-b4a2-0e5b21539403"
* specimen.reference = "urn:uuid:57014673-1a58-56a3-a4d9-9a69a6a2f383"
* basedOn[0].reference = "urn:uuid:98b9822f-5c78-5c0a-82dd-04dbd73febf1"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #258066000
* method.text = "PCR"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260415000
* valueCodeableConcept.text = "inte påvisad"

Instance: Inera1-1-1-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "47526634-166c-568c-a41b-5334f2877b71"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-22"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU18074
* code.text = "Nf—RS-virus-RNA"
* subject.reference = "urn:uuid:93b01409-759d-5413-ac6e-96b41940b07f"
* effectiveDateTime = "2018-04-16T16:00:00+02:00"
* issued = "2018-04-16T20:30:00+02:00"
* performer[0].reference = "urn:uuid:ad8db861-dc59-5286-b4a2-0e5b21539403"
* specimen.reference = "urn:uuid:57014673-1a58-56a3-a4d9-9a69a6a2f383"
* basedOn[0].reference = "urn:uuid:98b9822f-5c78-5c0a-82dd-04dbd73febf1"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #258066000
* method.text = "PCR"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260415000
* valueCodeableConcept.text = "inte påvisad"

Instance: Inera1-1-1-Observation-g1a4
InstanceOf: SELabObservation
Usage: #inline
* id = "abbe7f4c-1b46-54ce-a46d-be1fac606f65"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-22"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU59105
* code.text = "Nf—SARS-CoV 2-RNA"
* subject.reference = "urn:uuid:93b01409-759d-5413-ac6e-96b41940b07f"
* effectiveDateTime = "2018-04-16T16:00:00+02:00"
* issued = "2018-04-16T20:30:00+02:00"
* performer[0].reference = "urn:uuid:ad8db861-dc59-5286-b4a2-0e5b21539403"
* specimen.reference = "urn:uuid:57014673-1a58-56a3-a4d9-9a69a6a2f383"
* basedOn[0].reference = "urn:uuid:98b9822f-5c78-5c0a-82dd-04dbd73febf1"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #258066000
* method.text = "PCR"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260373001
* valueCodeableConcept.text = "påvisad"
