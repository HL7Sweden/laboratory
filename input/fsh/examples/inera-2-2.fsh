// Generated from the GLOO 4 XML in Inera's example 2.2 Proteinanalyser: proteinfraktioner.
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3515056185/2.2+Proteinanalyser+proteinfraktioner
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-2-2
InstanceOf: Bundle
Title: "Inera 2.2 Proteinanalyser: proteinfraktioner"
Description: "Example 2.2 *Proteinanalyser: proteinfraktioner* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A, clinical scenario A-E07. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3515056185/2.2+Proteinanalyser+proteinfraktioner"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:0d359bd0-0cca-58ca-9615-d4d7cf0e841f"
* type = #document
* timestamp = "2018-04-17T13:00:00+02:00"
* entry[0].fullUrl = "urn:uuid:b0b8c122-c351-5d4c-a1c4-d62602afd4fc"
* entry[0].resource = Inera2-2-Composition
* entry[1].fullUrl = "urn:uuid:c5d1fe1d-6baa-567e-a68a-45aebd5ed352"
* entry[1].resource = Inera2-2-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* entry[2].resource = Inera2-2-Patient-1
* entry[3].fullUrl = "urn:uuid:3c7da23d-396f-5383-95c3-0146c8462d63"
* entry[3].resource = Inera2-2-Organization-lab
* entry[4].fullUrl = "urn:uuid:e0d826b1-733b-5e0f-8380-4d5a68e70207"
* entry[4].resource = Inera2-2-Organization-recipient
* entry[5].fullUrl = "urn:uuid:dbd006ca-0c89-5138-ab48-d06ae4b56d6a"
* entry[5].resource = Inera2-2-Organization-requester
* entry[6].fullUrl = "urn:uuid:9fe4ca9a-f9a8-5edd-91d6-656710f99ceb"
* entry[6].resource = Inera2-2-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:b0ef5dd9-a39a-5c94-bac2-e46ecefa0e6e"
* entry[7].resource = Inera2-2-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* entry[8].resource = Inera2-2-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:e1d5a86a-bdef-53bd-9766-eaaeac78bba1"
* entry[9].resource = Inera2-2-Practitioner-author
* entry[10].fullUrl = "urn:uuid:00f3f442-c418-5b93-874a-53661261a30d"
* entry[10].resource = Inera2-2-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:f94e4e90-0c09-5264-afc8-99c9e69bbc13"
* entry[11].resource = Inera2-2-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:fcb910cd-e1d7-5bef-bca6-fac3ed759ad3"
* entry[12].resource = Inera2-2-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:8c369cf6-dd57-57a1-831a-37cb8d65b181"
* entry[13].resource = Inera2-2-Specimen-1
* entry[14].fullUrl = "urn:uuid:77d8b32f-a60f-525c-93f1-c1c6ff5d2cd9"
* entry[14].resource = Inera2-2-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:0a5d37d4-0ded-587e-8800-e0607f9a2d64"
* entry[15].resource = Inera2-2-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:9b43b79d-f2ed-5eb1-ae3b-d13d02e64155"
* entry[16].resource = Inera2-2-Specimen-2
* entry[17].fullUrl = "urn:uuid:786072e5-9959-5441-a9c0-83803f30e158"
* entry[17].resource = Inera2-2-Observation-g1a3
* entry[18].fullUrl = "urn:uuid:ce5a91f8-3359-5b9f-a820-352a3836ff6f"
* entry[18].resource = Inera2-2-Observation-g1a4
* entry[19].fullUrl = "urn:uuid:2616927d-bd9f-55f3-b2f7-c4a92423cb96"
* entry[19].resource = Inera2-2-Observation-g1a5
* entry[20].fullUrl = "urn:uuid:cc7b8882-e8d2-577f-934d-7976c569323a"
* entry[20].resource = Inera2-2-Observation-g1a6
* entry[21].fullUrl = "urn:uuid:e321e9e3-d5ed-531a-89cc-af763f5f589d"
* entry[21].resource = Inera2-2-Observation-g1a7

Instance: Inera2-2-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "b0b8c122-c351-5d4c-a1c4-d62602afd4fc"
* extension[informationRecipient].valueReference.reference = "urn:uuid:e0d826b1-733b-5e0f-8380-4d5a68e70207"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:c5d1fe1d-6baa-567e-a68a-45aebd5ed352"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-17"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* date = "2018-04-17T13:00:00+02:00"
* author[0].reference = "urn:uuid:00f3f442-c418-5b93-874a-53661261a30d"
* title = "Laboratoriesvar – Proteinanalyser: proteinfraktioner"
* attester[0].mode = #legal
* attester[0].time = "2018-04-18T13:00:00+02:00"
* attester[0].party.reference = "urn:uuid:fcb910cd-e1d7-5bef-bca6-fac3ed759ad3"
* section[0].title = "Provsvar"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>P—Albumin</td><td>24 g/L</td></tr><tr><td>P—Immunglobulin G</td><td>2 g/L</td></tr><tr><td>Csv—Albumin</td><td>589 mg/L</td></tr><tr><td>Csv—Immunglobulin G</td><td>92 mg/L</td></tr><tr><td>Csv—Albumin kvot (Csv/P)</td><td>97,7</td></tr><tr><td>Csv—IgG kvot (Csv/P)</td><td>46,00 x10^-3</td></tr><tr><td>Csv—IgG index</td><td>0,47</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:77d8b32f-a60f-525c-93f1-c1c6ff5d2cd9"
* section[0].entry[1].reference = "urn:uuid:0a5d37d4-0ded-587e-8800-e0607f9a2d64"
* section[0].entry[2].reference = "urn:uuid:786072e5-9959-5441-a9c0-83803f30e158"
* section[0].entry[3].reference = "urn:uuid:ce5a91f8-3359-5b9f-a820-352a3836ff6f"
* section[0].entry[4].reference = "urn:uuid:2616927d-bd9f-55f3-b2f7-c4a92423cb96"
* section[0].entry[5].reference = "urn:uuid:cc7b8882-e8d2-577f-934d-7976c569323a"
* section[0].entry[6].reference = "urn:uuid:e321e9e3-d5ed-531a-89cc-af763f5f589d"

Instance: Inera2-2-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "c5d1fe1d-6baa-567e-a68a-45aebd5ed352"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:b0b8c122-c351-5d4c-a1c4-d62602afd4fc"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-17"
* identifier[1].value = "LAB-IDENTIFIER-17"
* basedOn[0].reference = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* issued = "2018-04-17T13:00:00+02:00"
* performer[0].reference = "urn:uuid:3c7da23d-396f-5383-95c3-0146c8462d63"
* specimen[0].reference = "urn:uuid:8c369cf6-dd57-57a1-831a-37cb8d65b181"
* specimen[1].reference = "urn:uuid:9b43b79d-f2ed-5eb1-ae3b-d13d02e64155"
* result[0].reference = "urn:uuid:77d8b32f-a60f-525c-93f1-c1c6ff5d2cd9"
* result[1].reference = "urn:uuid:0a5d37d4-0ded-587e-8800-e0607f9a2d64"
* result[2].reference = "urn:uuid:786072e5-9959-5441-a9c0-83803f30e158"
* result[3].reference = "urn:uuid:ce5a91f8-3359-5b9f-a820-352a3836ff6f"
* result[4].reference = "urn:uuid:2616927d-bd9f-55f3-b2f7-c4a92423cb96"
* result[5].reference = "urn:uuid:cc7b8882-e8d2-577f-934d-7976c569323a"
* result[6].reference = "urn:uuid:e321e9e3-d5ed-531a-89cc-af763f5f589d"

Instance: Inera2-2-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "6515a732-e714-59b7-b429-3ac9969eefe8"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera2-2-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "3c7da23d-396f-5383-95c3-0146c8462d63"
* name = "Laboratoriemedicin Örebro"
* telecom[0].system = #phone
* telecom[0].value = "0583-123 456 789"

Instance: Inera2-2-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "e0d826b1-733b-5e0f-8380-4d5a68e70207"
* name = "Onkologisk avdelning, Örebro"

Instance: Inera2-2-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "dbd006ca-0c89-5138-ab48-d06ae4b56d6a"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Onkologisk avdelning, Örebro"

Instance: Inera2-2-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "9fe4ca9a-f9a8-5edd-91d6-656710f99ceb"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Erik Olsson"

Instance: Inera2-2-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "b0ef5dd9-a39a-5c94-bac2-e46ecefa0e6e"
* practitioner.reference = "urn:uuid:9fe4ca9a-f9a8-5edd-91d6-656710f99ceb"
* organization.reference = "urn:uuid:dbd006ca-0c89-5138-ab48-d06ae4b56d6a"
* code[0].text = "Läkare"

Instance: Inera2-2-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "480cae72-7cb2-5464-8826-7604ba67a5c5"
* identifier[0].value = "RID-17"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* authoredOn = "2018-04-17T13:00:00+02:00"
* requester.reference = "urn:uuid:b0ef5dd9-a39a-5c94-bac2-e46ecefa0e6e"
* reasonCode[0].text = "Malignitet?"

Instance: Inera2-2-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "e1d5a86a-bdef-53bd-9766-eaaeac78bba1"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera2-2-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "00f3f442-c418-5b93-874a-53661261a30d"
* practitioner.reference = "urn:uuid:e1d5a86a-bdef-53bd-9766-eaaeac78bba1"
* code[0].text = "Läkare"

Instance: Inera2-2-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "f94e4e90-0c09-5264-afc8-99c9e69bbc13"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera2-2-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "fcb910cd-e1d7-5bef-bca6-fac3ed759ad3"
* practitioner.reference = "urn:uuid:f94e4e90-0c09-5264-afc8-99c9e69bbc13"
* code[0].text = "Läkare"

Instance: Inera2-2-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "8c369cf6-dd57-57a1-831a-37cb8d65b181"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119297000
* type.text = "blod"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* request[0].reference = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* collection.collectedDateTime = "2018-04-17T13:00:00+02:00"

Instance: Inera2-2-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "77d8b32f-a60f-525c-93f1-c1c6ff5d2cd9"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-17"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU19673
* code.text = "P—Albumin"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* effectiveDateTime = "2018-04-17T13:00:00+02:00"
* issued = "2018-04-17T15:00:00+02:00"
* performer[0].reference = "urn:uuid:3c7da23d-396f-5383-95c3-0146c8462d63"
* specimen.reference = "urn:uuid:8c369cf6-dd57-57a1-831a-37cb8d65b181"
* basedOn[0].reference = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 24
* valueQuantity.unit = "g/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #g/L
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].text = "34-45"

Instance: Inera2-2-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "0a5d37d4-0ded-587e-8800-e0607f9a2d64"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-17"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU19814
* code.text = "P—Immunglobulin G"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* effectiveDateTime = "2018-04-17T13:00:00+02:00"
* issued = "2018-04-17T15:00:00+02:00"
* performer[0].reference = "urn:uuid:3c7da23d-396f-5383-95c3-0146c8462d63"
* specimen.reference = "urn:uuid:8c369cf6-dd57-57a1-831a-37cb8d65b181"
* basedOn[0].reference = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 2
* valueQuantity.unit = "g/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #g/L
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].text = "6,7-14,5"

Instance: Inera2-2-Specimen-2
InstanceOf: SELabSpecimen
Usage: #inline
* id = "9b43b79d-f2ed-5eb1-ae3b-d13d02e64155"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #258450006
* type.text = "cerebrospinalvätska"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* request[0].reference = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* collection.collectedDateTime = "2018-04-17T13:30:00+02:00"

Instance: Inera2-2-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "786072e5-9959-5441-a9c0-83803f30e158"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-17"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU19664
* code.text = "Csv—Albumin"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* effectiveDateTime = "2018-04-17T13:30:00+02:00"
* issued = "2018-04-17T15:00:00+02:00"
* performer[0].reference = "urn:uuid:3c7da23d-396f-5383-95c3-0146c8462d63"
* specimen.reference = "urn:uuid:9b43b79d-f2ed-5eb1-ae3b-d13d02e64155"
* basedOn[0].reference = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 589
* valueQuantity.unit = "mg/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mg/L
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].text = "100-400"

Instance: Inera2-2-Observation-g1a4
InstanceOf: SELabObservation
Usage: #inline
* id = "ce5a91f8-3359-5b9f-a820-352a3836ff6f"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-17"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU19813
* code.text = "Csv—Immunglobulin G"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* effectiveDateTime = "2018-04-17T13:30:00+02:00"
* issued = "2018-04-17T15:00:00+02:00"
* performer[0].reference = "urn:uuid:3c7da23d-396f-5383-95c3-0146c8462d63"
* specimen.reference = "urn:uuid:9b43b79d-f2ed-5eb1-ae3b-d13d02e64155"
* basedOn[0].reference = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 92
* valueQuantity.unit = "mg/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mg/L
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].high.value = 56
* referenceRange[0].high.unit = "mg/L"
* referenceRange[0].high.system = "http://unitsofmeasure.org"
* referenceRange[0].high.code = #mg/L
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"

Instance: Inera2-2-Observation-g1a5
InstanceOf: SELabObservation
Usage: #inline
* id = "2616927d-bd9f-55f3-b2f7-c4a92423cb96"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-17"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU19659
* code.text = "Csv—Albumin kvot (Csv/P)"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* effectiveDateTime = "2018-04-17T13:30:00+02:00"
* issued = "2018-04-17T15:00:00+02:00"
* performer[0].reference = "urn:uuid:3c7da23d-396f-5383-95c3-0146c8462d63"
* specimen.reference = "urn:uuid:9b43b79d-f2ed-5eb1-ae3b-d13d02e64155"
* basedOn[0].reference = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 97.7
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* note[+].text = "Ökad albuminkvot som tecken på barriärskada alternativ stickblödning i samband med provtagningen."
* referenceRange[0].high.value = 10.2
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"

Instance: Inera2-2-Observation-g1a6
InstanceOf: SELabObservation
Usage: #inline
* id = "cc7b8882-e8d2-577f-934d-7976c569323a"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-17"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU19660
* code.text = "Csv—IgG kvot (Csv/P)"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* effectiveDateTime = "2018-04-17T13:30:00+02:00"
* issued = "2018-04-17T15:00:00+02:00"
* performer[0].reference = "urn:uuid:3c7da23d-396f-5383-95c3-0146c8462d63"
* specimen.reference = "urn:uuid:9b43b79d-f2ed-5eb1-ae3b-d13d02e64155"
* basedOn[0].reference = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 46.00
* valueQuantity.unit = "x10^-3"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"10*-3"

Instance: Inera2-2-Observation-g1a7
InstanceOf: SELabObservation
Usage: #inline
* id = "e321e9e3-d5ed-531a-89cc-af763f5f589d"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-17"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU19811
* code.text = "Csv—IgG index"
* subject.reference = "urn:uuid:6515a732-e714-59b7-b429-3ac9969eefe8"
* effectiveDateTime = "2018-04-17T13:30:00+02:00"
* issued = "2018-04-17T15:00:00+02:00"
* performer[0].reference = "urn:uuid:3c7da23d-396f-5383-95c3-0146c8462d63"
* specimen.reference = "urn:uuid:9b43b79d-f2ed-5eb1-ae3b-d13d02e64155"
* basedOn[0].reference = "urn:uuid:480cae72-7cb2-5464-8826-7604ba67a5c5"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 0.47
* note[+].text = "Tecken till lokal IgG syntes i CNS."
* referenceRange[0].high.value = 0.63
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"
