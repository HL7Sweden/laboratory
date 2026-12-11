// Generated from the GLOO 4 XML in Inera's example 1.3.1 Sårodling med resistensbestämning- 2 fynd (SIR & MIC).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3269886304/1.3.1+S+rodling+med+resistensbest+mning-+2+fynd+SIR+MIC
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-3-1
InstanceOf: Bundle
Title: "Inera 1.3.1 Sårodling med resistensbestämning- 2 fynd (SIR & MIC)"
Description: "Example 1.3.1 *Sårodling med resistensbestämning- 2 fynd (SIR & MIC)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format B. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3269886304/1.3.1+S+rodling+med+resistensbest+mning-+2+fynd+SIR+MIC"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:fc7f57cb-fe4e-5fb1-968f-b80cdc9dab62"
* type = #document
* timestamp = "2019-07-10T11:02:00+02:00"
* entry[0].fullUrl = "urn:uuid:5e273b81-a3a2-5633-b5a8-4c520ed15c38"
* entry[0].resource = Inera1-3-1-Composition
* entry[1].fullUrl = "urn:uuid:aba544c9-fb20-5b22-a978-e8581d05a388"
* entry[1].resource = Inera1-3-1-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* entry[2].resource = Inera1-3-1-Patient-1
* entry[3].fullUrl = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* entry[3].resource = Inera1-3-1-Organization-lab
* entry[4].fullUrl = "urn:uuid:5c558d0f-2115-5b42-b069-bf1ee95ef77e"
* entry[4].resource = Inera1-3-1-Organization-recipient
* entry[5].fullUrl = "urn:uuid:dcd49378-ae01-5259-95b2-60551d64c1bf"
* entry[5].resource = Inera1-3-1-Organization-requester
* entry[6].fullUrl = "urn:uuid:05964ab3-cd6d-5b00-a574-6a7d662ecc1c"
* entry[6].resource = Inera1-3-1-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:c2e4cd9f-86bd-56de-935b-ea17df9bfc72"
* entry[7].resource = Inera1-3-1-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* entry[8].resource = Inera1-3-1-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* entry[9].resource = Inera1-3-1-Specimen-1
* entry[10].fullUrl = "urn:uuid:80e1863b-6538-5520-a272-d8854cb27aaf"
* entry[10].resource = Inera1-3-1-Observation-g1a1r1d1
* entry[11].fullUrl = "urn:uuid:29769e02-0425-5f5a-a524-3a208f8a13be"
* entry[11].resource = Inera1-3-1-Observation-g1a1r1d2
* entry[12].fullUrl = "urn:uuid:ae749bb0-5110-5d2e-91c8-6b1fe120411d"
* entry[12].resource = Inera1-3-1-Observation-g1a1r1d3
* entry[13].fullUrl = "urn:uuid:51614599-a1ee-50e4-ba80-e4e7f79e8fd4"
* entry[13].resource = Inera1-3-1-Observation-g1a1r1d4
* entry[14].fullUrl = "urn:uuid:432030d7-5ee9-584d-bc0c-dd47193aead0"
* entry[14].resource = Inera1-3-1-Observation-g1a1r1
* entry[15].fullUrl = "urn:uuid:7df9af50-81e7-5691-9adc-245e8b284019"
* entry[15].resource = Inera1-3-1-Observation-g1a1r2d1
* entry[16].fullUrl = "urn:uuid:44737815-a725-52b2-befc-98934c5d761d"
* entry[16].resource = Inera1-3-1-Observation-g1a1r2d2
* entry[17].fullUrl = "urn:uuid:e7503e18-5c52-5a8e-b4b2-e4f7fafb1222"
* entry[17].resource = Inera1-3-1-Observation-g1a1r2d3
* entry[18].fullUrl = "urn:uuid:acef7802-d8fd-5717-93a3-de57acdc0408"
* entry[18].resource = Inera1-3-1-Observation-g1a1r2d4
* entry[19].fullUrl = "urn:uuid:90e35025-3085-5ef4-a4a4-90aca3a856e6"
* entry[19].resource = Inera1-3-1-Observation-g1a1r2d5
* entry[20].fullUrl = "urn:uuid:0ce67ac4-9cdc-58cc-ab5b-eefda0d313ef"
* entry[20].resource = Inera1-3-1-Observation-g1a1r2
* entry[21].fullUrl = "urn:uuid:1a5f8d9d-337b-5c44-8260-89a1e6fba84b"
* entry[21].resource = Inera1-3-1-Observation-g1a1

Instance: Inera1-3-1-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "5e273b81-a3a2-5633-b5a8-4c520ed15c38"
* extension[informationRecipient].valueReference.reference = "urn:uuid:5c558d0f-2115-5b42-b069-bf1ee95ef77e"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:aba544c9-fb20-5b22-a978-e8581d05a388"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-6"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* date = "2019-07-10T11:02:00+02:00"
* author[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* title = "Laboratoriesvar – Sårodling med resistensbestämning- 2 fynd (SIR & MIC)"
* section[0].title = "SÅR/SEKRET ODLING 1"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>Sårv—Bakterieodling</td><td></td></tr><tr><td>  Sårv—Bakterieodling</td><td>Växt av Staphylococcus aureus</td></tr><tr><td>    Betalaktamresistenta pc</td><td>S</td></tr><tr><td>    Fusidinsyra</td><td>S</td></tr><tr><td>    Gentamicin</td><td>S</td></tr><tr><td>    Klindamycin</td><td>S</td></tr><tr><td>  Sårv—Bakterieodling</td><td>Växt av E.coli</td></tr><tr><td>    Cefotaxim</td><td>S</td></tr><tr><td>    Cefuroxim</td><td>S</td></tr><tr><td>    Ciprofloxacin</td><td>0,24 mg/L</td></tr><tr><td>    Gentamicin</td><td>S</td></tr><tr><td>    Sulfametoxazol+Trimetoprim</td><td>S</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:1a5f8d9d-337b-5c44-8260-89a1e6fba84b"

Instance: Inera1-3-1-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "aba544c9-fb20-5b22-a978-e8581d05a388"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:5e273b81-a3a2-5633-b5a8-4c520ed15c38"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* issued = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen[0].reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* result[0].reference = "urn:uuid:1a5f8d9d-337b-5c44-8260-89a1e6fba84b"

Instance: Inera1-3-1-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-3-1-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "01804bb3-a58f-5d76-b717-94da677aae85"
* name = "Laboratoriemedicin Kalmar"
* telecom[0].system = #phone
* telecom[0].value = "0480-123 456 789"

Instance: Inera1-3-1-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "5c558d0f-2115-5b42-b069-bf1ee95ef77e"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Ortopedisk avdelning, Kalmar"

Instance: Inera1-3-1-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "dcd49378-ae01-5259-95b2-60551d64c1bf"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Ortopedisk avdelning, Kalmar"

Instance: Inera1-3-1-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "05964ab3-cd6d-5b00-a574-6a7d662ecc1c"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Emma Olsson"

Instance: Inera1-3-1-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "c2e4cd9f-86bd-56de-935b-ea17df9bfc72"
* practitioner.reference = "urn:uuid:05964ab3-cd6d-5b00-a574-6a7d662ecc1c"
* organization.reference = "urn:uuid:dcd49378-ae01-5259-95b2-60551d64c1bf"
* code[0].text = "Läkare"

Instance: Inera1-3-1-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-6"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* authoredOn = "2019-07-10T11:02:00+02:00"
* requester.reference = "urn:uuid:c2e4cd9f-86bd-56de-935b-ea17df9bfc72"

Instance: Inera1-3-1-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #122566000
* type.text = "sårsekret"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* request[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* collection.collectedDateTime = "2019-07-10T11:02:00+02:00"
* collection.bodySite.coding[0].system = "http://snomed.info/sct"
* collection.bodySite.coding[0].version = "http://snomed.info/sct/45991000052106"
* collection.bodySite.coding[0].code = #7769000
* collection.bodySite.text = "höger fot"

Instance: Inera1-3-1-Observation-g1a1r1d1
InstanceOf: SELabObservation
Usage: #inline
* id = "80e1863b-6538-5520-a272-d8854cb27aaf"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU59212
* code.text = "Betalaktamresistenta pc"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-1-Observation-g1a1r1d2
InstanceOf: SELabObservation
Usage: #inline
* id = "29769e02-0425-5f5a-a524-3a208f8a13be"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06030
* code.text = "Fusidinsyra"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-1-Observation-g1a1r1d3
InstanceOf: SELabObservation
Usage: #inline
* id = "ae749bb0-5110-5d2e-91c8-6b1fe120411d"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06046
* code.text = "Gentamicin"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-1-Observation-g1a1r1d4
InstanceOf: SELabObservation
Usage: #inline
* id = "51614599-a1ee-50e4-ba80-e4e7f79e8fd4"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06034
* code.text = "Klindamycin"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-1-Observation-g1a1r1
InstanceOf: SELabObservation
Usage: #inline
* id = "432030d7-5ee9-584d-bc0c-dd47193aead0"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12304
* code.text = "Sårv—Bakterieodling"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueString = "Växt av Staphylococcus aureus"
* hasMember[0].reference = "urn:uuid:80e1863b-6538-5520-a272-d8854cb27aaf"
* hasMember[1].reference = "urn:uuid:29769e02-0425-5f5a-a524-3a208f8a13be"
* hasMember[2].reference = "urn:uuid:ae749bb0-5110-5d2e-91c8-6b1fe120411d"
* hasMember[3].reference = "urn:uuid:51614599-a1ee-50e4-ba80-e4e7f79e8fd4"

Instance: Inera1-3-1-Observation-g1a1r2d1
InstanceOf: SELabObservation
Usage: #inline
* id = "7df9af50-81e7-5691-9adc-245e8b284019"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06015
* code.text = "Cefotaxim"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-1-Observation-g1a1r2d2
InstanceOf: SELabObservation
Usage: #inline
* id = "44737815-a725-52b2-befc-98934c5d761d"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06021
* code.text = "Cefuroxim"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-1-Observation-g1a1r2d3
InstanceOf: SELabObservation
Usage: #inline
* id = "e7503e18-5c52-5a8e-b4b2-e4f7fafb1222"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU54378
* code.text = "Ciprofloxacin"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueQuantity.value = 0.24
* valueQuantity.unit = "mg/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mg/L
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #131196009
* interpretation[0].text = "S"
* note[+].text = "kommentar till känslighet"

Instance: Inera1-3-1-Observation-g1a1r2d4
InstanceOf: SELabObservation
Usage: #inline
* id = "acef7802-d8fd-5717-93a3-de57acdc0408"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06046
* code.text = "Gentamicin"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-1-Observation-g1a1r2d5
InstanceOf: SELabObservation
Usage: #inline
* id = "90e35025-3085-5ef4-a4a4-90aca3a856e6"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU07436
* code.text = "Sulfametoxazol+Trimetoprim"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-1-Observation-g1a1r2
InstanceOf: SELabObservation
Usage: #inline
* id = "0ce67ac4-9cdc-58cc-ab5b-eefda0d313ef"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12304
* code.text = "Sårv—Bakterieodling"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* valueString = "Växt av E.coli"
* hasMember[0].reference = "urn:uuid:7df9af50-81e7-5691-9adc-245e8b284019"
* hasMember[1].reference = "urn:uuid:44737815-a725-52b2-befc-98934c5d761d"
* hasMember[2].reference = "urn:uuid:e7503e18-5c52-5a8e-b4b2-e4f7fafb1222"
* hasMember[3].reference = "urn:uuid:acef7802-d8fd-5717-93a3-de57acdc0408"
* hasMember[4].reference = "urn:uuid:90e35025-3085-5ef4-a4a4-90aca3a856e6"

Instance: Inera1-3-1-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "1a5f8d9d-337b-5c44-8260-89a1e6fba84b"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-6"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12304
* code.text = "Sårv—Bakterieodling"
* subject.reference = "urn:uuid:dc1bcdac-7c04-50f3-80b5-3f661d65f2c6"
* effectiveDateTime = "2019-07-10T11:02:00+02:00"
* performer[0].reference = "urn:uuid:01804bb3-a58f-5d76-b717-94da677aae85"
* specimen.reference = "urn:uuid:db3eedda-f0ac-530c-aa9f-8aa6610648c6"
* basedOn[0].reference = "urn:uuid:669e2b68-1f3d-5b56-b351-5a5bad2b4a96"
* extension[accredited].valueBoolean = true
* hasMember[0].reference = "urn:uuid:432030d7-5ee9-584d-bc0c-dd47193aead0"
* hasMember[1].reference = "urn:uuid:0ce67ac4-9cdc-58cc-ab5b-eefda0d313ef"
