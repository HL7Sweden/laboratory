// Generated from the GLOO 4 XML in Inera's example 1.2.2 Virusserologi (Hepatit B).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3311140935/1.2.2+Virusserologi+Hepatit+B
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-2-2
InstanceOf: Bundle
Title: "Inera 1.2.2 Virusserologi (Hepatit B)"
Description: "Example 1.2.2 *Virusserologi (Hepatit B)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A, clinical scenario A-E01. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3311140935/1.2.2+Virusserologi+Hepatit+B"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:0103a1da-e217-501c-8ff5-7789395a44b9"
* type = #document
* timestamp = "2023-02-18T15:13:00+01:00"
* entry[0].fullUrl = "urn:uuid:db50ceff-c8c1-51c7-9729-8150bc4add70"
* entry[0].resource = Inera1-2-2-Composition
* entry[1].fullUrl = "urn:uuid:3cf5761f-adb7-59a8-bd91-47d8caa2445a"
* entry[1].resource = Inera1-2-2-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:ab4181f3-de3b-5127-a1ea-e8019d864a33"
* entry[2].resource = Inera1-2-2-Patient-1
* entry[3].fullUrl = "urn:uuid:bbcb21cc-3054-5baf-b818-145769d67f3a"
* entry[3].resource = Inera1-2-2-Organization-lab
* entry[4].fullUrl = "urn:uuid:6f5ae14f-d8ee-5c73-a4e2-3ff0a830b524"
* entry[4].resource = Inera1-2-2-Organization-recipient
* entry[5].fullUrl = "urn:uuid:5073643e-d00d-5f09-89f7-2e5fa08198ca"
* entry[5].resource = Inera1-2-2-Organization-requester
* entry[6].fullUrl = "urn:uuid:f3db73d1-ab6b-5b0a-9934-6c1ff7fe1247"
* entry[6].resource = Inera1-2-2-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:42db190d-8469-53fe-8f12-f52691258daf"
* entry[7].resource = Inera1-2-2-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:b8645af3-f9f4-5937-8b1c-e1cdab82fb5a"
* entry[8].resource = Inera1-2-2-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:0bace8be-22cc-52d0-b8d5-3e985f3468a1"
* entry[9].resource = Inera1-2-2-Practitioner-author
* entry[10].fullUrl = "urn:uuid:1d0cf8e9-8d97-5159-93c0-3dfbe3be3368"
* entry[10].resource = Inera1-2-2-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:cdc65bbf-293b-5b4c-bc79-e0418843c388"
* entry[11].resource = Inera1-2-2-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:ab5c6423-cf90-57c3-843a-f45cf947afe7"
* entry[12].resource = Inera1-2-2-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:ca27f57f-960e-5f7b-ab52-65d328b04f07"
* entry[13].resource = Inera1-2-2-Specimen-1
* entry[14].fullUrl = "urn:uuid:b5d01041-5a1f-574a-9b8f-beaa71a066c2"
* entry[14].resource = Inera1-2-2-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:5bbd4bac-e03b-546e-8ff2-77ea3d66f6eb"
* entry[15].resource = Inera1-2-2-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:7065b95a-83e7-5334-b31c-375e39fca69a"
* entry[16].resource = Inera1-2-2-Observation-g1a3

Instance: Inera1-2-2-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "db50ceff-c8c1-51c7-9729-8150bc4add70"
* extension[informationRecipient].valueReference.reference = "urn:uuid:6f5ae14f-d8ee-5c73-a4e2-3ff0a830b524"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:3cf5761f-adb7-59a8-bd91-47d8caa2445a"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-2"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:ab4181f3-de3b-5127-a1ea-e8019d864a33"
* date = "2023-02-18T15:13:00+01:00"
* author[0].reference = "urn:uuid:1d0cf8e9-8d97-5159-93c0-3dfbe3be3368"
* title = "Laboratoriesvar – Virusserologi (Hepatit B)"
* attester[0].mode = #legal
* attester[0].time = "2023-02-18T15:13:00+01:00"
* attester[0].party.reference = "urn:uuid:ab5c6423-cf90-57c3-843a-f45cf947afe7"
* section[0].title = "HEPATIT B"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Genomgången hepatit B</p><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>P—Hepatit B, HBs-ag</td><td>negativ</td></tr><tr><td>P—Hepatit B, HBc-ak</td><td>positiv</td></tr><tr><td>P—Hepatit B, HBs-ak</td><td>positiv</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:b5d01041-5a1f-574a-9b8f-beaa71a066c2"
* section[0].entry[1].reference = "urn:uuid:5bbd4bac-e03b-546e-8ff2-77ea3d66f6eb"
* section[0].entry[2].reference = "urn:uuid:7065b95a-83e7-5334-b31c-375e39fca69a"

Instance: Inera1-2-2-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "3cf5761f-adb7-59a8-bd91-47d8caa2445a"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:db50ceff-c8c1-51c7-9729-8150bc4add70"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-2"
* identifier[1].value = "LAB-IDENTIFIER-1"
* basedOn[0].reference = "urn:uuid:b8645af3-f9f4-5937-8b1c-e1cdab82fb5a"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:ab4181f3-de3b-5127-a1ea-e8019d864a33"
* issued = "2023-02-18T15:13:00+01:00"
* performer[0].reference = "urn:uuid:bbcb21cc-3054-5baf-b818-145769d67f3a"
* specimen[0].reference = "urn:uuid:ca27f57f-960e-5f7b-ab52-65d328b04f07"
* result[0].reference = "urn:uuid:b5d01041-5a1f-574a-9b8f-beaa71a066c2"
* result[1].reference = "urn:uuid:5bbd4bac-e03b-546e-8ff2-77ea3d66f6eb"
* result[2].reference = "urn:uuid:7065b95a-83e7-5334-b31c-375e39fca69a"

Instance: Inera1-2-2-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "ab4181f3-de3b-5127-a1ea-e8019d864a33"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-2-2-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "bbcb21cc-3054-5baf-b818-145769d67f3a"
* name = "Laboratoriemedicin Jönköping"
* telecom[0].system = #phone
* telecom[0].value = "036-123 456 789"

Instance: Inera1-2-2-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "6f5ae14f-d8ee-5c73-a4e2-3ff0a830b524"
* name = "Medicinsk avdelning, Jönköping"

Instance: Inera1-2-2-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "5073643e-d00d-5f09-89f7-2e5fa08198ca"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Medicinsk avdelning, Jönköping"

Instance: Inera1-2-2-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "f3db73d1-ab6b-5b0a-9934-6c1ff7fe1247"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Sara Eriksson"

Instance: Inera1-2-2-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "42db190d-8469-53fe-8f12-f52691258daf"
* practitioner.reference = "urn:uuid:f3db73d1-ab6b-5b0a-9934-6c1ff7fe1247"
* organization.reference = "urn:uuid:5073643e-d00d-5f09-89f7-2e5fa08198ca"
* code[0].text = "Läkare"

Instance: Inera1-2-2-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "b8645af3-f9f4-5937-8b1c-e1cdab82fb5a"
* identifier[0].value = "RID-1"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:ab4181f3-de3b-5127-a1ea-e8019d864a33"
* authoredOn = "2022-01-04T00:00:00+01:00"
* requester.reference = "urn:uuid:42db190d-8469-53fe-8f12-f52691258daf"
* reasonCode[0].text = "Hepatit B?"

Instance: Inera1-2-2-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "0bace8be-22cc-52d0-b8d5-3e985f3468a1"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera1-2-2-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "1d0cf8e9-8d97-5159-93c0-3dfbe3be3368"
* practitioner.reference = "urn:uuid:0bace8be-22cc-52d0-b8d5-3e985f3468a1"
* code[0].text = "Läkare"

Instance: Inera1-2-2-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "cdc65bbf-293b-5b4c-bc79-e0418843c388"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera1-2-2-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "ab5c6423-cf90-57c3-843a-f45cf947afe7"
* practitioner.reference = "urn:uuid:cdc65bbf-293b-5b4c-bc79-e0418843c388"
* code[0].text = "Läkare"

Instance: Inera1-2-2-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "ca27f57f-960e-5f7b-ab52-65d328b04f07"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119364003
* type.text = "serum"
* subject.reference = "urn:uuid:ab4181f3-de3b-5127-a1ea-e8019d864a33"
* request[0].reference = "urn:uuid:b8645af3-f9f4-5937-8b1c-e1cdab82fb5a"
* collection.collectedDateTime = "2023-02-18T15:13:00+01:00"

Instance: Inera1-2-2-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "b5d01041-5a1f-574a-9b8f-beaa71a066c2"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-2"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU02349
* code.text = "P—Hepatit B, HBs-ag"
* subject.reference = "urn:uuid:ab4181f3-de3b-5127-a1ea-e8019d864a33"
* effectiveDateTime = "2023-02-18T15:13:00+01:00"
* issued = "2023-02-18T16:13:00+01:00"
* performer[0].reference = "urn:uuid:bbcb21cc-3054-5baf-b818-145769d67f3a"
* specimen.reference = "urn:uuid:ca27f57f-960e-5f7b-ab52-65d328b04f07"
* basedOn[0].reference = "urn:uuid:b8645af3-f9f4-5937-8b1c-e1cdab82fb5a"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera1-2-2-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "5bbd4bac-e03b-546e-8ff2-77ea3d66f6eb"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-2"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU02346
* code.text = "P—Hepatit B, HBc-ak"
* subject.reference = "urn:uuid:ab4181f3-de3b-5127-a1ea-e8019d864a33"
* effectiveDateTime = "2023-02-18T15:13:00+01:00"
* issued = "2023-02-18T16:13:00+01:00"
* performer[0].reference = "urn:uuid:bbcb21cc-3054-5baf-b818-145769d67f3a"
* specimen.reference = "urn:uuid:ca27f57f-960e-5f7b-ab52-65d328b04f07"
* basedOn[0].reference = "urn:uuid:b8645af3-f9f4-5937-8b1c-e1cdab82fb5a"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"

Instance: Inera1-2-2-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "7065b95a-83e7-5334-b31c-375e39fca69a"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-2"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU54038
* code.text = "P—Hepatit B, HBs-ak"
* subject.reference = "urn:uuid:ab4181f3-de3b-5127-a1ea-e8019d864a33"
* effectiveDateTime = "2023-02-18T15:13:00+01:00"
* issued = "2023-02-18T16:13:00+01:00"
* performer[0].reference = "urn:uuid:bbcb21cc-3054-5baf-b818-145769d67f3a"
* specimen.reference = "urn:uuid:ca27f57f-960e-5f7b-ab52-65d328b04f07"
* basedOn[0].reference = "urn:uuid:b8645af3-f9f4-5937-8b1c-e1cdab82fb5a"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"
