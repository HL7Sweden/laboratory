// Generated from the GLOO 4 XML in Inera's example 1.3.9 Mykobakterier, mikroskopi, odling och resistensbestämning (SIR).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3356131415/1.3.9+Mykobakterier+mikroskopi+odling+och+resistensbest+mning+SIR
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-3-9
InstanceOf: Bundle
Title: "Inera 1.3.9 Mykobakterier, mikroskopi, odling och resistensbestämning (SIR)"
Description: "Example 1.3.9 *Mykobakterier, mikroskopi, odling och resistensbestämning (SIR)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format B. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3356131415/1.3.9+Mykobakterier+mikroskopi+odling+och+resistensbest+mning+SIR"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:8d70b3b1-d2f5-52ea-9799-8d2d9b72b558"
* type = #document
* timestamp = "2019-03-28T09:44:00+01:00"
* entry[0].fullUrl = "urn:uuid:c6f176b6-73ed-5f71-9bcd-a26f58bc3145"
* entry[0].resource = Inera1-3-9-Composition
* entry[1].fullUrl = "urn:uuid:3643094b-bad3-5958-a21c-d4fd7ab309c1"
* entry[1].resource = Inera1-3-9-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* entry[2].resource = Inera1-3-9-Patient-1
* entry[3].fullUrl = "urn:uuid:3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* entry[3].resource = Inera1-3-9-Organization-lab
* entry[4].fullUrl = "urn:uuid:925a9321-bc0c-538f-aac0-66a915fbb1ff"
* entry[4].resource = Inera1-3-9-Organization-recipient
* entry[5].fullUrl = "urn:uuid:8177ecba-6871-5e89-9bd2-93723ad1bc9b"
* entry[5].resource = Inera1-3-9-Organization-requester
* entry[6].fullUrl = "urn:uuid:23e4966c-d127-592a-901c-0e9bf939fa1c"
* entry[6].resource = Inera1-3-9-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:09def932-d743-5682-b82f-5a2f92264c16"
* entry[7].resource = Inera1-3-9-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:02fecb87-567f-5d30-b04a-c456cad44b0d"
* entry[8].resource = Inera1-3-9-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:a616857c-9dd8-5eed-920a-e441ce0011c7"
* entry[9].resource = Inera1-3-9-Specimen-1
* entry[10].fullUrl = "urn:uuid:3aee446e-25d9-53c3-ac73-243bf67d2a1d"
* entry[10].resource = Inera1-3-9-Observation-g1a1
* entry[11].fullUrl = "urn:uuid:2b6c715c-1f56-5d2f-a713-3f3586faab55"
* entry[11].resource = Inera1-3-9-Observation-g1a2r1d1
* entry[12].fullUrl = "urn:uuid:378d4de0-3750-5359-ae47-cfd7b450a4bb"
* entry[12].resource = Inera1-3-9-Observation-g1a2r1d2
* entry[13].fullUrl = "urn:uuid:6ed7f889-1664-5c50-8567-ca770fb1351b"
* entry[13].resource = Inera1-3-9-Observation-g1a2r1d3
* entry[14].fullUrl = "urn:uuid:9e12de10-0a6e-5857-84db-30070063a5bd"
* entry[14].resource = Inera1-3-9-Observation-g1a2r1d4
* entry[15].fullUrl = "urn:uuid:1e167937-3e7c-5626-8b0f-9e4eb18376c9"
* entry[15].resource = Inera1-3-9-Observation-g1a2r1d5
* entry[16].fullUrl = "urn:uuid:e018e469-9248-5c01-b182-6afaaa567c0e"
* entry[16].resource = Inera1-3-9-Observation-g1a2

Instance: Inera1-3-9-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "c6f176b6-73ed-5f71-9bcd-a26f58bc3145"
* extension[informationRecipient].valueReference.reference = "urn:uuid:925a9321-bc0c-538f-aac0-66a915fbb1ff"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:3643094b-bad3-5958-a21c-d4fd7ab309c1"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-15"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* date = "2019-03-28T09:44:00+01:00"
* author[0].reference = "urn:uuid:3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* title = "Laboratoriesvar – Mykobakterier, mikroskopi, odling och resistensbestämning (SIR)"
* section[0].title = "Mykobakterier"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>Sputum—Mykobakterie</td><td>negativ</td></tr><tr><td>Sputum—Mykobakterieodling</td><td>Mycobacterium chelonae</td></tr><tr><td>    Imipenem</td><td>I</td></tr><tr><td>    Azitromycin</td><td>S</td></tr><tr><td>    Klaritromycin</td><td>S</td></tr><tr><td>    Doxycyklin</td><td>R</td></tr><tr><td>    Tigecyklin</td><td>R</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:3aee446e-25d9-53c3-ac73-243bf67d2a1d"
* section[0].entry[1].reference = "urn:uuid:e018e469-9248-5c01-b182-6afaaa567c0e"

Instance: Inera1-3-9-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "3643094b-bad3-5958-a21c-d4fd7ab309c1"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:c6f176b6-73ed-5f71-9bcd-a26f58bc3145"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-15"
* basedOn[0].reference = "urn:uuid:02fecb87-567f-5d30-b04a-c456cad44b0d"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* issued = "2019-03-28T09:44:00+01:00"
* performer[0].reference = "urn:uuid:3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* specimen[0].reference = "urn:uuid:a616857c-9dd8-5eed-920a-e441ce0011c7"
* result[0].reference = "urn:uuid:3aee446e-25d9-53c3-ac73-243bf67d2a1d"
* result[1].reference = "urn:uuid:e018e469-9248-5c01-b182-6afaaa567c0e"

Instance: Inera1-3-9-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-3-9-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* name = "Laboratoriemedicin Gotland"
* telecom[0].system = #phone
* telecom[0].value = "0498-123 456 789"

Instance: Inera1-3-9-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "925a9321-bc0c-538f-aac0-66a915fbb1ff"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Lungmedicinsk avdelning, Gotland"

Instance: Inera1-3-9-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "8177ecba-6871-5e89-9bd2-93723ad1bc9b"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Lungmedicinsk avdelning, Gotland"

Instance: Inera1-3-9-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "23e4966c-d127-592a-901c-0e9bf939fa1c"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Per Persson"

Instance: Inera1-3-9-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "09def932-d743-5682-b82f-5a2f92264c16"
* practitioner.reference = "urn:uuid:23e4966c-d127-592a-901c-0e9bf939fa1c"
* organization.reference = "urn:uuid:8177ecba-6871-5e89-9bd2-93723ad1bc9b"
* code[0].text = "Läkare"

Instance: Inera1-3-9-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "02fecb87-567f-5d30-b04a-c456cad44b0d"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-15"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* authoredOn = "2019-03-28T09:44:00+01:00"
* requester.reference = "urn:uuid:09def932-d743-5682-b82f-5a2f92264c16"

Instance: Inera1-3-9-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "a616857c-9dd8-5eed-920a-e441ce0011c7"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119334006
* type.text = "sputum"
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* request[0].reference = "urn:uuid:02fecb87-567f-5d30-b04a-c456cad44b0d"
* collection.collectedDateTime = "2019-03-28T09:44:00+01:00"

Instance: Inera1-3-9-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "3aee446e-25d9-53c3-ac73-243bf67d2a1d"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-15"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12785
* code.text = "Sputum—Mykobakterie"
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* effectiveDateTime = "2019-03-28T09:44:00+01:00"
* performer[0].reference = "urn:uuid:3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* specimen.reference = "urn:uuid:a616857c-9dd8-5eed-920a-e441ce0011c7"
* basedOn[0].reference = "urn:uuid:02fecb87-567f-5d30-b04a-c456cad44b0d"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #117259009
* method.text = "mikroskopi"
* extension[accredited].valueBoolean = false
* note[+].text = "Känsligheten är 50%"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera1-3-9-Observation-g1a2r1d1
InstanceOf: SELabObservation
Usage: #inline
* id = "2b6c715c-1f56-5d2f-a713-3f3586faab55"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU14407
* code.text = "Imipenem"
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* effectiveDateTime = "2019-03-28T09:44:00+01:00"
* performer[0].reference = "urn:uuid:3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* specimen.reference = "urn:uuid:a616857c-9dd8-5eed-920a-e441ce0011c7"
* basedOn[0].reference = "urn:uuid:02fecb87-567f-5d30-b04a-c456cad44b0d"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #264841006
* valueCodeableConcept.text = "I"

Instance: Inera1-3-9-Observation-g1a2r1d2
InstanceOf: SELabObservation
Usage: #inline
* id = "378d4de0-3750-5359-ae47-cfd7b450a4bb"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06004
* code.text = "Azitromycin"
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* effectiveDateTime = "2019-03-28T09:44:00+01:00"
* performer[0].reference = "urn:uuid:3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* specimen.reference = "urn:uuid:a616857c-9dd8-5eed-920a-e441ce0011c7"
* basedOn[0].reference = "urn:uuid:02fecb87-567f-5d30-b04a-c456cad44b0d"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-9-Observation-g1a2r1d3
InstanceOf: SELabObservation
Usage: #inline
* id = "6ed7f889-1664-5c50-8567-ca770fb1351b"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06023
* code.text = "Klaritromycin"
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* effectiveDateTime = "2019-03-28T09:44:00+01:00"
* performer[0].reference = "urn:uuid:3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* specimen.reference = "urn:uuid:a616857c-9dd8-5eed-920a-e441ce0011c7"
* basedOn[0].reference = "urn:uuid:02fecb87-567f-5d30-b04a-c456cad44b0d"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-9-Observation-g1a2r1d4
InstanceOf: SELabObservation
Usage: #inline
* id = "9e12de10-0a6e-5857-84db-30070063a5bd"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06026
* code.text = "Doxycyklin"
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* effectiveDateTime = "2019-03-28T09:44:00+01:00"
* performer[0].reference = "urn:uuid:3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* specimen.reference = "urn:uuid:a616857c-9dd8-5eed-920a-e441ce0011c7"
* basedOn[0].reference = "urn:uuid:02fecb87-567f-5d30-b04a-c456cad44b0d"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #30714006
* valueCodeableConcept.text = "R"

Instance: Inera1-3-9-Observation-g1a2r1d5
InstanceOf: SELabObservation
Usage: #inline
* id = "1e167937-3e7c-5626-8b0f-9e4eb18376c9"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU29671
* code.text = "Tigecyklin"
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* effectiveDateTime = "2019-03-28T09:44:00+01:00"
* performer[0].reference = "urn:uuid:3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* specimen.reference = "urn:uuid:a616857c-9dd8-5eed-920a-e441ce0011c7"
* basedOn[0].reference = "urn:uuid:02fecb87-567f-5d30-b04a-c456cad44b0d"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #30714006
* valueCodeableConcept.text = "R"

Instance: Inera1-3-9-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "e018e469-9248-5c01-b182-6afaaa567c0e"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-15"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU09278
* code.text = "Sputum—Mykobakterieodling"
* subject.reference = "urn:uuid:2afeffee-c8e1-5e04-9d21-9a2fcd0693e5"
* effectiveDateTime = "2019-03-28T09:44:00+01:00"
* performer[0].reference = "urn:uuid:3e876f4f-b4f2-5e5d-9458-0bbfa210aab0"
* specimen.reference = "urn:uuid:a616857c-9dd8-5eed-920a-e441ce0011c7"
* basedOn[0].reference = "urn:uuid:02fecb87-567f-5d30-b04a-c456cad44b0d"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #252398009
* method.text = "odling"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #243377008
* valueCodeableConcept.text = "Mycobacterium chelonae"
* hasMember[0].reference = "urn:uuid:2b6c715c-1f56-5d2f-a713-3f3586faab55"
* hasMember[1].reference = "urn:uuid:378d4de0-3750-5359-ae47-cfd7b450a4bb"
* hasMember[2].reference = "urn:uuid:6ed7f889-1664-5c50-8567-ca770fb1351b"
* hasMember[3].reference = "urn:uuid:9e12de10-0a6e-5857-84db-30070063a5bd"
* hasMember[4].reference = "urn:uuid:1e167937-3e7c-5626-8b0f-9e4eb18376c9"
