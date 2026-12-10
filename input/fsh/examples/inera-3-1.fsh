// Generated from the GLOO 4 XML in Inera's example 3.1 Droger: screening och verifiering av amfetaminer.
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3515187334/3.1+Droger+screening+och+verifiering+av+amfetaminer
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-3-1
InstanceOf: Bundle
Title: "Inera 3.1 Droger: screening och verifiering av amfetaminer"
Description: "Example 3.1 *Droger: screening och verifiering av amfetaminer* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A, clinical scenario A-E08. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3515187334/3.1+Droger+screening+och+verifiering+av+amfetaminer"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:9ec52102-9706-5087-876a-1b095dbb6e8d"
* type = #document
* timestamp = "2018-04-05T08:25:00+02:00"
* entry[0].fullUrl = "urn:uuid:b88dbf0e-d2bb-5223-98ca-957c8c043d16"
* entry[0].resource = Inera3-1-Composition
* entry[1].fullUrl = "urn:uuid:ba6fdc9b-5d1a-5698-9f3e-902f97d8f36d"
* entry[1].resource = Inera3-1-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* entry[2].resource = Inera3-1-Patient-1
* entry[3].fullUrl = "urn:uuid:0e180459-32b1-512e-aaed-93e79403bc52"
* entry[3].resource = Inera3-1-Organization-lab
* entry[4].fullUrl = "urn:uuid:24fa1baf-14a1-5913-9370-f932df38599a"
* entry[4].resource = Inera3-1-Organization-recipient
* entry[5].fullUrl = "urn:uuid:b4d73019-bce0-55a3-a5be-5549595d209b"
* entry[5].resource = Inera3-1-Organization-requester
* entry[6].fullUrl = "urn:uuid:76c7bd6f-0b94-5063-b082-0661d51798dc"
* entry[6].resource = Inera3-1-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:3fb3ebfc-9f7d-52f1-80d2-26d485f40115"
* entry[7].resource = Inera3-1-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* entry[8].resource = Inera3-1-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:70202d43-429e-5a25-85e9-6de88cfe8449"
* entry[9].resource = Inera3-1-Practitioner-author
* entry[10].fullUrl = "urn:uuid:3362473e-4ca4-5b27-b4ed-319ac2c2d0eb"
* entry[10].resource = Inera3-1-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:ad9b2b2e-5bc5-5965-8e73-870bcd251658"
* entry[11].resource = Inera3-1-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:808a76e7-1f10-5b3e-bb10-0ce18f910c1c"
* entry[12].resource = Inera3-1-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* entry[13].resource = Inera3-1-Specimen-1
* entry[14].fullUrl = "urn:uuid:9d5a8073-b6f4-5ba2-8935-0d0fea842ba3"
* entry[14].resource = Inera3-1-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:68d2a3d1-0c76-537f-ad4d-1b3db7c14adb"
* entry[15].resource = Inera3-1-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:109b6599-3d54-5936-83a3-ec475d088c29"
* entry[16].resource = Inera3-1-Observation-g1a3
* entry[17].fullUrl = "urn:uuid:d7a41760-ef46-5918-b103-192caa17508a"
* entry[17].resource = Inera3-1-Observation-g1a4
* entry[18].fullUrl = "urn:uuid:ac772f0e-883d-572a-a06a-0aa636427b0f"
* entry[18].resource = Inera3-1-Observation-g1a5
* entry[19].fullUrl = "urn:uuid:426eafee-eb0d-58d4-9dd9-7da2a45c2076"
* entry[19].resource = Inera3-1-Observation-g1a6
* entry[20].fullUrl = "urn:uuid:648c014e-3a89-569e-957b-293c792f4d5b"
* entry[20].resource = Inera3-1-Observation-g1a7
* entry[21].fullUrl = "urn:uuid:94e5e629-e7ef-57d0-b047-b3ab4ba51034"
* entry[21].resource = Inera3-1-Observation-g1a8

Instance: Inera3-1-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "b88dbf0e-d2bb-5223-98ca-957c8c043d16"
* extension[informationRecipient].valueReference.reference = "urn:uuid:24fa1baf-14a1-5913-9370-f932df38599a"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:ba6fdc9b-5d1a-5698-9f3e-902f97d8f36d"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-20"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* date = "2018-04-05T08:25:00+02:00"
* author[0].reference = "urn:uuid:3362473e-4ca4-5b27-b4ed-319ac2c2d0eb"
* title = "Laboratoriesvar – Droger: screening och verifiering av amfetaminer"
* attester[0].mode = #legal
* attester[0].time = "2018-04-06T08:25:00+02:00"
* attester[0].party.reference = "urn:uuid:808a76e7-1f10-5b3e-bb10-0ce18f910c1c"
* section[0].title = "Provsvar"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>U—Amfetaminer (screen)</td><td>positiv</td></tr><tr><td>U—Amfetaminer (verif)</td><td>positiv</td></tr><tr><td>U—Amfetamin (verif)</td><td>positiv</td></tr><tr><td>U—Amfetamin</td><td>&gt;5000 ng/mL</td></tr><tr><td>U—Metamfetamin (verif)</td><td>negativ</td></tr><tr><td>U—MDA (verif)</td><td>negativ</td></tr><tr><td>U—MDMA (verif)</td><td>negativ</td></tr><tr><td>U—MDEA (verif)</td><td>negativ</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:9d5a8073-b6f4-5ba2-8935-0d0fea842ba3"
* section[0].entry[1].reference = "urn:uuid:68d2a3d1-0c76-537f-ad4d-1b3db7c14adb"
* section[0].entry[2].reference = "urn:uuid:109b6599-3d54-5936-83a3-ec475d088c29"
* section[0].entry[3].reference = "urn:uuid:d7a41760-ef46-5918-b103-192caa17508a"
* section[0].entry[4].reference = "urn:uuid:ac772f0e-883d-572a-a06a-0aa636427b0f"
* section[0].entry[5].reference = "urn:uuid:426eafee-eb0d-58d4-9dd9-7da2a45c2076"
* section[0].entry[6].reference = "urn:uuid:648c014e-3a89-569e-957b-293c792f4d5b"
* section[0].entry[7].reference = "urn:uuid:94e5e629-e7ef-57d0-b047-b3ab4ba51034"

Instance: Inera3-1-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "ba6fdc9b-5d1a-5698-9f3e-902f97d8f36d"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:b88dbf0e-d2bb-5223-98ca-957c8c043d16"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-20"
* identifier[1].value = "LAB-IDENTIFIER-20"
* basedOn[0].reference = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* issued = "2018-04-05T08:25:00+02:00"
* performer[0].reference = "urn:uuid:0e180459-32b1-512e-aaed-93e79403bc52"
* specimen[0].reference = "urn:uuid:1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* result[0].reference = "urn:uuid:9d5a8073-b6f4-5ba2-8935-0d0fea842ba3"
* result[1].reference = "urn:uuid:68d2a3d1-0c76-537f-ad4d-1b3db7c14adb"
* result[2].reference = "urn:uuid:109b6599-3d54-5936-83a3-ec475d088c29"
* result[3].reference = "urn:uuid:d7a41760-ef46-5918-b103-192caa17508a"
* result[4].reference = "urn:uuid:ac772f0e-883d-572a-a06a-0aa636427b0f"
* result[5].reference = "urn:uuid:426eafee-eb0d-58d4-9dd9-7da2a45c2076"
* result[6].reference = "urn:uuid:648c014e-3a89-569e-957b-293c792f4d5b"
* result[7].reference = "urn:uuid:94e5e629-e7ef-57d0-b047-b3ab4ba51034"

Instance: Inera3-1-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera3-1-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "0e180459-32b1-512e-aaed-93e79403bc52"
* name = "Laboratoriemedicin Västerbotten"
* telecom[0].system = #phone
* telecom[0].value = "090-123 456 789"

Instance: Inera3-1-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "24fa1baf-14a1-5913-9370-f932df38599a"
* name = "Smärtmottagning, Västerbotten"

Instance: Inera3-1-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "b4d73019-bce0-55a3-a5be-5549595d209b"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Smärtmottagning, Västerbotten"

Instance: Inera3-1-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "76c7bd6f-0b94-5063-b082-0661d51798dc"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Karl Larsson"

Instance: Inera3-1-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "3fb3ebfc-9f7d-52f1-80d2-26d485f40115"
* practitioner.reference = "urn:uuid:76c7bd6f-0b94-5063-b082-0661d51798dc"
* organization.reference = "urn:uuid:b4d73019-bce0-55a3-a5be-5549595d209b"
* code[0].text = "Läkare"

Instance: Inera3-1-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "dd68020e-9891-5a23-be54-39857cd15258"
* identifier[0].value = "RID-20"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* authoredOn = "2018-04-05T08:25:00+02:00"
* requester.reference = "urn:uuid:3fb3ebfc-9f7d-52f1-80d2-26d485f40115"
* reasonCode[0].text = "Amfetamin?"

Instance: Inera3-1-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "70202d43-429e-5a25-85e9-6de88cfe8449"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera3-1-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "3362473e-4ca4-5b27-b4ed-319ac2c2d0eb"
* practitioner.reference = "urn:uuid:70202d43-429e-5a25-85e9-6de88cfe8449"
* code[0].text = "Läkare"

Instance: Inera3-1-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "ad9b2b2e-5bc5-5965-8e73-870bcd251658"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera3-1-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "808a76e7-1f10-5b3e-bb10-0ce18f910c1c"
* practitioner.reference = "urn:uuid:ad9b2b2e-5bc5-5965-8e73-870bcd251658"
* code[0].text = "Läkare"

Instance: Inera3-1-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #122575003
* type.text = "urin"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* request[0].reference = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* collection.collectedDateTime = "2018-04-05T08:25:00+02:00"

Instance: Inera3-1-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "9d5a8073-b6f4-5ba2-8935-0d0fea842ba3"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-20"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU08960
* code.text = "U—Amfetaminer (screen)"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* effectiveDateTime = "2018-04-05T08:25:00+02:00"
* issued = "2018-04-06T09:15:00+02:00"
* performer[0].reference = "urn:uuid:0e180459-32b1-512e-aaed-93e79403bc52"
* specimen.reference = "urn:uuid:1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* basedOn[0].reference = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"
* note[+].text = "Gränsnivå för positiv, 500 ng/mL.Avvakta verifiering"

Instance: Inera3-1-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "68d2a3d1-0c76-537f-ad4d-1b3db7c14adb"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-20"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "urn:oid:1.2.752.108.1"
* code.coding[0].code = #SWE05173
* code.text = "U—Amfetaminer (verif)"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* effectiveDateTime = "2018-04-05T08:25:00+02:00"
* issued = "2018-04-13T17:24:00+02:00"
* performer[0].reference = "urn:uuid:0e180459-32b1-512e-aaed-93e79403bc52"
* specimen.reference = "urn:uuid:1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* basedOn[0].reference = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"
* note[+].text = "Verifikation av U-Amfetaminer positiv. Gränsvärde: 200 ng/mL. Amfetamin påvisat vid verifiering"

Instance: Inera3-1-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "109b6599-3d54-5936-83a3-ec475d088c29"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-20"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU18177
* code.text = "U—Amfetamin (verif)"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* effectiveDateTime = "2018-04-05T08:25:00+02:00"
* issued = "2018-04-13T17:40:00+02:00"
* performer[0].reference = "urn:uuid:0e180459-32b1-512e-aaed-93e79403bc52"
* specimen.reference = "urn:uuid:1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* basedOn[0].reference = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"

Instance: Inera3-1-Observation-g1a4
InstanceOf: SELabObservation
Usage: #inline
* id = "d7a41760-ef46-5918-b103-192caa17508a"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-20"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU23111
* code.text = "U—Amfetamin"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* effectiveDateTime = "2018-04-05T08:25:00+02:00"
* issued = "2018-04-13T17:42:00+02:00"
* performer[0].reference = "urn:uuid:0e180459-32b1-512e-aaed-93e79403bc52"
* specimen.reference = "urn:uuid:1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* basedOn[0].reference = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 5000
* valueQuantity.unit = "ng/mL"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #ng/mL
* valueQuantity.comparator = #">"
* note[+].text = "Positiv"

Instance: Inera3-1-Observation-g1a5
InstanceOf: SELabObservation
Usage: #inline
* id = "ac772f0e-883d-572a-a06a-0aa636427b0f"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-20"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU27991
* code.text = "U—Metamfetamin (verif)"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* effectiveDateTime = "2018-04-05T08:25:00+02:00"
* issued = "2018-04-13T17:47:00+02:00"
* performer[0].reference = "urn:uuid:0e180459-32b1-512e-aaed-93e79403bc52"
* specimen.reference = "urn:uuid:1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* basedOn[0].reference = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera3-1-Observation-g1a6
InstanceOf: SELabObservation
Usage: #inline
* id = "426eafee-eb0d-58d4-9dd9-7da2a45c2076"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-20"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "urn:oid:1.2.752.108.1"
* code.coding[0].code = #SWE05477
* code.text = "U—MDA (verif)"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* effectiveDateTime = "2018-04-05T08:25:00+02:00"
* issued = "2018-04-13T18:00:00+02:00"
* performer[0].reference = "urn:uuid:0e180459-32b1-512e-aaed-93e79403bc52"
* specimen.reference = "urn:uuid:1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* basedOn[0].reference = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera3-1-Observation-g1a7
InstanceOf: SELabObservation
Usage: #inline
* id = "648c014e-3a89-569e-957b-293c792f4d5b"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-20"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU28011
* code.text = "U—MDMA (verif)"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* effectiveDateTime = "2018-04-05T08:25:00+02:00"
* issued = "2018-04-13T18:05:00+02:00"
* performer[0].reference = "urn:uuid:0e180459-32b1-512e-aaed-93e79403bc52"
* specimen.reference = "urn:uuid:1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* basedOn[0].reference = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera3-1-Observation-g1a8
InstanceOf: SELabObservation
Usage: #inline
* id = "94e5e629-e7ef-57d0-b047-b3ab4ba51034"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-20"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "urn:oid:1.2.752.108.1"
* code.coding[0].code = #SWE05478
* code.text = "U—MDEA (verif)"
* subject.reference = "urn:uuid:7bf8cdee-73e9-5693-bfa4-48a1fcc7182f"
* effectiveDateTime = "2018-04-05T08:25:00+02:00"
* issued = "2018-04-13T18:10:00+02:00"
* performer[0].reference = "urn:uuid:0e180459-32b1-512e-aaed-93e79403bc52"
* specimen.reference = "urn:uuid:1210a6cc-d48d-5b55-bd4d-03a8c7d77a3c"
* basedOn[0].reference = "urn:uuid:dd68020e-9891-5a23-be54-39857cd15258"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"
