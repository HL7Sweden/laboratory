// Generated from the GLOO 4 XML in Inera's example 1.3.2 Sårodling med resistensbestämning (SIR & MIC).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354624412/1.3.2+S+rodling+med+resistensbest+mning+SIR+MIC
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-3-2
InstanceOf: Bundle
Title: "Inera 1.3.2 Sårodling med resistensbestämning (SIR & MIC)"
Description: "Example 1.3.2 *Sårodling med resistensbestämning (SIR & MIC)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format B, clinical scenario B-E02. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354624412/1.3.2+S+rodling+med+resistensbest+mning+SIR+MIC"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3d4f31b1-1ba6-5e1b-9956-4280cd1b4e0f"
* type = #document
* timestamp = "2022-01-04T08:15:00+01:00"
* entry[0].fullUrl = "urn:uuid:75036a0e-844c-5920-a252-36f8a29a04e5"
* entry[0].resource = Inera1-3-2-Composition
* entry[1].fullUrl = "urn:uuid:9f61f29b-fdfe-536a-9e50-33832dfd1385"
* entry[1].resource = Inera1-3-2-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* entry[2].resource = Inera1-3-2-Patient-1
* entry[3].fullUrl = "urn:uuid:10c068cb-3123-5540-a89d-d0613dfae5ba"
* entry[3].resource = Inera1-3-2-Organization-lab
* entry[4].fullUrl = "urn:uuid:65f55dd7-f715-50ad-b93d-9106281f07be"
* entry[4].resource = Inera1-3-2-Organization-recipient
* entry[5].fullUrl = "urn:uuid:f9a0b7d4-650c-541f-8239-d0e660bdcae3"
* entry[5].resource = Inera1-3-2-Organization-requester
* entry[6].fullUrl = "urn:uuid:698fe937-5371-5f8b-a943-9386c0cfe75c"
* entry[6].resource = Inera1-3-2-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:467b6f9e-5e0b-5f2e-9eea-f171ca1ff76c"
* entry[7].resource = Inera1-3-2-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:1378a14c-b366-51d8-ae2c-3c69c91ca546"
* entry[8].resource = Inera1-3-2-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:321dcd8a-a74b-560c-a9d8-67817028c1fd"
* entry[9].resource = Inera1-3-2-Specimen-1
* entry[10].fullUrl = "urn:uuid:c6f021a5-22af-5092-a706-a1e26ab9b406"
* entry[10].resource = Inera1-3-2-Observation-g1a1r1d1
* entry[11].fullUrl = "urn:uuid:cc81fc60-ee2b-5991-a481-4d873d0ce31b"
* entry[11].resource = Inera1-3-2-Observation-g1a1r1d2
* entry[12].fullUrl = "urn:uuid:b0a76a33-dcab-5025-accf-f24ea8825632"
* entry[12].resource = Inera1-3-2-Observation-g1a1r1d3
* entry[13].fullUrl = "urn:uuid:ab6a1474-6ce4-5cad-bf9d-d94e6b07c9e5"
* entry[13].resource = Inera1-3-2-Observation-g1a1r1d4
* entry[14].fullUrl = "urn:uuid:85fd5b85-1cc1-5b47-957f-7cf6653a4f6a"
* entry[14].resource = Inera1-3-2-Observation-g1a1r1d5
* entry[15].fullUrl = "urn:uuid:d44e039a-e35e-5935-b0b8-ea530b41b516"
* entry[15].resource = Inera1-3-2-Observation-g1a1r1d6
* entry[16].fullUrl = "urn:uuid:56df5c3d-7f04-5dd0-a663-91d345e19072"
* entry[16].resource = Inera1-3-2-Observation-g1a1

Instance: Inera1-3-2-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "75036a0e-844c-5920-a252-36f8a29a04e5"
* extension[informationRecipient].valueReference.reference = "urn:uuid:65f55dd7-f715-50ad-b93d-9106281f07be"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:9f61f29b-fdfe-536a-9e50-33832dfd1385"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-8"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* date = "2022-01-04T08:15:00+01:00"
* author[0].reference = "urn:uuid:10c068cb-3123-5540-a89d-d0613dfae5ba"
* title = "Laboratoriesvar – Sårodling med resistensbestämning (SIR & MIC)"
* section[0].title = "Sårodling"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>Sårv—Bakterieodling</td><td>Staphylococcus aureus</td></tr><tr><td>    Ciprofloxacin</td><td>I</td></tr><tr><td>    Meropenem</td><td>R</td></tr><tr><td>    Meropenem (MIC)</td><td>1 mg/L</td></tr><tr><td>    Piperacillin+Tazobaktam</td><td>I</td></tr><tr><td>    Piperacillin+Tazobakta (MIC)</td><td>10 mg/L</td></tr><tr><td>    Tobramycin (MIC)</td><td>1,5 mg/L</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:56df5c3d-7f04-5dd0-a663-91d345e19072"

Instance: Inera1-3-2-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "9f61f29b-fdfe-536a-9e50-33832dfd1385"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:75036a0e-844c-5920-a252-36f8a29a04e5"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-8"
* basedOn[0].reference = "urn:uuid:1378a14c-b366-51d8-ae2c-3c69c91ca546"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* issued = "2022-01-04T08:15:00+01:00"
* performer[0].reference = "urn:uuid:10c068cb-3123-5540-a89d-d0613dfae5ba"
* specimen[0].reference = "urn:uuid:321dcd8a-a74b-560c-a9d8-67817028c1fd"
* result[0].reference = "urn:uuid:56df5c3d-7f04-5dd0-a663-91d345e19072"

Instance: Inera1-3-2-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "a63dcc96-8403-5625-96b2-484bee102be3"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-3-2-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "10c068cb-3123-5540-a89d-d0613dfae5ba"
* name = "Laboratoriemedicin Östergötland"
* telecom[0].system = #phone
* telecom[0].value = "026-155555"

Instance: Inera1-3-2-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "65f55dd7-f715-50ad-b93d-9106281f07be"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Infektionsavdelning, Östergötland"

Instance: Inera1-3-2-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "f9a0b7d4-650c-541f-8239-d0e660bdcae3"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Infektionsavdelning, Östergötland"

Instance: Inera1-3-2-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "698fe937-5371-5f8b-a943-9386c0cfe75c"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Johan Nilsson"

Instance: Inera1-3-2-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "467b6f9e-5e0b-5f2e-9eea-f171ca1ff76c"
* practitioner.reference = "urn:uuid:698fe937-5371-5f8b-a943-9386c0cfe75c"
* organization.reference = "urn:uuid:f9a0b7d4-650c-541f-8239-d0e660bdcae3"
* code[0].text = "Läkare"

Instance: Inera1-3-2-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "1378a14c-b366-51d8-ae2c-3c69c91ca546"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-8"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* authoredOn = "2022-01-04T08:15:00+01:00"
* requester.reference = "urn:uuid:467b6f9e-5e0b-5f2e-9eea-f171ca1ff76c"

Instance: Inera1-3-2-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "321dcd8a-a74b-560c-a9d8-67817028c1fd"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #122566000
* type.text = "sårsekret"
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* request[0].reference = "urn:uuid:1378a14c-b366-51d8-ae2c-3c69c91ca546"
* collection.collectedDateTime = "2022-01-04T08:15:00+01:00"
* collection.bodySite.text = "vänster knä"

Instance: Inera1-3-2-Observation-g1a1r1d1
InstanceOf: SELabObservation
Usage: #inline
* id = "c6f021a5-22af-5092-a706-a1e26ab9b406"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06049
* code.text = "Ciprofloxacin"
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* effectiveDateTime = "2022-01-04T08:15:00+01:00"
* performer[0].reference = "urn:uuid:10c068cb-3123-5540-a89d-d0613dfae5ba"
* specimen.reference = "urn:uuid:321dcd8a-a74b-560c-a9d8-67817028c1fd"
* basedOn[0].reference = "urn:uuid:1378a14c-b366-51d8-ae2c-3c69c91ca546"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #264841006
* valueCodeableConcept.text = "I"

Instance: Inera1-3-2-Observation-g1a1r1d2
InstanceOf: SELabObservation
Usage: #inline
* id = "cc81fc60-ee2b-5991-a481-4d873d0ce31b"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06037
* code.text = "Meropenem"
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* effectiveDateTime = "2022-01-04T08:15:00+01:00"
* performer[0].reference = "urn:uuid:10c068cb-3123-5540-a89d-d0613dfae5ba"
* specimen.reference = "urn:uuid:321dcd8a-a74b-560c-a9d8-67817028c1fd"
* basedOn[0].reference = "urn:uuid:1378a14c-b366-51d8-ae2c-3c69c91ca546"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #30714006
* valueCodeableConcept.text = "R"

Instance: Inera1-3-2-Observation-g1a1r1d3
InstanceOf: SELabObservation
Usage: #inline
* id = "b0a76a33-dcab-5025-accf-f24ea8825632"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU54390
* code.text = "Meropenem (MIC)"
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* effectiveDateTime = "2022-01-04T08:15:00+01:00"
* performer[0].reference = "urn:uuid:10c068cb-3123-5540-a89d-d0613dfae5ba"
* specimen.reference = "urn:uuid:321dcd8a-a74b-560c-a9d8-67817028c1fd"
* basedOn[0].reference = "urn:uuid:1378a14c-b366-51d8-ae2c-3c69c91ca546"
* valueQuantity.value = 1
* valueQuantity.unit = "mg/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mg/L

Instance: Inera1-3-2-Observation-g1a1r1d4
InstanceOf: SELabObservation
Usage: #inline
* id = "ab6a1474-6ce4-5cad-bf9d-d94e6b07c9e5"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU07424
* code.text = "Piperacillin+Tazobaktam"
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* effectiveDateTime = "2022-01-04T08:15:00+01:00"
* performer[0].reference = "urn:uuid:10c068cb-3123-5540-a89d-d0613dfae5ba"
* specimen.reference = "urn:uuid:321dcd8a-a74b-560c-a9d8-67817028c1fd"
* basedOn[0].reference = "urn:uuid:1378a14c-b366-51d8-ae2c-3c69c91ca546"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #264841006
* valueCodeableConcept.text = "I"

Instance: Inera1-3-2-Observation-g1a1r1d5
InstanceOf: SELabObservation
Usage: #inline
* id = "85fd5b85-1cc1-5b47-957f-7cf6653a4f6a"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU54397
* code.text = "Piperacillin+Tazobakta (MIC)"
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* effectiveDateTime = "2022-01-04T08:15:00+01:00"
* performer[0].reference = "urn:uuid:10c068cb-3123-5540-a89d-d0613dfae5ba"
* specimen.reference = "urn:uuid:321dcd8a-a74b-560c-a9d8-67817028c1fd"
* basedOn[0].reference = "urn:uuid:1378a14c-b366-51d8-ae2c-3c69c91ca546"
* valueQuantity.value = 10
* valueQuantity.unit = "mg/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mg/L
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #264841006
* interpretation[0].text = "I"

Instance: Inera1-3-2-Observation-g1a1r1d6
InstanceOf: SELabObservation
Usage: #inline
* id = "d44e039a-e35e-5935-b0b8-ea530b41b516"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU54402
* code.text = "Tobramycin (MIC)"
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* effectiveDateTime = "2022-01-04T08:15:00+01:00"
* performer[0].reference = "urn:uuid:10c068cb-3123-5540-a89d-d0613dfae5ba"
* specimen.reference = "urn:uuid:321dcd8a-a74b-560c-a9d8-67817028c1fd"
* basedOn[0].reference = "urn:uuid:1378a14c-b366-51d8-ae2c-3c69c91ca546"
* valueQuantity.value = 1.5
* valueQuantity.unit = "mg/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mg/L
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #131196009
* interpretation[0].text = "S"
* note[+].text = "Ges ofta med andra antibiotika"

Instance: Inera1-3-2-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "56df5c3d-7f04-5dd0-a663-91d345e19072"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-8"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12304
* code.text = "Sårv—Bakterieodling"
* subject.reference = "urn:uuid:a63dcc96-8403-5625-96b2-484bee102be3"
* effectiveDateTime = "2022-01-04T08:15:00+01:00"
* performer[0].reference = "urn:uuid:10c068cb-3123-5540-a89d-d0613dfae5ba"
* specimen.reference = "urn:uuid:321dcd8a-a74b-560c-a9d8-67817028c1fd"
* basedOn[0].reference = "urn:uuid:1378a14c-b366-51d8-ae2c-3c69c91ca546"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #703725008
* method.text = "odling"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #3092008
* valueCodeableConcept.text = "Staphylococcus aureus"
* hasMember[0].reference = "urn:uuid:c6f021a5-22af-5092-a706-a1e26ab9b406"
* hasMember[1].reference = "urn:uuid:cc81fc60-ee2b-5991-a481-4d873d0ce31b"
* hasMember[2].reference = "urn:uuid:b0a76a33-dcab-5025-accf-f24ea8825632"
* hasMember[3].reference = "urn:uuid:ab6a1474-6ce4-5cad-bf9d-d94e6b07c9e5"
* hasMember[4].reference = "urn:uuid:85fd5b85-1cc1-5b47-957f-7cf6653a4f6a"
* hasMember[5].reference = "urn:uuid:d44e039a-e35e-5935-b0b8-ea530b41b516"
