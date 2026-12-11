// Generated from the GLOO 4 XML in Inera's example 1.3.5 Blododling med resistensbestämning (SIR & MIC).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354100167/1.3.5+Blododling+med+resistensbest+mning+SIR+MIC
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-3-5
InstanceOf: Bundle
Title: "Inera 1.3.5 Blododling med resistensbestämning (SIR & MIC)"
Description: "Example 1.3.5 *Blododling med resistensbestämning (SIR & MIC)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format B, clinical scenario B-E01. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354100167/1.3.5+Blododling+med+resistensbest+mning+SIR+MIC"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:98523605-7217-5bab-84d6-3b393646433c"
* type = #document
* timestamp = "2018-03-15T20:32:00+01:00"
* entry[0].fullUrl = "urn:uuid:1cd4ebd3-98ef-55a6-8d17-e7bd5f429060"
* entry[0].resource = Inera1-3-5-Composition
* entry[1].fullUrl = "urn:uuid:277070fe-459f-5ad2-9fc3-03d430f65cd1"
* entry[1].resource = Inera1-3-5-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* entry[2].resource = Inera1-3-5-Patient-1
* entry[3].fullUrl = "urn:uuid:90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* entry[3].resource = Inera1-3-5-Organization-lab
* entry[4].fullUrl = "urn:uuid:c5c55fe3-539e-57a4-a277-64899dd8a5cb"
* entry[4].resource = Inera1-3-5-Organization-recipient
* entry[5].fullUrl = "urn:uuid:cfa4f973-e732-5d97-834f-11602a5d6891"
* entry[5].resource = Inera1-3-5-Organization-requester
* entry[6].fullUrl = "urn:uuid:43e12941-fb8b-5507-b987-815a55e09183"
* entry[6].resource = Inera1-3-5-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:cd7e7757-5cf7-597e-8a70-be4c712ded1a"
* entry[7].resource = Inera1-3-5-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* entry[8].resource = Inera1-3-5-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:f7af9685-dd79-52d9-a90b-58a52fac6ac8"
* entry[9].resource = Inera1-3-5-Device-container1
* entry[10].fullUrl = "urn:uuid:49ce8409-4fd8-5a5d-9565-68c407c78555"
* entry[10].resource = Inera1-3-5-Specimen-1
* entry[11].fullUrl = "urn:uuid:3263b0a8-cc52-5bce-9cf6-9f6a03deedc9"
* entry[11].resource = Inera1-3-5-Observation-g1a1r1d1
* entry[12].fullUrl = "urn:uuid:4621893d-7b44-516a-a92f-99c3f048e8dd"
* entry[12].resource = Inera1-3-5-Observation-g1a1r1d2
* entry[13].fullUrl = "urn:uuid:b15311e5-9d0e-5bae-bbfe-515f2386c68f"
* entry[13].resource = Inera1-3-5-Observation-g1a1r1d3
* entry[14].fullUrl = "urn:uuid:4723ffe8-f4e5-5417-8e5b-c2e7fb54c9b4"
* entry[14].resource = Inera1-3-5-Observation-g1a1r1d4
* entry[15].fullUrl = "urn:uuid:2751e1f9-f1d3-5d60-8e28-dd6156c0c7d2"
* entry[15].resource = Inera1-3-5-Observation-g1a1r1d5
* entry[16].fullUrl = "urn:uuid:9fefdd58-15c9-5050-9df7-2fc91a8c85af"
* entry[16].resource = Inera1-3-5-Observation-g1a1
* entry[17].fullUrl = "urn:uuid:0c40ca98-e513-52b5-97d4-e1ae0bf4995c"
* entry[17].resource = Inera1-3-5-Device-container2
* entry[18].fullUrl = "urn:uuid:b94950db-cfb5-5abd-9fd5-a3019567d166"
* entry[18].resource = Inera1-3-5-Specimen-2
* entry[19].fullUrl = "urn:uuid:cfcec5e3-6d7e-532e-821e-42f7681785d9"
* entry[19].resource = Inera1-3-5-Observation-g1a2

Instance: Inera1-3-5-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "1cd4ebd3-98ef-55a6-8d17-e7bd5f429060"
* extension[informationRecipient].valueReference.reference = "urn:uuid:c5c55fe3-539e-57a4-a277-64899dd8a5cb"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:277070fe-459f-5ad2-9fc3-03d430f65cd1"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-11"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* date = "2018-03-15T20:32:00+01:00"
* author[0].reference = "urn:uuid:90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* title = "Laboratoriesvar – Blododling med resistensbestämning (SIR & MIC)"
* section[0].title = "Blododling"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Växt i 2 av 2 flaskor.</p><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>B—Blododling, anaerob</td><td>Staphylococcus aureus</td></tr><tr><td>    Klindamycin</td><td>S</td></tr><tr><td>    Daptomycin</td><td>S</td></tr><tr><td>    Daptomycin (MIC)</td><td>0,75 mg/L</td></tr><tr><td>    Amikacin</td><td>S</td></tr><tr><td>    Sulfametoxazol+Trimetoprim</td><td>S</td></tr><tr><td>B—Blododling, aerob</td><td>se resultat anaerob flaska</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:9fefdd58-15c9-5050-9df7-2fc91a8c85af"
* section[0].entry[1].reference = "urn:uuid:cfcec5e3-6d7e-532e-821e-42f7681785d9"

Instance: Inera1-3-5-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "277070fe-459f-5ad2-9fc3-03d430f65cd1"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:1cd4ebd3-98ef-55a6-8d17-e7bd5f429060"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-11"
* basedOn[0].reference = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* issued = "2018-03-15T20:32:00+01:00"
* performer[0].reference = "urn:uuid:90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* specimen[0].reference = "urn:uuid:49ce8409-4fd8-5a5d-9565-68c407c78555"
* specimen[1].reference = "urn:uuid:b94950db-cfb5-5abd-9fd5-a3019567d166"
* result[0].reference = "urn:uuid:9fefdd58-15c9-5050-9df7-2fc91a8c85af"
* result[1].reference = "urn:uuid:cfcec5e3-6d7e-532e-821e-42f7681785d9"

Instance: Inera1-3-5-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "4efee454-95a4-53d0-9e00-b278c6a5c60b"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-3-5-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* name = "Laboratoriemedicin Värmland"
* telecom[0].system = #phone
* telecom[0].value = "0570-123 456 789"

Instance: Inera1-3-5-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "c5c55fe3-539e-57a4-a277-64899dd8a5cb"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Geriatrisk avdelning, Värmland"

Instance: Inera1-3-5-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "cfa4f973-e732-5d97-834f-11602a5d6891"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Geriatrisk avdelning, Värmland"

Instance: Inera1-3-5-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "43e12941-fb8b-5507-b987-815a55e09183"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Maria Svensson"

Instance: Inera1-3-5-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "cd7e7757-5cf7-597e-8a70-be4c712ded1a"
* practitioner.reference = "urn:uuid:43e12941-fb8b-5507-b987-815a55e09183"
* organization.reference = "urn:uuid:cfa4f973-e732-5d97-834f-11602a5d6891"
* code[0].text = "Läkare"

Instance: Inera1-3-5-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "094ee66d-e090-5194-b29c-e35ad0ce2209"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-11"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* authoredOn = "2018-03-15T20:32:00+01:00"
* requester.reference = "urn:uuid:cd7e7757-5cf7-597e-8a70-be4c712ded1a"

Instance: Inera1-3-5-Device-container1
InstanceOf: Device
Usage: #inline
* id = "f7af9685-dd79-52d9-a90b-58a52fac6ac8"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #767383005
* type.text = "anaerob flaska"
* patient.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"

Instance: Inera1-3-5-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "49ce8409-4fd8-5a5d-9565-68c407c78555"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119297000
* type.text = "blod"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* request[0].reference = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* collection.collectedDateTime = "2018-03-15T20:32:00+01:00"
* container[0].extension[device].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-Specimen.container.device"
* container[0].extension[device].valueReference.reference = "urn:uuid:f7af9685-dd79-52d9-a90b-58a52fac6ac8"
* container[0].identifier[0].value = "ARR39HT1"
* container[0].type.coding[0].system = "http://snomed.info/sct"
* container[0].type.coding[0].version = "http://snomed.info/sct/45991000052106"
* container[0].type.coding[0].code = #767383005
* container[0].type.text = "anaerob flaska"

Instance: Inera1-3-5-Observation-g1a1r1d1
InstanceOf: SELabObservation
Usage: #inline
* id = "3263b0a8-cc52-5bce-9cf6-9f6a03deedc9"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06034
* code.text = "Klindamycin"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* effectiveDateTime = "2018-03-15T20:32:00+01:00"
* performer[0].reference = "urn:uuid:90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* specimen.reference = "urn:uuid:49ce8409-4fd8-5a5d-9565-68c407c78555"
* basedOn[0].reference = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-5-Observation-g1a1r1d2
InstanceOf: SELabObservation
Usage: #inline
* id = "4621893d-7b44-516a-a92f-99c3f048e8dd"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU56156
* code.text = "Daptomycin"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* effectiveDateTime = "2018-03-15T20:32:00+01:00"
* performer[0].reference = "urn:uuid:90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* specimen.reference = "urn:uuid:49ce8409-4fd8-5a5d-9565-68c407c78555"
* basedOn[0].reference = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-5-Observation-g1a1r1d3
InstanceOf: SELabObservation
Usage: #inline
* id = "b15311e5-9d0e-5bae-bbfe-515f2386c68f"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU29654
* code.text = "Daptomycin (MIC)"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* effectiveDateTime = "2018-03-15T20:32:00+01:00"
* performer[0].reference = "urn:uuid:90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* specimen.reference = "urn:uuid:49ce8409-4fd8-5a5d-9565-68c407c78555"
* basedOn[0].reference = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* valueQuantity.value = 0.75
* valueQuantity.unit = "mg/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mg/L

Instance: Inera1-3-5-Observation-g1a1r1d4
InstanceOf: SELabObservation
Usage: #inline
* id = "4723ffe8-f4e5-5417-8e5b-c2e7fb54c9b4"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06000
* code.text = "Amikacin"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* effectiveDateTime = "2018-03-15T20:32:00+01:00"
* performer[0].reference = "urn:uuid:90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* specimen.reference = "urn:uuid:49ce8409-4fd8-5a5d-9565-68c407c78555"
* basedOn[0].reference = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-5-Observation-g1a1r1d5
InstanceOf: SELabObservation
Usage: #inline
* id = "2751e1f9-f1d3-5d60-8e28-dd6156c0c7d2"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU07436
* code.text = "Sulfametoxazol+Trimetoprim"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* effectiveDateTime = "2018-03-15T20:32:00+01:00"
* performer[0].reference = "urn:uuid:90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* specimen.reference = "urn:uuid:49ce8409-4fd8-5a5d-9565-68c407c78555"
* basedOn[0].reference = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-5-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "9fefdd58-15c9-5050-9df7-2fc91a8c85af"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-11"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU58581
* code.text = "B—Blododling, anaerob"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* effectiveDateTime = "2018-03-15T20:32:00+01:00"
* performer[0].reference = "urn:uuid:90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* specimen.reference = "urn:uuid:49ce8409-4fd8-5a5d-9565-68c407c78555"
* basedOn[0].reference = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #703725008
* method.text = "odling"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #3092008
* valueCodeableConcept.text = "Staphylococcus aureus"
* hasMember[0].reference = "urn:uuid:3263b0a8-cc52-5bce-9cf6-9f6a03deedc9"
* hasMember[1].reference = "urn:uuid:4621893d-7b44-516a-a92f-99c3f048e8dd"
* hasMember[2].reference = "urn:uuid:b15311e5-9d0e-5bae-bbfe-515f2386c68f"
* hasMember[3].reference = "urn:uuid:4723ffe8-f4e5-5417-8e5b-c2e7fb54c9b4"
* hasMember[4].reference = "urn:uuid:2751e1f9-f1d3-5d60-8e28-dd6156c0c7d2"

Instance: Inera1-3-5-Device-container2
InstanceOf: Device
Usage: #inline
* id = "0c40ca98-e513-52b5-97d4-e1ae0bf4995c"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #767385003
* type.text = "aerob flaska"
* patient.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"

Instance: Inera1-3-5-Specimen-2
InstanceOf: SELabSpecimen
Usage: #inline
* id = "b94950db-cfb5-5abd-9fd5-a3019567d166"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119297000
* type.text = "blod"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* request[0].reference = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* collection.collectedDateTime = "2018-03-15T20:32:00+01:00"
* container[0].extension[device].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-Specimen.container.device"
* container[0].extension[device].valueReference.reference = "urn:uuid:0c40ca98-e513-52b5-97d4-e1ae0bf4995c"
* container[0].identifier[0].value = "NRJCCBZR"
* container[0].type.coding[0].system = "http://snomed.info/sct"
* container[0].type.coding[0].version = "http://snomed.info/sct/45991000052106"
* container[0].type.coding[0].code = #767385003
* container[0].type.text = "aerob flaska"

Instance: Inera1-3-5-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "cfcec5e3-6d7e-532e-821e-42f7681785d9"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-11"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU58580
* code.text = "B—Blododling, aerob"
* subject.reference = "urn:uuid:4efee454-95a4-53d0-9e00-b278c6a5c60b"
* effectiveDateTime = "2018-03-15T20:32:00+01:00"
* performer[0].reference = "urn:uuid:90daa585-07d0-5abf-a19c-f90cc2b3a2a7"
* specimen.reference = "urn:uuid:b94950db-cfb5-5abd-9fd5-a3019567d166"
* basedOn[0].reference = "urn:uuid:094ee66d-e090-5194-b29c-e35ad0ce2209"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #703725008
* method.text = "odling"
* extension[accredited].valueBoolean = true
* valueString = "se resultat anaerob flaska"
