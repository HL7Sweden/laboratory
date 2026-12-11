// Generated from the GLOO 4 XML in Inera's example 1.1.3 Typning/sekvensering (HPV).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3311239212/1.1.3+Typning+sekvensering+HPV
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-1-3
InstanceOf: Bundle
Title: "Inera 1.1.3 Typning/sekvensering (HPV)"
Description: "Example 1.1.3 *Typning/sekvensering (HPV)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A, clinical scenario A-E04. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3311239212/1.1.3+Typning+sekvensering+HPV"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:cfff774d-81fa-5210-a70e-0dc6e17adb7b"
* type = #document
* timestamp = "2018-01-07T10:54:00+01:00"
* entry[0].fullUrl = "urn:uuid:425e9753-cc86-5328-8e6a-ac43d44b8b9f"
* entry[0].resource = Inera1-1-3-Composition
* entry[1].fullUrl = "urn:uuid:4d758c45-9dab-5448-ae93-f8f7314380ad"
* entry[1].resource = Inera1-1-3-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:dd05d5aa-bc18-51d7-af89-e7448b276e65"
* entry[2].resource = Inera1-1-3-Patient-1
* entry[3].fullUrl = "urn:uuid:da75dfae-6e11-51c7-924a-e4b765d6334d"
* entry[3].resource = Inera1-1-3-Organization-lab
* entry[4].fullUrl = "urn:uuid:15ae2690-b1c4-52e3-9ad0-1d0b7e2630a4"
* entry[4].resource = Inera1-1-3-Organization-recipient
* entry[5].fullUrl = "urn:uuid:b8ba6acd-43e8-5534-84e6-ba73b1983775"
* entry[5].resource = Inera1-1-3-Organization-requester
* entry[6].fullUrl = "urn:uuid:5cc691c1-a881-5f2c-9093-05a4f93e61a1"
* entry[6].resource = Inera1-1-3-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:7e3e7747-0635-5bf0-8dbb-2426973f94c7"
* entry[7].resource = Inera1-1-3-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:9b53f9b8-c4db-54d3-85d5-3299445d9496"
* entry[8].resource = Inera1-1-3-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:e6558857-f88e-5669-9a54-b449157c03b4"
* entry[9].resource = Inera1-1-3-Practitioner-author
* entry[10].fullUrl = "urn:uuid:4929c677-dd2b-5a34-96db-573d14252690"
* entry[10].resource = Inera1-1-3-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:b1efd0f9-4396-56a1-bcf0-6d6dfc063a55"
* entry[11].resource = Inera1-1-3-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:182f3a70-166a-5f38-a306-8ccc5f91ee45"
* entry[12].resource = Inera1-1-3-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:3bcd0741-6966-5398-91d5-aa47dab5156d"
* entry[13].resource = Inera1-1-3-Specimen-1
* entry[14].fullUrl = "urn:uuid:284b8d27-1850-5d9b-b1e7-d1b426620583"
* entry[14].resource = Inera1-1-3-Observation-g1a1

Instance: Inera1-1-3-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "425e9753-cc86-5328-8e6a-ac43d44b8b9f"
* extension[informationRecipient].valueReference.reference = "urn:uuid:15ae2690-b1c4-52e3-9ad0-1d0b7e2630a4"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:4d758c45-9dab-5448-ae93-f8f7314380ad"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-24"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:dd05d5aa-bc18-51d7-af89-e7448b276e65"
* date = "2018-01-07T10:54:00+01:00"
* author[0].reference = "urn:uuid:4929c677-dd2b-5a34-96db-573d14252690"
* title = "Laboratoriesvar – Typning/sekvensering (HPV)"
* attester[0].mode = #legal
* attester[0].time = "2018-01-08T10:54:00+01:00"
* attester[0].party.reference = "urn:uuid:182f3a70-166a-5f38-a306-8ccc5f91ee45"
* section[0].title = "Analyser"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>Cx—HPV-DNA</td><td>positiv</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:284b8d27-1850-5d9b-b1e7-d1b426620583"

Instance: Inera1-1-3-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "4d758c45-9dab-5448-ae93-f8f7314380ad"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:425e9753-cc86-5328-8e6a-ac43d44b8b9f"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-24"
* identifier[1].value = "LAB-IDENTIFIER-24"
* basedOn[0].reference = "urn:uuid:9b53f9b8-c4db-54d3-85d5-3299445d9496"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:dd05d5aa-bc18-51d7-af89-e7448b276e65"
* issued = "2018-01-07T10:54:00+01:00"
* performer[0].reference = "urn:uuid:da75dfae-6e11-51c7-924a-e4b765d6334d"
* specimen[0].reference = "urn:uuid:3bcd0741-6966-5398-91d5-aa47dab5156d"
* result[0].reference = "urn:uuid:284b8d27-1850-5d9b-b1e7-d1b426620583"

Instance: Inera1-1-3-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "dd05d5aa-bc18-51d7-af89-e7448b276e65"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-1-3-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "da75dfae-6e11-51c7-924a-e4b765d6334d"
* name = "Laboratoriemedicin Uppsala"
* telecom[0].system = #phone
* telecom[0].value = "018-123 456 789"

Instance: Inera1-1-3-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "15ae2690-b1c4-52e3-9ad0-1d0b7e2630a4"
* name = "Vårdcentral kaffekoppen"

Instance: Inera1-1-3-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "b8ba6acd-43e8-5534-84e6-ba73b1983775"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Infektionsavdelning, Uppsala"

Instance: Inera1-1-3-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "5cc691c1-a881-5f2c-9093-05a4f93e61a1"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Maria Gustafsson"

Instance: Inera1-1-3-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "7e3e7747-0635-5bf0-8dbb-2426973f94c7"
* practitioner.reference = "urn:uuid:5cc691c1-a881-5f2c-9093-05a4f93e61a1"
* organization.reference = "urn:uuid:b8ba6acd-43e8-5534-84e6-ba73b1983775"
* code[0].text = "Läkare"

Instance: Inera1-1-3-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "9b53f9b8-c4db-54d3-85d5-3299445d9496"
* identifier[0].value = "RID-24"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:dd05d5aa-bc18-51d7-af89-e7448b276e65"
* authoredOn = "2018-01-07T10:54:00+01:00"
* requester.reference = "urn:uuid:7e3e7747-0635-5bf0-8dbb-2426973f94c7"
* reasonCode[0].text = "HPV?"

Instance: Inera1-1-3-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "e6558857-f88e-5669-9a54-b449157c03b4"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera1-1-3-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "4929c677-dd2b-5a34-96db-573d14252690"
* practitioner.reference = "urn:uuid:e6558857-f88e-5669-9a54-b449157c03b4"
* code[0].text = "Läkare"

Instance: Inera1-1-3-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "b1efd0f9-4396-56a1-bcf0-6d6dfc063a55"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera1-1-3-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "182f3a70-166a-5f38-a306-8ccc5f91ee45"
* practitioner.reference = "urn:uuid:b1efd0f9-4396-56a1-bcf0-6d6dfc063a55"
* code[0].text = "Läkare"

Instance: Inera1-1-3-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "3bcd0741-6966-5398-91d5-aa47dab5156d"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #258451005
* type.text = "cervixsekret"
* subject.reference = "urn:uuid:dd05d5aa-bc18-51d7-af89-e7448b276e65"
* request[0].reference = "urn:uuid:9b53f9b8-c4db-54d3-85d5-3299445d9496"
* collection.collectedDateTime = "2018-01-07T10:54:00+01:00"

Instance: Inera1-1-3-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "284b8d27-1850-5d9b-b1e7-d1b426620583"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-24"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU14485
* code.text = "Cx—HPV-DNA"
* subject.reference = "urn:uuid:dd05d5aa-bc18-51d7-af89-e7448b276e65"
* effectiveDateTime = "2018-01-07T10:54:00+01:00"
* issued = "2018-01-07T17:54:00+01:00"
* performer[0].reference = "urn:uuid:da75dfae-6e11-51c7-924a-e4b765d6334d"
* specimen.reference = "urn:uuid:3bcd0741-6966-5398-91d5-aa47dab5156d"
* basedOn[0].reference = "urn:uuid:9b53f9b8-c4db-54d3-85d5-3299445d9496"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"
* note[+].text = "Typ 35,40,51,52,53,59,68"
