// Generated from the GLOO 4 XML in Inera's example 1.2.4 Infektionsserologi (VZV, HSV, Borrelia).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354198212/1.2.4+Infektionsserologi+VZV+HSV+Borrelia
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-2-4
InstanceOf: Bundle
Title: "Inera 1.2.4 Infektionsserologi (VZV, HSV, Borrelia)"
Description: "Example 1.2.4 *Infektionsserologi (VZV, HSV, Borrelia)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354198212/1.2.4+Infektionsserologi+VZV+HSV+Borrelia"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:0731c2c3-d584-5cc1-9a15-c5620fa51c77"
* type = #document
* timestamp = "2023-01-12T16:35:00+01:00"
* entry[0].fullUrl = "urn:uuid:72b304d1-7e1b-51ee-a18f-045f6458cfbf"
* entry[0].resource = Inera1-2-4-Composition
* entry[1].fullUrl = "urn:uuid:3bdd8ce5-b812-59eb-add2-f43c3e2428e5"
* entry[1].resource = Inera1-2-4-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* entry[2].resource = Inera1-2-4-Patient-1
* entry[3].fullUrl = "urn:uuid:a0b49d9d-154d-5a6f-af60-9817104184c9"
* entry[3].resource = Inera1-2-4-Organization-lab
* entry[4].fullUrl = "urn:uuid:54675f18-8f06-52cf-9c6f-b6a7fdb6bf4c"
* entry[4].resource = Inera1-2-4-Organization-recipient
* entry[5].fullUrl = "urn:uuid:5ba44d80-e5cf-557d-9316-c276fda7f5d7"
* entry[5].resource = Inera1-2-4-Organization-requester
* entry[6].fullUrl = "urn:uuid:c00c78a8-2dcd-5a70-b180-35c5c1d9323a"
* entry[6].resource = Inera1-2-4-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:eccc8942-eb5a-5829-bbd2-91d8942c16bc"
* entry[7].resource = Inera1-2-4-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:d7e188f6-4bf7-5a30-a324-57d5be0efb26"
* entry[8].resource = Inera1-2-4-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:26b46be0-1909-5313-8fba-77f691b0bcf6"
* entry[9].resource = Inera1-2-4-Practitioner-author
* entry[10].fullUrl = "urn:uuid:87278bb6-62f2-5bf2-83a6-9d56e6d7e615"
* entry[10].resource = Inera1-2-4-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:6f198261-abaa-5d20-beb9-e963b0f33e40"
* entry[11].resource = Inera1-2-4-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:a6a94ad6-466e-53c0-aa54-25680c99e305"
* entry[12].resource = Inera1-2-4-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:73008c85-7838-51db-8d4a-0898ce5da926"
* entry[13].resource = Inera1-2-4-Specimen-1
* entry[14].fullUrl = "urn:uuid:a786ebdc-f9be-5393-a9ce-78d0b6776d0e"
* entry[14].resource = Inera1-2-4-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:2ed78f69-888d-5822-856c-0a3bd4c3e5aa"
* entry[15].resource = Inera1-2-4-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:ed0abe11-3b0d-56b6-b998-40450f11e82d"
* entry[16].resource = Inera1-2-4-Observation-g1a3
* entry[17].fullUrl = "urn:uuid:801e8a53-b24c-5442-98ab-1ea3e4661f1a"
* entry[17].resource = Inera1-2-4-Observation-g1a4
* entry[18].fullUrl = "urn:uuid:c0281778-4acb-524d-b5c4-6250906333b5"
* entry[18].resource = Inera1-2-4-Observation-g1a5
* entry[19].fullUrl = "urn:uuid:1e11bcf6-91b9-5d2f-a44d-10d43b2e1fc8"
* entry[19].resource = Inera1-2-4-Observation-g1a6

Instance: Inera1-2-4-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "72b304d1-7e1b-51ee-a18f-045f6458cfbf"
* extension[informationRecipient].valueReference.reference = "urn:uuid:54675f18-8f06-52cf-9c6f-b6a7fdb6bf4c"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:3bdd8ce5-b812-59eb-add2-f43c3e2428e5"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-4"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* date = "2023-01-12T16:35:00+01:00"
* author[0].reference = "urn:uuid:87278bb6-62f2-5bf2-83a6-9d56e6d7e615"
* title = "Laboratoriesvar – Infektionsserologi (VZV, HSV, Borrelia)"
* attester[0].mode = #legal
* attester[0].time = "2023-01-12T16:35:00+01:00"
* attester[0].party.reference = "urn:uuid:a6a94ad6-466e-53c0-aa54-25680c99e305"
* section[0].title = "Infektionsserologi"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Serum-IgG och IgM mot borrelia bildas ofta 6-8 veckor efter debut av sekundärsymtom, t.ex. neurologi. Bärare av varicella-zoster-virus och herpes simplex virus. Inget stöd för aktuell infektion. Dock kan reaktivering inte uteslutas serologiskt. Konvalecent serum om 2-4 veckor kan övervägas för att se om IgG-nivån är stigande som vid reaktiverad infektion.</p><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>P—VZV IgG-ak</td><td>positiv</td></tr><tr><td>P—VZV IgM-ak</td><td>negativ</td></tr><tr><td>P—HSV IgG-ak</td><td>negativ</td></tr><tr><td>P—HSV IgM-ak</td><td>negativ</td></tr><tr><td>P—Borrelia IgG-ak</td><td>negativ</td></tr><tr><td>P—Borrelia IgM-ak</td><td>negativ</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:a786ebdc-f9be-5393-a9ce-78d0b6776d0e"
* section[0].entry[1].reference = "urn:uuid:2ed78f69-888d-5822-856c-0a3bd4c3e5aa"
* section[0].entry[2].reference = "urn:uuid:ed0abe11-3b0d-56b6-b998-40450f11e82d"
* section[0].entry[3].reference = "urn:uuid:801e8a53-b24c-5442-98ab-1ea3e4661f1a"
* section[0].entry[4].reference = "urn:uuid:c0281778-4acb-524d-b5c4-6250906333b5"
* section[0].entry[5].reference = "urn:uuid:1e11bcf6-91b9-5d2f-a44d-10d43b2e1fc8"

Instance: Inera1-2-4-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "3bdd8ce5-b812-59eb-add2-f43c3e2428e5"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:72b304d1-7e1b-51ee-a18f-045f6458cfbf"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-4"
* identifier[1].value = "LAB-IDENTIFIER-1"
* basedOn[0].reference = "urn:uuid:d7e188f6-4bf7-5a30-a324-57d5be0efb26"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* issued = "2023-01-12T16:35:00+01:00"
* performer[0].reference = "urn:uuid:a0b49d9d-154d-5a6f-af60-9817104184c9"
* specimen[0].reference = "urn:uuid:73008c85-7838-51db-8d4a-0898ce5da926"
* result[0].reference = "urn:uuid:a786ebdc-f9be-5393-a9ce-78d0b6776d0e"
* result[1].reference = "urn:uuid:2ed78f69-888d-5822-856c-0a3bd4c3e5aa"
* result[2].reference = "urn:uuid:ed0abe11-3b0d-56b6-b998-40450f11e82d"
* result[3].reference = "urn:uuid:801e8a53-b24c-5442-98ab-1ea3e4661f1a"
* result[4].reference = "urn:uuid:c0281778-4acb-524d-b5c4-6250906333b5"
* result[5].reference = "urn:uuid:1e11bcf6-91b9-5d2f-a44d-10d43b2e1fc8"

Instance: Inera1-2-4-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-2-4-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "a0b49d9d-154d-5a6f-af60-9817104184c9"
* name = "Laboratoriemedicin Kronoberg"
* telecom[0].system = #phone
* telecom[0].value = "0470-123 456 789"

Instance: Inera1-2-4-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "54675f18-8f06-52cf-9c6f-b6a7fdb6bf4c"
* name = "Geriatrisk avdelning, Kronoberg"

Instance: Inera1-2-4-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "5ba44d80-e5cf-557d-9316-c276fda7f5d7"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Geriatrisk avdelning, Kronoberg"

Instance: Inera1-2-4-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "c00c78a8-2dcd-5a70-b180-35c5c1d9323a"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Lars Larsson"

Instance: Inera1-2-4-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "eccc8942-eb5a-5829-bbd2-91d8942c16bc"
* practitioner.reference = "urn:uuid:c00c78a8-2dcd-5a70-b180-35c5c1d9323a"
* organization.reference = "urn:uuid:5ba44d80-e5cf-557d-9316-c276fda7f5d7"
* code[0].text = "Läkare"

Instance: Inera1-2-4-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "d7e188f6-4bf7-5a30-a324-57d5be0efb26"
* identifier[0].value = "RID-1"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* authoredOn = "2023-01-12T16:35:00+01:00"
* requester.reference = "urn:uuid:eccc8942-eb5a-5829-bbd2-91d8942c16bc"
* reasonCode[0].text = "Infektion?"

Instance: Inera1-2-4-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "26b46be0-1909-5313-8fba-77f691b0bcf6"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera1-2-4-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "87278bb6-62f2-5bf2-83a6-9d56e6d7e615"
* practitioner.reference = "urn:uuid:26b46be0-1909-5313-8fba-77f691b0bcf6"
* code[0].text = "Läkare"

Instance: Inera1-2-4-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "6f198261-abaa-5d20-beb9-e963b0f33e40"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera1-2-4-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "a6a94ad6-466e-53c0-aa54-25680c99e305"
* practitioner.reference = "urn:uuid:6f198261-abaa-5d20-beb9-e963b0f33e40"
* code[0].text = "Läkare"

Instance: Inera1-2-4-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "73008c85-7838-51db-8d4a-0898ce5da926"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119364003
* type.text = "serum"
* subject.reference = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* request[0].reference = "urn:uuid:d7e188f6-4bf7-5a30-a324-57d5be0efb26"
* collection.collectedDateTime = "2023-01-12T16:35:00+01:00"

Instance: Inera1-2-4-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "a786ebdc-f9be-5393-a9ce-78d0b6776d0e"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-4"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU18835
* code.text = "P—VZV IgG-ak"
* subject.reference = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* effectiveDateTime = "2023-01-12T16:35:00+01:00"
* issued = "2023-01-12T17:35:00+01:00"
* performer[0].reference = "urn:uuid:a0b49d9d-154d-5a6f-af60-9817104184c9"
* specimen.reference = "urn:uuid:73008c85-7838-51db-8d4a-0898ce5da926"
* basedOn[0].reference = "urn:uuid:d7e188f6-4bf7-5a30-a324-57d5be0efb26"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"

Instance: Inera1-2-4-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "2ed78f69-888d-5822-856c-0a3bd4c3e5aa"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-4"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU29031
* code.text = "P—VZV IgM-ak"
* subject.reference = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* effectiveDateTime = "2023-01-12T16:35:00+01:00"
* issued = "2023-01-12T17:35:00+01:00"
* performer[0].reference = "urn:uuid:a0b49d9d-154d-5a6f-af60-9817104184c9"
* specimen.reference = "urn:uuid:73008c85-7838-51db-8d4a-0898ce5da926"
* basedOn[0].reference = "urn:uuid:d7e188f6-4bf7-5a30-a324-57d5be0efb26"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera1-2-4-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "ed0abe11-3b0d-56b6-b998-40450f11e82d"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-4"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU18834
* code.text = "P—HSV IgG-ak"
* subject.reference = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* effectiveDateTime = "2023-01-12T16:35:00+01:00"
* issued = "2023-01-12T17:35:00+01:00"
* performer[0].reference = "urn:uuid:a0b49d9d-154d-5a6f-af60-9817104184c9"
* specimen.reference = "urn:uuid:73008c85-7838-51db-8d4a-0898ce5da926"
* basedOn[0].reference = "urn:uuid:d7e188f6-4bf7-5a30-a324-57d5be0efb26"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera1-2-4-Observation-g1a4
InstanceOf: SELabObservation
Usage: #inline
* id = "801e8a53-b24c-5442-98ab-1ea3e4661f1a"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-4"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU28520
* code.text = "P—HSV IgM-ak"
* subject.reference = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* effectiveDateTime = "2023-01-12T16:35:00+01:00"
* issued = "2023-01-12T17:35:00+01:00"
* performer[0].reference = "urn:uuid:a0b49d9d-154d-5a6f-af60-9817104184c9"
* specimen.reference = "urn:uuid:73008c85-7838-51db-8d4a-0898ce5da926"
* basedOn[0].reference = "urn:uuid:d7e188f6-4bf7-5a30-a324-57d5be0efb26"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera1-2-4-Observation-g1a5
InstanceOf: SELabObservation
Usage: #inline
* id = "c0281778-4acb-524d-b5c4-6250906333b5"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-4"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU08015
* code.text = "P—Borrelia IgG-ak"
* subject.reference = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* effectiveDateTime = "2023-01-12T16:35:00+01:00"
* issued = "2023-01-12T17:35:00+01:00"
* performer[0].reference = "urn:uuid:a0b49d9d-154d-5a6f-af60-9817104184c9"
* specimen.reference = "urn:uuid:73008c85-7838-51db-8d4a-0898ce5da926"
* basedOn[0].reference = "urn:uuid:d7e188f6-4bf7-5a30-a324-57d5be0efb26"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera1-2-4-Observation-g1a6
InstanceOf: SELabObservation
Usage: #inline
* id = "1e11bcf6-91b9-5d2f-a44d-10d43b2e1fc8"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-4"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU08017
* code.text = "P—Borrelia IgM-ak"
* subject.reference = "urn:uuid:c8d684ea-c738-587a-9f1c-196a2b6b1a73"
* effectiveDateTime = "2023-01-12T16:35:00+01:00"
* issued = "2023-01-12T17:35:00+01:00"
* performer[0].reference = "urn:uuid:a0b49d9d-154d-5a6f-af60-9817104184c9"
* specimen.reference = "urn:uuid:73008c85-7838-51db-8d4a-0898ce5da926"
* basedOn[0].reference = "urn:uuid:d7e188f6-4bf7-5a30-a324-57d5be0efb26"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"
