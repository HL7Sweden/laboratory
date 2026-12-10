// Generated from the GLOO 4 XML in Inera's example 1.1.2 Virus-kvantifiering (Adenovirus och Hepatit C).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3310813324/1.1.2+Virus-kvantifiering+Adenovirus+och+Hepatit+C
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-1-2
InstanceOf: Bundle
Title: "Inera 1.1.2 Virus-kvantifiering (Adenovirus och Hepatit C)"
Description: "Example 1.1.2 *Virus-kvantifiering (Adenovirus och Hepatit C)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A, clinical scenario A-E10. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3310813324/1.1.2+Virus-kvantifiering+Adenovirus+och+Hepatit+C"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:44eb5b14-86dd-5eb7-90c6-4c1621c435a7"
* type = #document
* timestamp = "2023-10-28T18:46:00+02:00"
* entry[0].fullUrl = "urn:uuid:c3b3814b-8037-5265-8d62-37f759206608"
* entry[0].resource = Inera1-1-2-Composition
* entry[1].fullUrl = "urn:uuid:b75048e8-f457-5f84-9d03-23a3beddd9a5"
* entry[1].resource = Inera1-1-2-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:4e91ec87-0fb6-5b84-ab46-62dfc58ac15d"
* entry[2].resource = Inera1-1-2-Patient-1
* entry[3].fullUrl = "urn:uuid:25adfea4-6296-5bc3-bafd-6bdde76e3fd0"
* entry[3].resource = Inera1-1-2-Organization-lab
* entry[4].fullUrl = "urn:uuid:3e8a0dd4-3199-58f3-a480-117d9a2cdd46"
* entry[4].resource = Inera1-1-2-Organization-recipient
* entry[5].fullUrl = "urn:uuid:2d47512c-eba1-5ae1-8e9d-1b0406e56898"
* entry[5].resource = Inera1-1-2-Organization-requester
* entry[6].fullUrl = "urn:uuid:5f8b8e9a-1636-5529-a96e-ffa0637f15d3"
* entry[6].resource = Inera1-1-2-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:d3ba70e3-df7e-5757-b171-6e43ad4a086e"
* entry[7].resource = Inera1-1-2-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:a7941e76-39a6-5423-a2ce-ded01c3d269b"
* entry[8].resource = Inera1-1-2-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:c9b629c5-9af1-5ca6-8c67-9eb388d2cd0b"
* entry[9].resource = Inera1-1-2-Practitioner-author
* entry[10].fullUrl = "urn:uuid:fbf4af2d-461a-5e67-ab59-7b388f4961c1"
* entry[10].resource = Inera1-1-2-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:da3f64b1-aaeb-58c3-80d1-6ff0d96da7de"
* entry[11].resource = Inera1-1-2-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:ce0d7084-142f-55b5-afdf-8ca6e59c89cd"
* entry[12].resource = Inera1-1-2-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:06096e44-cc69-5513-9ca7-70c30be80238"
* entry[13].resource = Inera1-1-2-Specimen-1
* entry[14].fullUrl = "urn:uuid:21233f0c-9261-527c-9eb9-8bad5a34962c"
* entry[14].resource = Inera1-1-2-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:57c4e9f6-9cb7-5198-a518-e203a4ff7728"
* entry[15].resource = Inera1-1-2-Observation-g1a2

Instance: Inera1-1-2-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "c3b3814b-8037-5265-8d62-37f759206608"
* extension[informationRecipient].valueReference.reference = "urn:uuid:3e8a0dd4-3199-58f3-a480-117d9a2cdd46"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:b75048e8-f457-5f84-9d03-23a3beddd9a5"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-23"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:4e91ec87-0fb6-5b84-ab46-62dfc58ac15d"
* date = "2023-10-28T18:46:00+02:00"
* author[0].reference = "urn:uuid:fbf4af2d-461a-5e67-ab59-7b388f4961c1"
* title = "Laboratoriesvar – Virus-kvantifiering (Adenovirus och Hepatit C)"
* attester[0].mode = #legal
* attester[0].time = "2023-10-28T18:46:00+02:00"
* attester[0].party.reference = "urn:uuid:ce0d7084-142f-55b5-afdf-8ca6e59c89cd"
* section[0].title = "Viruskvantifiering"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>P—Adenovirus-DNA</td><td>1,97E4 kopior/mL</td></tr><tr><td>P—Hepatit C-RNA</td><td>6,63E6 IU/mL</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:21233f0c-9261-527c-9eb9-8bad5a34962c"
* section[0].entry[1].reference = "urn:uuid:57c4e9f6-9cb7-5198-a518-e203a4ff7728"

Instance: Inera1-1-2-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "b75048e8-f457-5f84-9d03-23a3beddd9a5"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:c3b3814b-8037-5265-8d62-37f759206608"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-23"
* identifier[1].value = "LAB-IDENTIFIER-23"
* basedOn[0].reference = "urn:uuid:a7941e76-39a6-5423-a2ce-ded01c3d269b"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:4e91ec87-0fb6-5b84-ab46-62dfc58ac15d"
* issued = "2023-10-28T18:46:00+02:00"
* performer[0].reference = "urn:uuid:25adfea4-6296-5bc3-bafd-6bdde76e3fd0"
* specimen[0].reference = "urn:uuid:06096e44-cc69-5513-9ca7-70c30be80238"
* result[0].reference = "urn:uuid:21233f0c-9261-527c-9eb9-8bad5a34962c"
* result[1].reference = "urn:uuid:57c4e9f6-9cb7-5198-a518-e203a4ff7728"

Instance: Inera1-1-2-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "4e91ec87-0fb6-5b84-ab46-62dfc58ac15d"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-1-2-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "25adfea4-6296-5bc3-bafd-6bdde76e3fd0"
* name = "Laboratoriemedicin Jämtland"
* telecom[0].system = #phone
* telecom[0].value = "063-123 456 789"

Instance: Inera1-1-2-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "3e8a0dd4-3199-58f3-a480-117d9a2cdd46"
* name = "Medicinsk avdelning, Jämtland"

Instance: Inera1-1-2-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "2d47512c-eba1-5ae1-8e9d-1b0406e56898"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Medicinsk avdelning, Jämtland"

Instance: Inera1-1-2-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "5f8b8e9a-1636-5529-a96e-ffa0637f15d3"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Sofia Eriksson"

Instance: Inera1-1-2-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "d3ba70e3-df7e-5757-b171-6e43ad4a086e"
* practitioner.reference = "urn:uuid:5f8b8e9a-1636-5529-a96e-ffa0637f15d3"
* organization.reference = "urn:uuid:2d47512c-eba1-5ae1-8e9d-1b0406e56898"
* code[0].text = "Läkare"

Instance: Inera1-1-2-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "a7941e76-39a6-5423-a2ce-ded01c3d269b"
* identifier[0].value = "RID-23"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:4e91ec87-0fb6-5b84-ab46-62dfc58ac15d"
* authoredOn = "2023-10-28T18:46:00+02:00"
* requester.reference = "urn:uuid:d3ba70e3-df7e-5757-b171-6e43ad4a086e"
* reasonCode[0].text = "Infektion?"

Instance: Inera1-1-2-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "c9b629c5-9af1-5ca6-8c67-9eb388d2cd0b"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera1-1-2-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "fbf4af2d-461a-5e67-ab59-7b388f4961c1"
* practitioner.reference = "urn:uuid:c9b629c5-9af1-5ca6-8c67-9eb388d2cd0b"
* code[0].text = "Läkare"

Instance: Inera1-1-2-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "da3f64b1-aaeb-58c3-80d1-6ff0d96da7de"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera1-1-2-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "ce0d7084-142f-55b5-afdf-8ca6e59c89cd"
* practitioner.reference = "urn:uuid:da3f64b1-aaeb-58c3-80d1-6ff0d96da7de"
* code[0].text = "Läkare"

Instance: Inera1-1-2-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "06096e44-cc69-5513-9ca7-70c30be80238"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119364003
* type.text = "serum"
* subject.reference = "urn:uuid:4e91ec87-0fb6-5b84-ab46-62dfc58ac15d"
* request[0].reference = "urn:uuid:a7941e76-39a6-5423-a2ce-ded01c3d269b"
* collection.collectedDateTime = "2023-10-28T18:46:00+02:00"

Instance: Inera1-1-2-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "21233f0c-9261-527c-9eb9-8bad5a34962c"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-23"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU59057
* code.text = "P—Adenovirus-DNA"
* subject.reference = "urn:uuid:4e91ec87-0fb6-5b84-ab46-62dfc58ac15d"
* effectiveDateTime = "2023-10-28T18:46:00+02:00"
* issued = "2023-10-28T19:46:00+02:00"
* performer[0].reference = "urn:uuid:25adfea4-6296-5bc3-bafd-6bdde76e3fd0"
* specimen.reference = "urn:uuid:06096e44-cc69-5513-9ca7-70c30be80238"
* basedOn[0].reference = "urn:uuid:a7941e76-39a6-5423-a2ce-ded01c3d269b"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 1.97E4
* valueQuantity.unit = "kopior/mL"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"{copies}/mL"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #10828004
* interpretation[0].text = "positiv"
* note[+].text = "Kvantitet anges som E(10-exponent), t.ex. 5.20E4=52000"

Instance: Inera1-1-2-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "57c4e9f6-9cb7-5198-a518-e203a4ff7728"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-23"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU58265
* code.text = "P—Hepatit C-RNA"
* subject.reference = "urn:uuid:4e91ec87-0fb6-5b84-ab46-62dfc58ac15d"
* effectiveDateTime = "2023-10-28T18:46:00+02:00"
* issued = "2023-10-28T19:46:00+02:00"
* performer[0].reference = "urn:uuid:25adfea4-6296-5bc3-bafd-6bdde76e3fd0"
* specimen.reference = "urn:uuid:06096e44-cc69-5513-9ca7-70c30be80238"
* basedOn[0].reference = "urn:uuid:a7941e76-39a6-5423-a2ce-ded01c3d269b"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 6.63E6
* valueQuantity.unit = "IU/mL"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"[IU]/mL"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #10828004
* interpretation[0].text = "positiv"
* note[+].text = "Kvantitet anges som E(10-exponent), t.ex. 5.20E4=52000"
