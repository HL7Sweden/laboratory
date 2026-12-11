// Generated from the GLOO 4 XML in Inera's example 2.3 Patientnära analyser inom klinisk kemi.
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3514957908/2.3+Patientn+ra+analyser+inom+klinisk+kemi
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-2-3
InstanceOf: Bundle
Title: "Inera 2.3 Patientnära analyser inom klinisk kemi"
Description: "Example 2.3 *Patientnära analyser inom klinisk kemi* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3514957908/2.3+Patientn+ra+analyser+inom+klinisk+kemi"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:7491d63e-18e5-5a5a-a852-11154de04e97"
* type = #document
* timestamp = "2020-06-10T15:55:00+02:00"
* entry[0].fullUrl = "urn:uuid:ee89dfbd-c88d-5bc1-ad99-ba5bd2389722"
* entry[0].resource = Inera2-3-Composition
* entry[1].fullUrl = "urn:uuid:c6b5a195-a2d1-5013-9f7f-610332253fa7"
* entry[1].resource = Inera2-3-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:e8da7bef-6042-5ef2-9f08-b1df711d7a7b"
* entry[2].resource = Inera2-3-Patient-1
* entry[3].fullUrl = "urn:uuid:607c0f8b-c515-5789-b86a-30e3ae832b39"
* entry[3].resource = Inera2-3-Organization-lab
* entry[4].fullUrl = "urn:uuid:fb3a9d6e-882b-5249-82ef-0f85b5cfdc5f"
* entry[4].resource = Inera2-3-Organization-recipient
* entry[5].fullUrl = "urn:uuid:796c6ece-4964-578f-b4a2-af561e0fefe2"
* entry[5].resource = Inera2-3-Organization-requester
* entry[6].fullUrl = "urn:uuid:a6d96405-cfc5-5692-9a90-cc2fa912c694"
* entry[6].resource = Inera2-3-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:25010e48-a0d4-5056-ac8d-0141ddc99deb"
* entry[7].resource = Inera2-3-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:62c28ae0-1907-5074-a738-42faea0b1f44"
* entry[8].resource = Inera2-3-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:f4b75e05-7f6f-5633-8edd-df32709ba24c"
* entry[9].resource = Inera2-3-Practitioner-author
* entry[10].fullUrl = "urn:uuid:ffc55812-8756-59ca-8967-2a280a561c7c"
* entry[10].resource = Inera2-3-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:9794cfc2-2f67-529a-9bfe-03b229322c82"
* entry[11].resource = Inera2-3-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:f450aa96-beb7-517e-9f07-d26317f85548"
* entry[12].resource = Inera2-3-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:a7db31c1-f1cf-5d55-83ec-cf2b59ff1604"
* entry[13].resource = Inera2-3-Specimen-1
* entry[14].fullUrl = "urn:uuid:34bc2c6f-a50d-5d95-8446-797c7b4a1bea"
* entry[14].resource = Inera2-3-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:e8e41a32-e5ba-5e27-8d65-c1e87e2914f2"
* entry[15].resource = Inera2-3-Observation-g1a2

Instance: Inera2-3-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "ee89dfbd-c88d-5bc1-ad99-ba5bd2389722"
* extension[informationRecipient].valueReference.reference = "urn:uuid:fb3a9d6e-882b-5249-82ef-0f85b5cfdc5f"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:c6b5a195-a2d1-5013-9f7f-610332253fa7"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-18"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:e8da7bef-6042-5ef2-9f08-b1df711d7a7b"
* date = "2020-06-10T15:55:00+02:00"
* author[0].reference = "urn:uuid:ffc55812-8756-59ca-8967-2a280a561c7c"
* title = "Laboratoriesvar – Patientnära analyser inom klinisk kemi"
* attester[0].mode = #legal
* attester[0].time = "2020-06-10T15:55:00+02:00"
* attester[0].party.reference = "urn:uuid:f450aa96-beb7-517e-9f07-d26317f85548"
* section[0].title = "Provsvar"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>B—Hemoglobin (Hb)</td><td>145 g/L</td></tr><tr><td>P—CRP</td><td>52 mg/L</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:34bc2c6f-a50d-5d95-8446-797c7b4a1bea"
* section[0].entry[1].reference = "urn:uuid:e8e41a32-e5ba-5e27-8d65-c1e87e2914f2"

Instance: Inera2-3-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "c6b5a195-a2d1-5013-9f7f-610332253fa7"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:ee89dfbd-c88d-5bc1-ad99-ba5bd2389722"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-18"
* identifier[1].value = "LAB-IDENTIFIER-18"
* basedOn[0].reference = "urn:uuid:62c28ae0-1907-5074-a738-42faea0b1f44"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:e8da7bef-6042-5ef2-9f08-b1df711d7a7b"
* issued = "2020-06-10T15:55:00+02:00"
* performer[0].reference = "urn:uuid:607c0f8b-c515-5789-b86a-30e3ae832b39"
* specimen[0].reference = "urn:uuid:a7db31c1-f1cf-5d55-83ec-cf2b59ff1604"
* result[0].reference = "urn:uuid:34bc2c6f-a50d-5d95-8446-797c7b4a1bea"
* result[1].reference = "urn:uuid:e8e41a32-e5ba-5e27-8d65-c1e87e2914f2"

Instance: Inera2-3-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "e8da7bef-6042-5ef2-9f08-b1df711d7a7b"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera2-3-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "607c0f8b-c515-5789-b86a-30e3ae832b39"
* name = "Laboratoriemedicin Västernorrland"
* telecom[0].system = #phone
* telecom[0].value = "0620-123 456 789"

Instance: Inera2-3-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "fb3a9d6e-882b-5249-82ef-0f85b5cfdc5f"
* name = "Vårdcentral, Västernorrland"

Instance: Inera2-3-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "796c6ece-4964-578f-b4a2-af561e0fefe2"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Vårdcentral, Västernorrland"

Instance: Inera2-3-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "a6d96405-cfc5-5692-9a90-cc2fa912c694"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Per Nilsson"

Instance: Inera2-3-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "25010e48-a0d4-5056-ac8d-0141ddc99deb"
* practitioner.reference = "urn:uuid:a6d96405-cfc5-5692-9a90-cc2fa912c694"
* organization.reference = "urn:uuid:796c6ece-4964-578f-b4a2-af561e0fefe2"
* code[0].text = "Läkare"

Instance: Inera2-3-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "62c28ae0-1907-5074-a738-42faea0b1f44"
* identifier[0].value = "RID-18"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:e8da7bef-6042-5ef2-9f08-b1df711d7a7b"
* authoredOn = "2020-06-10T15:55:00+02:00"
* requester.reference = "urn:uuid:25010e48-a0d4-5056-ac8d-0141ddc99deb"
* reasonCode[0].text = "Infektion?"

Instance: Inera2-3-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "f4b75e05-7f6f-5633-8edd-df32709ba24c"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera2-3-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "ffc55812-8756-59ca-8967-2a280a561c7c"
* practitioner.reference = "urn:uuid:f4b75e05-7f6f-5633-8edd-df32709ba24c"
* code[0].text = "Läkare"

Instance: Inera2-3-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "9794cfc2-2f67-529a-9bfe-03b229322c82"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera2-3-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "f450aa96-beb7-517e-9f07-d26317f85548"
* practitioner.reference = "urn:uuid:9794cfc2-2f67-529a-9bfe-03b229322c82"
* code[0].text = "Läkare"

Instance: Inera2-3-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "a7db31c1-f1cf-5d55-83ec-cf2b59ff1604"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119297000
* type.text = "blod"
* subject.reference = "urn:uuid:e8da7bef-6042-5ef2-9f08-b1df711d7a7b"
* request[0].reference = "urn:uuid:62c28ae0-1907-5074-a738-42faea0b1f44"
* collection.collectedDateTime = "2020-06-10T15:55:00+02:00"

Instance: Inera2-3-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "34bc2c6f-a50d-5d95-8446-797c7b4a1bea"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-18"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU28309
* code.text = "B—Hemoglobin (Hb)"
* subject.reference = "urn:uuid:e8da7bef-6042-5ef2-9f08-b1df711d7a7b"
* effectiveDateTime = "2020-06-10T15:55:00+02:00"
* issued = "2020-06-10T16:55:00+02:00"
* performer[0].reference = "urn:uuid:607c0f8b-c515-5789-b86a-30e3ae832b39"
* specimen.reference = "urn:uuid:a7db31c1-f1cf-5d55-83ec-cf2b59ff1604"
* basedOn[0].reference = "urn:uuid:62c28ae0-1907-5074-a738-42faea0b1f44"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #65831000052108
* method.text = "patientnära analys"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 145
* valueQuantity.unit = "g/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #g/L
* referenceRange[0].text = "117-153"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-3-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "e8e41a32-e5ba-5e27-8d65-c1e87e2914f2"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-18"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU19748
* code.text = "P—CRP"
* subject.reference = "urn:uuid:e8da7bef-6042-5ef2-9f08-b1df711d7a7b"
* effectiveDateTime = "2020-06-10T15:55:00+02:00"
* issued = "2020-06-10T16:55:00+02:00"
* performer[0].reference = "urn:uuid:607c0f8b-c515-5789-b86a-30e3ae832b39"
* specimen.reference = "urn:uuid:a7db31c1-f1cf-5d55-83ec-cf2b59ff1604"
* basedOn[0].reference = "urn:uuid:62c28ae0-1907-5074-a738-42faea0b1f44"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #65831000052108
* method.text = "patientnära analys"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 52
* valueQuantity.unit = "mg/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mg/L
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].high.value = 8
* referenceRange[0].high.unit = "mg/L"
* referenceRange[0].high.system = "http://unitsofmeasure.org"
* referenceRange[0].high.code = #mg/L
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"
* referenceRange[0].appliesTo[0].text = "vuxna"
