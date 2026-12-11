// Generated from the GLOO 4 XML in Inera's example 1.2.1 Virusserologi (HIV).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354493100/1.2.1+Virusserologi+HIV
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-2-1
InstanceOf: Bundle
Title: "Inera 1.2.1 Virusserologi (HIV)"
Description: "Example 1.2.1 *Virusserologi (HIV)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A, clinical scenario A-E02. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354493100/1.2.1+Virusserologi+HIV"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:40b7f50d-dd3e-523d-9d48-3f7efd66a1b8"
* type = #document
* timestamp = "2018-12-12T08:40:00+01:00"
* entry[0].fullUrl = "urn:uuid:d7d80278-bd84-5171-ba4c-7209406642b0"
* entry[0].resource = Inera1-2-1-Composition
* entry[1].fullUrl = "urn:uuid:81e52c9d-0b89-5888-9bb4-f406e63243c3"
* entry[1].resource = Inera1-2-1-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:8f3b6dbc-3070-5332-9b03-585a7f4149fe"
* entry[2].resource = Inera1-2-1-Patient-1
* entry[3].fullUrl = "urn:uuid:32621bad-a252-54ef-b38d-2ee71c5bb5ed"
* entry[3].resource = Inera1-2-1-Organization-lab
* entry[4].fullUrl = "urn:uuid:e312d83f-740a-5e34-90ab-f26f936dd4c6"
* entry[4].resource = Inera1-2-1-Organization-recipient
* entry[5].fullUrl = "urn:uuid:ce6b6275-b261-5cce-abc2-b437cbfa5093"
* entry[5].resource = Inera1-2-1-Organization-requester
* entry[6].fullUrl = "urn:uuid:c9d2f1d2-42af-5af7-aa48-68accf32cd6d"
* entry[6].resource = Inera1-2-1-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:8b65d47d-8cd3-5f78-8d8f-3c685e154333"
* entry[7].resource = Inera1-2-1-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:ceaaa5c6-06b7-5437-84b8-5faa36f188c8"
* entry[8].resource = Inera1-2-1-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:97a851b2-6dd5-5885-8ee8-92e0cf8ec2c5"
* entry[9].resource = Inera1-2-1-Practitioner-author
* entry[10].fullUrl = "urn:uuid:3a97b59a-87d4-5987-b333-0598c2c597e3"
* entry[10].resource = Inera1-2-1-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:58ae3ad6-61ec-52df-baab-6e88b38c58fc"
* entry[11].resource = Inera1-2-1-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:0b7ad1b7-8857-5ea0-97dc-620ea8989c67"
* entry[12].resource = Inera1-2-1-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:d4e2ee4a-cd33-5f71-be90-4d7feca64c90"
* entry[13].resource = Inera1-2-1-Specimen-1
* entry[14].fullUrl = "urn:uuid:d6c0a1b8-c3b1-52fd-a6d0-2dd72912b98b"
* entry[14].resource = Inera1-2-1-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:c1e08d96-f772-546b-bd20-6d05eb32ca55"
* entry[15].resource = Inera1-2-1-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:2c038aed-d12b-5869-9183-8a6ce63a6bf3"
* entry[16].resource = Inera1-2-1-Observation-g1a3

Instance: Inera1-2-1-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "d7d80278-bd84-5171-ba4c-7209406642b0"
* extension[informationRecipient].valueReference.reference = "urn:uuid:e312d83f-740a-5e34-90ab-f26f936dd4c6"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:81e52c9d-0b89-5888-9bb4-f406e63243c3"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-1"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:8f3b6dbc-3070-5332-9b03-585a7f4149fe"
* date = "2018-12-12T08:40:00+01:00"
* author[0].reference = "urn:uuid:3a97b59a-87d4-5987-b333-0598c2c597e3"
* title = "Laboratoriesvar – Virusserologi (HIV)"
* attester[0].mode = #legal
* attester[0].time = "2018-12-13T08:40:00+01:00"
* attester[0].party.reference = "urn:uuid:0b7ad1b7-8857-5ea0-97dc-620ea8989c67"
* section[0].title = "Serologi"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Antikroppar mot HIV-1 har påvisats i screeningtest och bekräftats med konfirmationstest. Om detta är patientens första HIV-positiva prov ska ny provtagning och undersökning ske för att utesluta provförväxling.OBS ingår i smittskyddslagen.</p><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>P—HIV 1+2-ak+ag</td><td>positiv</td></tr><tr><td>P—HIV 1+2-ak, konfirm</td><td>positiv</td></tr><tr><td>P—HIV 1-ag p24</td><td>negativ</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:d6c0a1b8-c3b1-52fd-a6d0-2dd72912b98b"
* section[0].entry[1].reference = "urn:uuid:c1e08d96-f772-546b-bd20-6d05eb32ca55"
* section[0].entry[2].reference = "urn:uuid:2c038aed-d12b-5869-9183-8a6ce63a6bf3"

Instance: Inera1-2-1-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "81e52c9d-0b89-5888-9bb4-f406e63243c3"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:d7d80278-bd84-5171-ba4c-7209406642b0"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-1"
* identifier[1].value = "LAB-IDENTIFIER-1"
* basedOn[0].reference = "urn:uuid:ceaaa5c6-06b7-5437-84b8-5faa36f188c8"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:8f3b6dbc-3070-5332-9b03-585a7f4149fe"
* issued = "2018-12-12T08:40:00+01:00"
* performer[0].reference = "urn:uuid:32621bad-a252-54ef-b38d-2ee71c5bb5ed"
* specimen[0].reference = "urn:uuid:d4e2ee4a-cd33-5f71-be90-4d7feca64c90"
* result[0].reference = "urn:uuid:d6c0a1b8-c3b1-52fd-a6d0-2dd72912b98b"
* result[1].reference = "urn:uuid:c1e08d96-f772-546b-bd20-6d05eb32ca55"
* result[2].reference = "urn:uuid:2c038aed-d12b-5869-9183-8a6ce63a6bf3"

Instance: Inera1-2-1-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "8f3b6dbc-3070-5332-9b03-585a7f4149fe"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-2-1-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "32621bad-a252-54ef-b38d-2ee71c5bb5ed"
* name = "Laboratoriemedicin Halland"
* telecom[0].system = #phone
* telecom[0].value = "035-123 456 789"

Instance: Inera1-2-1-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "e312d83f-740a-5e34-90ab-f26f936dd4c6"
* name = "Infektionsavdelning, Halland"

Instance: Inera1-2-1-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "ce6b6275-b261-5cce-abc2-b437cbfa5093"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Infektionsavdelning, Halland"

Instance: Inera1-2-1-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "c9d2f1d2-42af-5af7-aa48-68accf32cd6d"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Anna Nilsson"

Instance: Inera1-2-1-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "8b65d47d-8cd3-5f78-8d8f-3c685e154333"
* practitioner.reference = "urn:uuid:c9d2f1d2-42af-5af7-aa48-68accf32cd6d"
* organization.reference = "urn:uuid:ce6b6275-b261-5cce-abc2-b437cbfa5093"
* code[0].text = "Läkare"

Instance: Inera1-2-1-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "ceaaa5c6-06b7-5437-84b8-5faa36f188c8"
* identifier[0].value = "RID-1"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:8f3b6dbc-3070-5332-9b03-585a7f4149fe"
* authoredOn = "2018-12-12T08:40:00+01:00"
* requester.reference = "urn:uuid:8b65d47d-8cd3-5f78-8d8f-3c685e154333"
* reasonCode[0].text = "HIV?"

Instance: Inera1-2-1-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "97a851b2-6dd5-5885-8ee8-92e0cf8ec2c5"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera1-2-1-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "3a97b59a-87d4-5987-b333-0598c2c597e3"
* practitioner.reference = "urn:uuid:97a851b2-6dd5-5885-8ee8-92e0cf8ec2c5"
* code[0].text = "Läkare"

Instance: Inera1-2-1-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "58ae3ad6-61ec-52df-baab-6e88b38c58fc"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera1-2-1-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "0b7ad1b7-8857-5ea0-97dc-620ea8989c67"
* practitioner.reference = "urn:uuid:58ae3ad6-61ec-52df-baab-6e88b38c58fc"
* code[0].text = "Läkare"

Instance: Inera1-2-1-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "d4e2ee4a-cd33-5f71-be90-4d7feca64c90"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119364003
* type.text = "serum"
* subject.reference = "urn:uuid:8f3b6dbc-3070-5332-9b03-585a7f4149fe"
* request[0].reference = "urn:uuid:ceaaa5c6-06b7-5437-84b8-5faa36f188c8"
* collection.collectedDateTime = "2018-12-12T08:40:00+01:00"

Instance: Inera1-2-1-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "d6c0a1b8-c3b1-52fd-a6d0-2dd72912b98b"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-1"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU19649
* code.text = "P—HIV 1+2-ak+ag"
* subject.reference = "urn:uuid:8f3b6dbc-3070-5332-9b03-585a7f4149fe"
* effectiveDateTime = "2018-12-12T08:40:00+01:00"
* issued = "2018-12-12T12:30:00+01:00"
* performer[0].reference = "urn:uuid:32621bad-a252-54ef-b38d-2ee71c5bb5ed"
* specimen.reference = "urn:uuid:d4e2ee4a-cd33-5f71-be90-4d7feca64c90"
* basedOn[0].reference = "urn:uuid:ceaaa5c6-06b7-5437-84b8-5faa36f188c8"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #70541000052100
* method.text = "kemiluminescens"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"

Instance: Inera1-2-1-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "c1e08d96-f772-546b-bd20-6d05eb32ca55"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-1"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU22092
* code.text = "P—HIV 1+2-ak, konfirm"
* subject.reference = "urn:uuid:8f3b6dbc-3070-5332-9b03-585a7f4149fe"
* effectiveDateTime = "2018-12-12T08:40:00+01:00"
* issued = "2018-12-12T12:30:00+01:00"
* performer[0].reference = "urn:uuid:32621bad-a252-54ef-b38d-2ee71c5bb5ed"
* specimen.reference = "urn:uuid:d4e2ee4a-cd33-5f71-be90-4d7feca64c90"
* basedOn[0].reference = "urn:uuid:ceaaa5c6-06b7-5437-84b8-5faa36f188c8"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #70541000052100
* method.text = "kemiluminescens"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"

Instance: Inera1-2-1-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "2c038aed-d12b-5869-9183-8a6ce63a6bf3"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-1"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12688
* code.text = "P—HIV 1-ag p24"
* subject.reference = "urn:uuid:8f3b6dbc-3070-5332-9b03-585a7f4149fe"
* effectiveDateTime = "2018-12-12T08:40:00+01:00"
* issued = "2018-12-12T12:30:00+01:00"
* performer[0].reference = "urn:uuid:32621bad-a252-54ef-b38d-2ee71c5bb5ed"
* specimen.reference = "urn:uuid:d4e2ee4a-cd33-5f71-be90-4d7feca64c90"
* basedOn[0].reference = "urn:uuid:ceaaa5c6-06b7-5437-84b8-5faa36f188c8"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #70541000052100
* method.text = "kemiluminescens"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"
