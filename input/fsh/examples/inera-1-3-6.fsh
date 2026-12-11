// Generated from the GLOO 4 XML in Inera's example 1.3.6 Blododling utan resistensbestämning (preliminärt svar).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3524460703/1.3.6+Blododling+utan+resistensbest+mning+prelimin+rt+svar
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-3-6
InstanceOf: Bundle
Title: "Inera 1.3.6 Blododling utan resistensbestämning (preliminärt svar)"
Description: "Example 1.3.6 *Blododling utan resistensbestämning (preliminärt svar)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format B, clinical scenario B-E01. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3524460703/1.3.6+Blododling+utan+resistensbest+mning+prelimin+rt+svar"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:d3bc144d-a8a4-5b01-a88f-e942460bd261"
* type = #document
* timestamp = "2018-04-20T23:51:00+02:00"
* entry[0].fullUrl = "urn:uuid:83a11c8a-d9fb-53b7-b6e2-0aa6061c5dea"
* entry[0].resource = Inera1-3-6-Composition
* entry[1].fullUrl = "urn:uuid:f6a759d4-8534-56f9-8617-3f4308539242"
* entry[1].resource = Inera1-3-6-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* entry[2].resource = Inera1-3-6-Patient-1
* entry[3].fullUrl = "urn:uuid:ff731714-f086-5ca5-ae54-68895f8138a1"
* entry[3].resource = Inera1-3-6-Organization-lab
* entry[4].fullUrl = "urn:uuid:1ee1991d-c7e7-5838-8e04-8698fd259608"
* entry[4].resource = Inera1-3-6-Organization-recipient
* entry[5].fullUrl = "urn:uuid:b5dd8de6-c8fe-5e76-9d66-bd7d9d8e4917"
* entry[5].resource = Inera1-3-6-Organization-requester
* entry[6].fullUrl = "urn:uuid:28fcb301-3521-579f-86d9-df8c82713cda"
* entry[6].resource = Inera1-3-6-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:245568fe-5d61-5a1a-a0c3-732f6c6fc647"
* entry[7].resource = Inera1-3-6-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:e61e597e-3214-53f9-8879-1339f6bbe6d3"
* entry[8].resource = Inera1-3-6-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:4f9d994b-6a7d-516c-b654-e632641da2e3"
* entry[9].resource = Inera1-3-6-Device-container1
* entry[10].fullUrl = "urn:uuid:6a4ba596-0a7b-516d-bb3a-9ea20f6abe2e"
* entry[10].resource = Inera1-3-6-Specimen-1
* entry[11].fullUrl = "urn:uuid:a5fd6da9-a119-5485-9a08-27329b95f5f3"
* entry[11].resource = Inera1-3-6-Observation-g1a1
* entry[12].fullUrl = "urn:uuid:ccd9ef6a-12fa-5633-8cb2-c84ddd0c4647"
* entry[12].resource = Inera1-3-6-Observation-g1a2
* entry[13].fullUrl = "urn:uuid:a16f13f0-5241-5e18-9faf-096d1cf3cc74"
* entry[13].resource = Inera1-3-6-Device-container2
* entry[14].fullUrl = "urn:uuid:7899a119-d295-5545-b993-bb358901c24c"
* entry[14].resource = Inera1-3-6-Specimen-2
* entry[15].fullUrl = "urn:uuid:32df5107-44a9-5f44-a9ac-5a49d2d07a99"
* entry[15].resource = Inera1-3-6-Observation-g1a3
* entry[16].fullUrl = "urn:uuid:4fa69e65-3111-5018-9a3e-34c14019220b"
* entry[16].resource = Inera1-3-6-Observation-g1a4

Instance: Inera1-3-6-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "83a11c8a-d9fb-53b7-b6e2-0aa6061c5dea"
* extension[informationRecipient].valueReference.reference = "urn:uuid:1ee1991d-c7e7-5838-8e04-8698fd259608"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:f6a759d4-8534-56f9-8617-3f4308539242"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-12"
* status = #preliminary
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* date = "2018-04-20T23:51:00+02:00"
* author[0].reference = "urn:uuid:ff731714-f086-5ca5-ae54-68895f8138a1"
* title = "Laboratoriesvar – Blododling utan resistensbestämning (preliminärt svar)"
* section[0].title = "Blododling"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Typning och resistensbestämning pågår</p><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>B—Tid till positiv anaerob flaska</td><td>11,3 tim</td></tr><tr><td>B—Blododling, anaerob</td><td>Grampositiv kock, misstänkt pneumokock</td></tr><tr><td>B—Tid till positiv aerob flaska</td><td>12,4 tim</td></tr><tr><td>B—Blododling, aerob</td><td>odling pågår</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:a5fd6da9-a119-5485-9a08-27329b95f5f3"
* section[0].entry[1].reference = "urn:uuid:ccd9ef6a-12fa-5633-8cb2-c84ddd0c4647"
* section[0].entry[2].reference = "urn:uuid:32df5107-44a9-5f44-a9ac-5a49d2d07a99"
* section[0].entry[3].reference = "urn:uuid:4fa69e65-3111-5018-9a3e-34c14019220b"

Instance: Inera1-3-6-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "f6a759d4-8534-56f9-8617-3f4308539242"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:83a11c8a-d9fb-53b7-b6e2-0aa6061c5dea"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-12"
* basedOn[0].reference = "urn:uuid:e61e597e-3214-53f9-8879-1339f6bbe6d3"
* status = #preliminary
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* issued = "2018-04-20T23:51:00+02:00"
* performer[0].reference = "urn:uuid:ff731714-f086-5ca5-ae54-68895f8138a1"
* specimen[0].reference = "urn:uuid:6a4ba596-0a7b-516d-bb3a-9ea20f6abe2e"
* specimen[1].reference = "urn:uuid:7899a119-d295-5545-b993-bb358901c24c"
* result[0].reference = "urn:uuid:a5fd6da9-a119-5485-9a08-27329b95f5f3"
* result[1].reference = "urn:uuid:ccd9ef6a-12fa-5633-8cb2-c84ddd0c4647"
* result[2].reference = "urn:uuid:32df5107-44a9-5f44-a9ac-5a49d2d07a99"
* result[3].reference = "urn:uuid:4fa69e65-3111-5018-9a3e-34c14019220b"

Instance: Inera1-3-6-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-3-6-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "ff731714-f086-5ca5-ae54-68895f8138a1"
* name = "Laboraotoriemedicin Västra Götaland"
* telecom[0].system = #phone
* telecom[0].value = "031-123 456 789"

Instance: Inera1-3-6-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "1ee1991d-c7e7-5838-8e04-8698fd259608"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Medicinsk avdelning, Västra Götaland"

Instance: Inera1-3-6-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "b5dd8de6-c8fe-5e76-9d66-bd7d9d8e4917"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Medicinsk avdelning, Västra Götaland"

Instance: Inera1-3-6-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "28fcb301-3521-579f-86d9-df8c82713cda"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Johan Persson"

Instance: Inera1-3-6-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "245568fe-5d61-5a1a-a0c3-732f6c6fc647"
* practitioner.reference = "urn:uuid:28fcb301-3521-579f-86d9-df8c82713cda"
* organization.reference = "urn:uuid:b5dd8de6-c8fe-5e76-9d66-bd7d9d8e4917"
* code[0].text = "Läkare"

Instance: Inera1-3-6-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "e61e597e-3214-53f9-8879-1339f6bbe6d3"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-12"
* status = #active
* intent = #order
* subject.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* authoredOn = "2018-04-20T23:51:00+02:00"
* requester.reference = "urn:uuid:245568fe-5d61-5a1a-a0c3-732f6c6fc647"

Instance: Inera1-3-6-Device-container1
InstanceOf: Device
Usage: #inline
* id = "4f9d994b-6a7d-516c-b654-e632641da2e3"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #767383005
* type.text = "anaerob flaska"
* patient.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"

Instance: Inera1-3-6-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "6a4ba596-0a7b-516d-bb3a-9ea20f6abe2e"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119297000
* type.text = "blod"
* subject.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* request[0].reference = "urn:uuid:e61e597e-3214-53f9-8879-1339f6bbe6d3"
* collection.collectedDateTime = "2018-04-20T23:51:00+02:00"
* container[0].extension[device].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-Specimen.container.device"
* container[0].extension[device].valueReference.reference = "urn:uuid:4f9d994b-6a7d-516c-b654-e632641da2e3"
* container[0].identifier[0].value = "ARR39HT11"
* container[0].type.coding[0].system = "http://snomed.info/sct"
* container[0].type.coding[0].version = "http://snomed.info/sct/45991000052106"
* container[0].type.coding[0].code = #767383005
* container[0].type.text = "anaerob flaska"

Instance: Inera1-3-6-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "a5fd6da9-a119-5485-9a08-27329b95f5f3"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-12"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU59094
* code.text = "B—Tid till positiv anaerob flaska"
* subject.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* effectiveDateTime = "2018-04-20T23:51:00+02:00"
* performer[0].reference = "urn:uuid:ff731714-f086-5ca5-ae54-68895f8138a1"
* specimen.reference = "urn:uuid:6a4ba596-0a7b-516d-bb3a-9ea20f6abe2e"
* basedOn[0].reference = "urn:uuid:e61e597e-3214-53f9-8879-1339f6bbe6d3"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 11.3
* valueQuantity.unit = "tim"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #h

Instance: Inera1-3-6-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "ccd9ef6a-12fa-5633-8cb2-c84ddd0c4647"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-12"
* status = #preliminary
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU58581
* code.text = "B—Blododling, anaerob"
* subject.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* effectiveDateTime = "2018-04-20T23:51:00+02:00"
* performer[0].reference = "urn:uuid:ff731714-f086-5ca5-ae54-68895f8138a1"
* specimen.reference = "urn:uuid:6a4ba596-0a7b-516d-bb3a-9ea20f6abe2e"
* basedOn[0].reference = "urn:uuid:e61e597e-3214-53f9-8879-1339f6bbe6d3"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #703725008
* method.text = "odling"
* extension[accredited].valueBoolean = true
* valueString = "Grampositiv kock, misstänkt pneumokock"

Instance: Inera1-3-6-Device-container2
InstanceOf: Device
Usage: #inline
* id = "a16f13f0-5241-5e18-9faf-096d1cf3cc74"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #767385003
* type.text = "aerob flaska"
* patient.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"

Instance: Inera1-3-6-Specimen-2
InstanceOf: SELabSpecimen
Usage: #inline
* id = "7899a119-d295-5545-b993-bb358901c24c"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119297000
* type.text = "blod"
* subject.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* request[0].reference = "urn:uuid:e61e597e-3214-53f9-8879-1339f6bbe6d3"
* collection.collectedDateTime = "2018-04-20T23:51:00+02:00"
* container[0].extension[device].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-Specimen.container.device"
* container[0].extension[device].valueReference.reference = "urn:uuid:a16f13f0-5241-5e18-9faf-096d1cf3cc74"
* container[0].identifier[0].value = "NRJCCBZR1"
* container[0].type.coding[0].system = "http://snomed.info/sct"
* container[0].type.coding[0].version = "http://snomed.info/sct/45991000052106"
* container[0].type.coding[0].code = #767385003
* container[0].type.text = "aerob flaska"

Instance: Inera1-3-6-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "32df5107-44a9-5f44-a9ac-5a49d2d07a99"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-12"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU59095
* code.text = "B—Tid till positiv aerob flaska"
* subject.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* effectiveDateTime = "2018-04-20T23:51:00+02:00"
* performer[0].reference = "urn:uuid:ff731714-f086-5ca5-ae54-68895f8138a1"
* specimen.reference = "urn:uuid:7899a119-d295-5545-b993-bb358901c24c"
* basedOn[0].reference = "urn:uuid:e61e597e-3214-53f9-8879-1339f6bbe6d3"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 12.4
* valueQuantity.unit = "tim"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #h

Instance: Inera1-3-6-Observation-g1a4
InstanceOf: SELabObservation
Usage: #inline
* id = "4fa69e65-3111-5018-9a3e-34c14019220b"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-12"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU58580
* code.text = "B—Blododling, aerob"
* subject.reference = "urn:uuid:2dc1d314-0e8f-50e9-8091-a8a28cb80ad0"
* effectiveDateTime = "2018-04-20T23:51:00+02:00"
* performer[0].reference = "urn:uuid:ff731714-f086-5ca5-ae54-68895f8138a1"
* specimen.reference = "urn:uuid:7899a119-d295-5545-b993-bb358901c24c"
* basedOn[0].reference = "urn:uuid:e61e597e-3214-53f9-8879-1339f6bbe6d3"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #703725008
* method.text = "odling"
* extension[accredited].valueBoolean = true
* valueString = "odling pågår"
