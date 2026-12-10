// Generated from the GLOO 4 XML in Inera's example 1.3.8 VRE-screening, odling och resistensbestämning (SIR & MIC).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3356164155/1.3.8+VRE-screening+odling+och+resistensbest+mning+SIR+MIC
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-3-8
InstanceOf: Bundle
Title: "Inera 1.3.8 VRE-screening, odling och resistensbestämning (SIR & MIC)"
Description: "Example 1.3.8 *VRE-screening, odling och resistensbestämning (SIR & MIC)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format B, clinical scenario B-E05. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3356164155/1.3.8+VRE-screening+odling+och+resistensbest+mning+SIR+MIC"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:8d5276e4-11e6-5ac2-b643-864338a74e52"
* type = #document
* timestamp = "2018-12-28T12:03:00+01:00"
* entry[0].fullUrl = "urn:uuid:be928d58-2075-5230-abcf-894838659151"
* entry[0].resource = Inera1-3-8-Composition
* entry[1].fullUrl = "urn:uuid:a590166b-1bde-5ce7-a86f-6514ac566cee"
* entry[1].resource = Inera1-3-8-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* entry[2].resource = Inera1-3-8-Patient-1
* entry[3].fullUrl = "urn:uuid:65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* entry[3].resource = Inera1-3-8-Organization-lab
* entry[4].fullUrl = "urn:uuid:ee696b84-1cb6-5565-8645-b228e2f0809c"
* entry[4].resource = Inera1-3-8-Organization-recipient
* entry[5].fullUrl = "urn:uuid:baeaec72-73dc-5695-b830-29b589538d8f"
* entry[5].resource = Inera1-3-8-Organization-requester
* entry[6].fullUrl = "urn:uuid:bbec43ea-48fa-5722-9759-b723ec3f6c62"
* entry[6].resource = Inera1-3-8-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:3c1903e5-3e65-53b8-8513-dc70156a2663"
* entry[7].resource = Inera1-3-8-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* entry[8].resource = Inera1-3-8-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:594585d6-22c9-596c-a3a4-d0a125f69718"
* entry[9].resource = Inera1-3-8-Specimen-1
* entry[10].fullUrl = "urn:uuid:d8bb7198-ee86-5939-bac1-d776969ab181"
* entry[10].resource = Inera1-3-8-Observation-g1a1
* entry[11].fullUrl = "urn:uuid:c0a71fad-453e-5808-9d72-eae898ca85f8"
* entry[11].resource = Inera1-3-8-Observation-g1a2
* entry[12].fullUrl = "urn:uuid:abd019bf-2261-54dd-a9f0-c711dbfc610a"
* entry[12].resource = Inera1-3-8-Observation-g1a3r1d1
* entry[13].fullUrl = "urn:uuid:f62aab30-fcd1-5f69-b7da-5cd43a7c1ada"
* entry[13].resource = Inera1-3-8-Observation-g1a3r1d2
* entry[14].fullUrl = "urn:uuid:6e7f9f4c-b266-5ec3-8893-158b795ffab9"
* entry[14].resource = Inera1-3-8-Observation-g1a3r1d3
* entry[15].fullUrl = "urn:uuid:1fef12f9-4c12-5578-ad21-888e5e4d243c"
* entry[15].resource = Inera1-3-8-Observation-g1a3r1d4
* entry[16].fullUrl = "urn:uuid:5c2ac607-38b1-5457-a1b6-f6de0b19231c"
* entry[16].resource = Inera1-3-8-Observation-g1a3

Instance: Inera1-3-8-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "be928d58-2075-5230-abcf-894838659151"
* extension[informationRecipient].valueReference.reference = "urn:uuid:ee696b84-1cb6-5565-8645-b228e2f0809c"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:a590166b-1bde-5ce7-a86f-6514ac566cee"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-14"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* date = "2018-12-28T12:03:00+01:00"
* author[0].reference = "urn:uuid:65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* title = "Laboratoriesvar – VRE-screening, odling och resistensbestämning (SIR & MIC)"
* section[0].title = "VRE"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>OBS! VRE vancomycinresistent enterokock. VRE är anmälningspliktig enligt smittskyddslagen.</p><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>F—VRE screen, vanA</td><td>positiv</td></tr><tr><td>F—VRE screen, vanB</td><td>negativ</td></tr><tr><td>F—VRE odling</td><td>Enterococcus faecium</td></tr><tr><td>    Teikoplanin</td><td>R</td></tr><tr><td>    Teikoplanin (MIC)</td><td>&gt;256 mg/L</td></tr><tr><td>    Vankomycin</td><td>R</td></tr><tr><td>    Vankomycin (MIC)</td><td>&gt;256 mg/L</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:d8bb7198-ee86-5939-bac1-d776969ab181"
* section[0].entry[1].reference = "urn:uuid:c0a71fad-453e-5808-9d72-eae898ca85f8"
* section[0].entry[2].reference = "urn:uuid:5c2ac607-38b1-5457-a1b6-f6de0b19231c"

Instance: Inera1-3-8-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "a590166b-1bde-5ce7-a86f-6514ac566cee"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:be928d58-2075-5230-abcf-894838659151"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-14"
* basedOn[0].reference = "urn:uuid:e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* issued = "2018-12-28T12:03:00+01:00"
* performer[0].reference = "urn:uuid:65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* specimen[0].reference = "urn:uuid:594585d6-22c9-596c-a3a4-d0a125f69718"
* result[0].reference = "urn:uuid:d8bb7198-ee86-5939-bac1-d776969ab181"
* result[1].reference = "urn:uuid:c0a71fad-453e-5808-9d72-eae898ca85f8"
* result[2].reference = "urn:uuid:5c2ac607-38b1-5457-a1b6-f6de0b19231c"

Instance: Inera1-3-8-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-3-8-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* name = "Laboratoriemedicin Blekinge"
* telecom[0].system = #phone
* telecom[0].value = "0455-123 456 789"

Instance: Inera1-3-8-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "ee696b84-1cb6-5565-8645-b228e2f0809c"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Hjärtavdelning, Blekinge"

Instance: Inera1-3-8-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "baeaec72-73dc-5695-b830-29b589538d8f"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Hjärtavdelning, Blekinge"

Instance: Inera1-3-8-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "bbec43ea-48fa-5722-9759-b723ec3f6c62"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Sofia Svensson"

Instance: Inera1-3-8-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "3c1903e5-3e65-53b8-8513-dc70156a2663"
* practitioner.reference = "urn:uuid:bbec43ea-48fa-5722-9759-b723ec3f6c62"
* organization.reference = "urn:uuid:baeaec72-73dc-5695-b830-29b589538d8f"
* code[0].text = "Läkare"

Instance: Inera1-3-8-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-14"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* authoredOn = "2018-12-28T12:03:00+01:00"
* requester.reference = "urn:uuid:3c1903e5-3e65-53b8-8513-dc70156a2663"

Instance: Inera1-3-8-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "594585d6-22c9-596c-a3a4-d0a125f69718"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119339001
* type.text = "feces"
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* request[0].reference = "urn:uuid:e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* collection.collectedDateTime = "2018-12-28T12:03:00+01:00"

Instance: Inera1-3-8-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "d8bb7198-ee86-5939-bac1-d776969ab181"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-14"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "urn:oid:1.2.752.108.1"
* code.coding[0].code = #SWE05716
* code.text = "F—VRE screen, vanA"
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* effectiveDateTime = "2018-12-28T12:03:00+01:00"
* performer[0].reference = "urn:uuid:65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* specimen.reference = "urn:uuid:594585d6-22c9-596c-a3a4-d0a125f69718"
* basedOn[0].reference = "urn:uuid:e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #258066000
* method.text = "PCR"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"

Instance: Inera1-3-8-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "c0a71fad-453e-5808-9d72-eae898ca85f8"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-14"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "urn:oid:1.2.752.108.1"
* code.coding[0].code = #SWE05717
* code.text = "F—VRE screen, vanB"
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* effectiveDateTime = "2018-12-28T12:03:00+01:00"
* performer[0].reference = "urn:uuid:65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* specimen.reference = "urn:uuid:594585d6-22c9-596c-a3a4-d0a125f69718"
* basedOn[0].reference = "urn:uuid:e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #258066000
* method.text = "PCR"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera1-3-8-Observation-g1a3r1d1
InstanceOf: SELabObservation
Usage: #inline
* id = "abd019bf-2261-54dd-a9f0-c711dbfc610a"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU07433
* code.text = "Teikoplanin"
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* effectiveDateTime = "2018-12-28T12:03:00+01:00"
* performer[0].reference = "urn:uuid:65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* specimen.reference = "urn:uuid:594585d6-22c9-596c-a3a4-d0a125f69718"
* basedOn[0].reference = "urn:uuid:e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #30714006
* valueCodeableConcept.text = "R"

Instance: Inera1-3-8-Observation-g1a3r1d2
InstanceOf: SELabObservation
Usage: #inline
* id = "f62aab30-fcd1-5f69-b7da-5cd43a7c1ada"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU29668
* code.text = "Teikoplanin (MIC)"
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* effectiveDateTime = "2018-12-28T12:03:00+01:00"
* performer[0].reference = "urn:uuid:65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* specimen.reference = "urn:uuid:594585d6-22c9-596c-a3a4-d0a125f69718"
* basedOn[0].reference = "urn:uuid:e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* valueQuantity.value = 256
* valueQuantity.unit = "mg/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mg/L
* valueQuantity.comparator = #">"

Instance: Inera1-3-8-Observation-g1a3r1d3
InstanceOf: SELabObservation
Usage: #inline
* id = "6e7f9f4c-b266-5ec3-8893-158b795ffab9"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU07437
* code.text = "Vankomycin"
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* effectiveDateTime = "2018-12-28T12:03:00+01:00"
* performer[0].reference = "urn:uuid:65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* specimen.reference = "urn:uuid:594585d6-22c9-596c-a3a4-d0a125f69718"
* basedOn[0].reference = "urn:uuid:e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #30714006
* valueCodeableConcept.text = "R"

Instance: Inera1-3-8-Observation-g1a3r1d4
InstanceOf: SELabObservation
Usage: #inline
* id = "1fef12f9-4c12-5578-ad21-888e5e4d243c"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU53162
* code.text = "Vankomycin (MIC)"
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* effectiveDateTime = "2018-12-28T12:03:00+01:00"
* performer[0].reference = "urn:uuid:65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* specimen.reference = "urn:uuid:594585d6-22c9-596c-a3a4-d0a125f69718"
* basedOn[0].reference = "urn:uuid:e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* valueQuantity.value = 256
* valueQuantity.unit = "mg/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mg/L
* valueQuantity.comparator = #">"

Instance: Inera1-3-8-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "5c2ac607-38b1-5457-a1b6-f6de0b19231c"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-14"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU58734
* code.text = "F—VRE odling"
* subject.reference = "urn:uuid:bee70759-6d56-5ffd-987a-79b8f2e32dd2"
* effectiveDateTime = "2018-12-28T12:03:00+01:00"
* performer[0].reference = "urn:uuid:65efe7d5-9ff4-5725-a4f7-58e015ce46ed"
* specimen.reference = "urn:uuid:594585d6-22c9-596c-a3a4-d0a125f69718"
* basedOn[0].reference = "urn:uuid:e34a7f1f-f5f0-5a63-a128-bf8172e7d19d"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #703725008
* method.text = "odling"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #90272000
* valueCodeableConcept.text = "Enterococcus faecium"
* hasMember[0].reference = "urn:uuid:abd019bf-2261-54dd-a9f0-c711dbfc610a"
* hasMember[1].reference = "urn:uuid:f62aab30-fcd1-5f69-b7da-5cd43a7c1ada"
* hasMember[2].reference = "urn:uuid:6e7f9f4c-b266-5ec3-8893-158b795ffab9"
* hasMember[3].reference = "urn:uuid:1fef12f9-4c12-5578-ad21-888e5e4d243c"
