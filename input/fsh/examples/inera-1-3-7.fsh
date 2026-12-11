// Generated from the GLOO 4 XML in Inera's example 1.3.7 MRSA-screening, odling och resistensbestämning (SIR).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354100182/1.3.7+MRSA-screening+odling+och+resistensbest+mning+SIR
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-3-7
InstanceOf: Bundle
Title: "Inera 1.3.7 MRSA-screening, odling och resistensbestämning (SIR)"
Description: "Example 1.3.7 *MRSA-screening, odling och resistensbestämning (SIR)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format B, clinical scenario B-E04. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354100182/1.3.7+MRSA-screening+odling+och+resistensbest+mning+SIR"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:0442841e-7ed2-5104-abfd-6949da65541e"
* type = #document
* timestamp = "2018-12-27T08:40:00+01:00"
* entry[0].fullUrl = "urn:uuid:d52119bc-2c21-58bd-8caa-eaec401f660e"
* entry[0].resource = Inera1-3-7-Composition
* entry[1].fullUrl = "urn:uuid:2e77e8b5-2d7f-5fc5-a1b5-f7cbe9562629"
* entry[1].resource = Inera1-3-7-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* entry[2].resource = Inera1-3-7-Patient-1
* entry[3].fullUrl = "urn:uuid:17866303-950a-5bd0-9988-db71a1d07ec2"
* entry[3].resource = Inera1-3-7-Organization-lab
* entry[4].fullUrl = "urn:uuid:ba62edde-5354-535b-9ce7-35d312cfaaa2"
* entry[4].resource = Inera1-3-7-Organization-recipient
* entry[5].fullUrl = "urn:uuid:7b2b81b4-84c1-5611-bfa2-792bcd1adfb6"
* entry[5].resource = Inera1-3-7-Organization-requester
* entry[6].fullUrl = "urn:uuid:b33bbf38-5291-502c-85b5-df7641b66929"
* entry[6].resource = Inera1-3-7-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:b798a783-83ad-5b55-bde8-879a6b6ee1a6"
* entry[7].resource = Inera1-3-7-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* entry[8].resource = Inera1-3-7-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:90b7a14b-22b4-5110-942e-d1d4ae186fee"
* entry[9].resource = Inera1-3-7-Specimen-1
* entry[10].fullUrl = "urn:uuid:cf7a1d3e-863a-5153-ad77-f47e24040ffa"
* entry[10].resource = Inera1-3-7-Observation-g1a1
* entry[11].fullUrl = "urn:uuid:e7b4b7c1-d4af-51e7-87c6-d38ecf4aae01"
* entry[11].resource = Inera1-3-7-Specimen-2
* entry[12].fullUrl = "urn:uuid:8b74ae54-e73e-5003-bc70-270280b1ac71"
* entry[12].resource = Inera1-3-7-Observation-g1a2r1d1
* entry[13].fullUrl = "urn:uuid:5f1f741b-0891-5d36-a0ba-1bf0a037909a"
* entry[13].resource = Inera1-3-7-Observation-g1a2r1d2
* entry[14].fullUrl = "urn:uuid:472f5132-fdaf-5859-9b66-8e69a6684930"
* entry[14].resource = Inera1-3-7-Observation-g1a2r1d3
* entry[15].fullUrl = "urn:uuid:3af672ae-6313-5b9e-8589-99c3aac5c7e0"
* entry[15].resource = Inera1-3-7-Observation-g1a2r1d4
* entry[16].fullUrl = "urn:uuid:3887e0d0-eb46-5da7-97a9-7bc402275c10"
* entry[16].resource = Inera1-3-7-Observation-g1a2

Instance: Inera1-3-7-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "d52119bc-2c21-58bd-8caa-eaec401f660e"
* extension[informationRecipient].valueReference.reference = "urn:uuid:ba62edde-5354-535b-9ce7-35d312cfaaa2"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:2e77e8b5-2d7f-5fc5-a1b5-f7cbe9562629"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-13"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* date = "2018-12-27T08:40:00+01:00"
* author[0].reference = "urn:uuid:17866303-950a-5bd0-9988-db71a1d07ec2"
* title = "Laboratoriesvar – MRSA-screening, odling och resistensbestämning (SIR)"
* section[0].title = "MRSA"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Vid nyupptäckt MRSA kontakta Vårdhygien och vid behov remittera infektionsklinik för uppföljning. Evt behandling bör alltid ske i samråd med infektionsklinik</p><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>Näsa—MRSA</td><td>positiv</td></tr><tr><td>Näsa—MRSA odling</td><td>meticillinresistenta Staphylococcus aureus</td></tr><tr><td>    Mupirocin</td><td>I</td></tr><tr><td>    Klindamycin</td><td>S</td></tr><tr><td>    Sulfametoxazol+Trimetoprim</td><td>S</td></tr><tr><td>    Rifampicin</td><td>R</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:cf7a1d3e-863a-5153-ad77-f47e24040ffa"
* section[0].entry[1].reference = "urn:uuid:3887e0d0-eb46-5da7-97a9-7bc402275c10"

Instance: Inera1-3-7-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "2e77e8b5-2d7f-5fc5-a1b5-f7cbe9562629"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:d52119bc-2c21-58bd-8caa-eaec401f660e"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-13"
* basedOn[0].reference = "urn:uuid:8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* issued = "2018-12-27T08:40:00+01:00"
* performer[0].reference = "urn:uuid:17866303-950a-5bd0-9988-db71a1d07ec2"
* specimen[0].reference = "urn:uuid:90b7a14b-22b4-5110-942e-d1d4ae186fee"
* specimen[1].reference = "urn:uuid:e7b4b7c1-d4af-51e7-87c6-d38ecf4aae01"
* result[0].reference = "urn:uuid:cf7a1d3e-863a-5153-ad77-f47e24040ffa"
* result[1].reference = "urn:uuid:3887e0d0-eb46-5da7-97a9-7bc402275c10"

Instance: Inera1-3-7-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-3-7-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "17866303-950a-5bd0-9988-db71a1d07ec2"
* name = "Laboratoriemedicin Skåne"
* telecom[0].system = #phone
* telecom[0].value = "040-123 456 789"

Instance: Inera1-3-7-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "ba62edde-5354-535b-9ce7-35d312cfaaa2"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Öron näsa hals, Skåne"

Instance: Inera1-3-7-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "7b2b81b4-84c1-5611-bfa2-792bcd1adfb6"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Öron näsa hals, Skåne"

Instance: Inera1-3-7-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "b33bbf38-5291-502c-85b5-df7641b66929"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Karl Gustafsson"

Instance: Inera1-3-7-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "b798a783-83ad-5b55-bde8-879a6b6ee1a6"
* practitioner.reference = "urn:uuid:b33bbf38-5291-502c-85b5-df7641b66929"
* organization.reference = "urn:uuid:7b2b81b4-84c1-5611-bfa2-792bcd1adfb6"
* code[0].text = "Läkare"

Instance: Inera1-3-7-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-13"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* authoredOn = "2018-12-27T08:40:00+01:00"
* requester.reference = "urn:uuid:b798a783-83ad-5b55-bde8-879a6b6ee1a6"

Instance: Inera1-3-7-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "90b7a14b-22b4-5110-942e-d1d4ae186fee"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #168141000
* type.text = "nässekret"
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* request[0].reference = "urn:uuid:8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* collection.collectedDateTime = "2018-12-27T08:40:00+01:00"

Instance: Inera1-3-7-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "cf7a1d3e-863a-5153-ad77-f47e24040ffa"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-13"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU54729
* code.text = "Näsa—MRSA"
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* effectiveDateTime = "2018-12-27T08:40:00+01:00"
* performer[0].reference = "urn:uuid:17866303-950a-5bd0-9988-db71a1d07ec2"
* specimen.reference = "urn:uuid:90b7a14b-22b4-5110-942e-d1d4ae186fee"
* basedOn[0].reference = "urn:uuid:8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #258066000
* method.text = "PCR"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"

Instance: Inera1-3-7-Specimen-2
InstanceOf: SELabSpecimen
Usage: #inline
* id = "e7b4b7c1-d4af-51e7-87c6-d38ecf4aae01"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #168141000
* type.text = "nässekret"
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* request[0].reference = "urn:uuid:8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* collection.collectedDateTime = "2018-12-27T08:40:00+01:00"

Instance: Inera1-3-7-Observation-g1a2r1d1
InstanceOf: SELabObservation
Usage: #inline
* id = "8b74ae54-e73e-5003-bc70-270280b1ac71"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU29662
* code.text = "Mupirocin"
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* effectiveDateTime = "2018-12-27T08:40:00+01:00"
* performer[0].reference = "urn:uuid:17866303-950a-5bd0-9988-db71a1d07ec2"
* specimen.reference = "urn:uuid:e7b4b7c1-d4af-51e7-87c6-d38ecf4aae01"
* basedOn[0].reference = "urn:uuid:8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #264841006
* valueCodeableConcept.text = "I"

Instance: Inera1-3-7-Observation-g1a2r1d2
InstanceOf: SELabObservation
Usage: #inline
* id = "5f1f741b-0891-5d36-a0ba-1bf0a037909a"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06034
* code.text = "Klindamycin"
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* effectiveDateTime = "2018-12-27T08:40:00+01:00"
* performer[0].reference = "urn:uuid:17866303-950a-5bd0-9988-db71a1d07ec2"
* specimen.reference = "urn:uuid:e7b4b7c1-d4af-51e7-87c6-d38ecf4aae01"
* basedOn[0].reference = "urn:uuid:8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-7-Observation-g1a2r1d3
InstanceOf: SELabObservation
Usage: #inline
* id = "472f5132-fdaf-5859-9b66-8e69a6684930"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU07436
* code.text = "Sulfametoxazol+Trimetoprim"
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* effectiveDateTime = "2018-12-27T08:40:00+01:00"
* performer[0].reference = "urn:uuid:17866303-950a-5bd0-9988-db71a1d07ec2"
* specimen.reference = "urn:uuid:e7b4b7c1-d4af-51e7-87c6-d38ecf4aae01"
* basedOn[0].reference = "urn:uuid:8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-7-Observation-g1a2r1d4
InstanceOf: SELabObservation
Usage: #inline
* id = "3af672ae-6313-5b9e-8589-99c3aac5c7e0"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU07428
* code.text = "Rifampicin"
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* effectiveDateTime = "2018-12-27T08:40:00+01:00"
* performer[0].reference = "urn:uuid:17866303-950a-5bd0-9988-db71a1d07ec2"
* specimen.reference = "urn:uuid:e7b4b7c1-d4af-51e7-87c6-d38ecf4aae01"
* basedOn[0].reference = "urn:uuid:8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #30714006
* valueCodeableConcept.text = "R"

Instance: Inera1-3-7-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "3887e0d0-eb46-5da7-97a9-7bc402275c10"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-13"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU57736
* code.text = "Näsa—MRSA odling"
* subject.reference = "urn:uuid:bcf4e970-d7ca-5fed-a7d5-fd203959b145"
* effectiveDateTime = "2018-12-27T08:40:00+01:00"
* performer[0].reference = "urn:uuid:17866303-950a-5bd0-9988-db71a1d07ec2"
* specimen.reference = "urn:uuid:e7b4b7c1-d4af-51e7-87c6-d38ecf4aae01"
* basedOn[0].reference = "urn:uuid:8ab99ef6-bf4f-516c-9831-bb8026377ffa"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #703725008
* method.text = "odling"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #115329001
* valueCodeableConcept.text = "meticillinresistenta Staphylococcus aureus"
* hasMember[0].reference = "urn:uuid:8b74ae54-e73e-5003-bc70-270280b1ac71"
* hasMember[1].reference = "urn:uuid:5f1f741b-0891-5d36-a0ba-1bf0a037909a"
* hasMember[2].reference = "urn:uuid:472f5132-fdaf-5859-9b66-8e69a6684930"
* hasMember[3].reference = "urn:uuid:3af672ae-6313-5b9e-8589-99c3aac5c7e0"
