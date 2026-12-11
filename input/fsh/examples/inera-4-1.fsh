// Generated from the GLOO 4 XML in Inera's example 4.1 ANA-diagnostik: ANA-IF och ANA specificiteter.
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3501392417/4.1+ANA-diagnostik+ANA-IF+och+ANA+specificiteter
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-4-1
InstanceOf: Bundle
Title: "Inera 4.1 ANA-diagnostik: ANA-IF och ANA specificiteter"
Description: "Example 4.1 *ANA-diagnostik: ANA-IF och ANA specificiteter* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A, clinical scenario A-E05. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3501392417/4.1+ANA-diagnostik+ANA-IF+och+ANA+specificiteter"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:c09a6493-01fc-50a7-a3ef-3e4540157524"
* type = #document
* timestamp = "2019-10-10T15:35:00+02:00"
* entry[0].fullUrl = "urn:uuid:80370ec2-440d-51cd-b456-351b8a546cd2"
* entry[0].resource = Inera4-1-Composition
* entry[1].fullUrl = "urn:uuid:8665622b-e3a2-5707-a943-00f260d41850"
* entry[1].resource = Inera4-1-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* entry[2].resource = Inera4-1-Patient-1
* entry[3].fullUrl = "urn:uuid:d5093235-4750-5eee-a297-a1009c103726"
* entry[3].resource = Inera4-1-Organization-lab
* entry[4].fullUrl = "urn:uuid:b212e3ed-4e4e-5f94-9801-a8e6119ce2ec"
* entry[4].resource = Inera4-1-Organization-recipient
* entry[5].fullUrl = "urn:uuid:31b78c13-2cf6-5323-915b-0974ea7e5ee5"
* entry[5].resource = Inera4-1-Organization-requester
* entry[6].fullUrl = "urn:uuid:de541cf1-c702-552d-b062-ad3761b032fc"
* entry[6].resource = Inera4-1-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:648a2f10-68ea-5609-aaf3-dc7736018053"
* entry[7].resource = Inera4-1-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:41ad592b-8af5-5046-a068-ee1118bf2331"
* entry[8].resource = Inera4-1-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:164dbeb7-6973-56c3-947a-9b83585c12f2"
* entry[9].resource = Inera4-1-Practitioner-author
* entry[10].fullUrl = "urn:uuid:49d09934-0416-557e-a909-fcdcf3e2de2b"
* entry[10].resource = Inera4-1-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:cff3c864-6a5b-5d6c-82fa-8d77524ddea7"
* entry[11].resource = Inera4-1-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:95b30b2e-9afd-5636-b13b-bdb72281bb8a"
* entry[12].resource = Inera4-1-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:3e3c418e-3fbd-50ec-8355-c9d28257ff5f"
* entry[13].resource = Inera4-1-Specimen-1
* entry[14].fullUrl = "urn:uuid:394c092e-f2dd-596b-abd9-d823129ada39"
* entry[14].resource = Inera4-1-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:3daeb267-cdbd-5369-a605-91f8cf3e0f25"
* entry[15].resource = Inera4-1-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:621d8212-0020-59ca-b778-56e2e3f268e7"
* entry[16].resource = Inera4-1-Observation-g1a3
* entry[17].fullUrl = "urn:uuid:505dee09-fc03-58d1-bfff-f0477519581f"
* entry[17].resource = Inera4-1-Observation-g1a4
* entry[18].fullUrl = "urn:uuid:310d9821-2e16-5ef4-9555-d68225d401d4"
* entry[18].resource = Inera4-1-Observation-g1a5

Instance: Inera4-1-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "80370ec2-440d-51cd-b456-351b8a546cd2"
* extension[informationRecipient].valueReference.reference = "urn:uuid:b212e3ed-4e4e-5f94-9801-a8e6119ce2ec"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:8665622b-e3a2-5707-a943-00f260d41850"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-21"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* date = "2019-10-10T15:35:00+02:00"
* author[0].reference = "urn:uuid:49d09934-0416-557e-a909-fcdcf3e2de2b"
* title = "Laboratoriesvar – ANA-diagnostik: ANA-IF och ANA specificiteter"
* attester[0].mode = #legal
* attester[0].time = "2019-10-10T15:35:00+02:00"
* attester[0].party.reference = "urn:uuid:95b30b2e-9afd-5636-b13b-bdb72281bb8a"
* section[0].title = "Bindvävssjukdom"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Antikroppar mot SSA/Ro60 och eller SSB är associerade med diagnosen SLE och Sjögrens syndrom.</p><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>P—ANA (IgG, IF)</td><td>positiv</td></tr><tr><td>P—dsDNA-ak (IgG)</td><td>&lt;40 kE/L</td></tr><tr><td>P—SSA/Ro60-ak (IgG)</td><td>62 kE/L</td></tr><tr><td>P—SSA/Ro52-ak (IgG)</td><td>negativ</td></tr><tr><td>P—SSB-ak (IgG)</td><td>69 kE/L</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:394c092e-f2dd-596b-abd9-d823129ada39"
* section[0].entry[1].reference = "urn:uuid:3daeb267-cdbd-5369-a605-91f8cf3e0f25"
* section[0].entry[2].reference = "urn:uuid:621d8212-0020-59ca-b778-56e2e3f268e7"
* section[0].entry[3].reference = "urn:uuid:505dee09-fc03-58d1-bfff-f0477519581f"
* section[0].entry[4].reference = "urn:uuid:310d9821-2e16-5ef4-9555-d68225d401d4"

Instance: Inera4-1-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "8665622b-e3a2-5707-a943-00f260d41850"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:80370ec2-440d-51cd-b456-351b8a546cd2"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-21"
* identifier[1].value = "LAB-IDENTIFIER-21"
* basedOn[0].reference = "urn:uuid:41ad592b-8af5-5046-a068-ee1118bf2331"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* issued = "2019-10-10T15:35:00+02:00"
* performer[0].reference = "urn:uuid:d5093235-4750-5eee-a297-a1009c103726"
* specimen[0].reference = "urn:uuid:3e3c418e-3fbd-50ec-8355-c9d28257ff5f"
* result[0].reference = "urn:uuid:394c092e-f2dd-596b-abd9-d823129ada39"
* result[1].reference = "urn:uuid:3daeb267-cdbd-5369-a605-91f8cf3e0f25"
* result[2].reference = "urn:uuid:621d8212-0020-59ca-b778-56e2e3f268e7"
* result[3].reference = "urn:uuid:505dee09-fc03-58d1-bfff-f0477519581f"
* result[4].reference = "urn:uuid:310d9821-2e16-5ef4-9555-d68225d401d4"

Instance: Inera4-1-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera4-1-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "d5093235-4750-5eee-a297-a1009c103726"
* name = "Laboratoriemedicin Västmanland"
* telecom[0].system = #phone
* telecom[0].value = "021-123 456 789"

Instance: Inera4-1-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "b212e3ed-4e4e-5f94-9801-a8e6119ce2ec"
* name = "Reumatologisk avdelning, Västmanland"

Instance: Inera4-1-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "31b78c13-2cf6-5323-915b-0974ea7e5ee5"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Reumatologisk avdelning, Västmanland"

Instance: Inera4-1-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "de541cf1-c702-552d-b062-ad3761b032fc"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Emma Andersson"

Instance: Inera4-1-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "648a2f10-68ea-5609-aaf3-dc7736018053"
* practitioner.reference = "urn:uuid:de541cf1-c702-552d-b062-ad3761b032fc"
* organization.reference = "urn:uuid:31b78c13-2cf6-5323-915b-0974ea7e5ee5"
* code[0].text = "Läkare"

Instance: Inera4-1-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "41ad592b-8af5-5046-a068-ee1118bf2331"
* identifier[0].value = "RID-21"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* authoredOn = "2019-10-10T15:35:00+02:00"
* requester.reference = "urn:uuid:648a2f10-68ea-5609-aaf3-dc7736018053"
* reasonCode[0].text = "SLE?"

Instance: Inera4-1-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "164dbeb7-6973-56c3-947a-9b83585c12f2"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera4-1-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "49d09934-0416-557e-a909-fcdcf3e2de2b"
* practitioner.reference = "urn:uuid:164dbeb7-6973-56c3-947a-9b83585c12f2"
* code[0].text = "Läkare"

Instance: Inera4-1-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "cff3c864-6a5b-5d6c-82fa-8d77524ddea7"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera4-1-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "95b30b2e-9afd-5636-b13b-bdb72281bb8a"
* practitioner.reference = "urn:uuid:cff3c864-6a5b-5d6c-82fa-8d77524ddea7"
* code[0].text = "Läkare"

Instance: Inera4-1-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "3e3c418e-3fbd-50ec-8355-c9d28257ff5f"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119297000
* type.text = "blod"
* subject.reference = "urn:uuid:a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* request[0].reference = "urn:uuid:41ad592b-8af5-5046-a068-ee1118bf2331"
* collection.collectedDateTime = "2019-10-10T15:35:00+02:00"

Instance: Inera4-1-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "394c092e-f2dd-596b-abd9-d823129ada39"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-21"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU28706
* code.text = "P—ANA (IgG, IF)"
* subject.reference = "urn:uuid:a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* effectiveDateTime = "2019-10-10T15:35:00+02:00"
* issued = "2019-10-10T16:35:00+02:00"
* performer[0].reference = "urn:uuid:d5093235-4750-5eee-a297-a1009c103726"
* specimen.reference = "urn:uuid:3e3c418e-3fbd-50ec-8355-c9d28257ff5f"
* basedOn[0].reference = "urn:uuid:41ad592b-8af5-5046-a068-ee1118bf2331"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #10828004
* valueCodeableConcept.text = "positiv"
* note[+].text = "Svagt påvisbart kornigt mönster."

Instance: Inera4-1-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "3daeb267-cdbd-5369-a605-91f8cf3e0f25"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-21"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12038
* code.text = "P—dsDNA-ak (IgG)"
* subject.reference = "urn:uuid:a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* effectiveDateTime = "2019-10-10T15:35:00+02:00"
* issued = "2019-10-10T16:35:00+02:00"
* performer[0].reference = "urn:uuid:d5093235-4750-5eee-a297-a1009c103726"
* specimen.reference = "urn:uuid:3e3c418e-3fbd-50ec-8355-c9d28257ff5f"
* basedOn[0].reference = "urn:uuid:41ad592b-8af5-5046-a068-ee1118bf2331"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 40
* valueQuantity.unit = "kE/L"
* valueQuantity.comparator = #"<"
* referenceRange[0].high.value = 40
* referenceRange[0].high.unit = "kE/L"
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"

Instance: Inera4-1-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "621d8212-0020-59ca-b778-56e2e3f268e7"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-21"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU18243
* code.text = "P—SSA/Ro60-ak (IgG)"
* subject.reference = "urn:uuid:a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* effectiveDateTime = "2019-10-10T15:35:00+02:00"
* issued = "2019-10-10T16:35:00+02:00"
* performer[0].reference = "urn:uuid:d5093235-4750-5eee-a297-a1009c103726"
* specimen.reference = "urn:uuid:3e3c418e-3fbd-50ec-8355-c9d28257ff5f"
* basedOn[0].reference = "urn:uuid:41ad592b-8af5-5046-a068-ee1118bf2331"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #68431000052104
* method.text = "ELISA"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 62
* valueQuantity.unit = "kE/L"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].high.value = 40
* referenceRange[0].high.unit = "kE/L"
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"

Instance: Inera4-1-Observation-g1a4
InstanceOf: SELabObservation
Usage: #inline
* id = "505dee09-fc03-58d1-bfff-f0477519581f"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-21"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU18237
* code.text = "P—SSA/Ro52-ak (IgG)"
* subject.reference = "urn:uuid:a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* effectiveDateTime = "2019-10-10T15:35:00+02:00"
* issued = "2019-10-10T16:35:00+02:00"
* performer[0].reference = "urn:uuid:d5093235-4750-5eee-a297-a1009c103726"
* specimen.reference = "urn:uuid:3e3c418e-3fbd-50ec-8355-c9d28257ff5f"
* basedOn[0].reference = "urn:uuid:41ad592b-8af5-5046-a068-ee1118bf2331"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #68431000052104
* method.text = "ELISA"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera4-1-Observation-g1a5
InstanceOf: SELabObservation
Usage: #inline
* id = "310d9821-2e16-5ef4-9555-d68225d401d4"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-21"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12567
* code.text = "P—SSB-ak (IgG)"
* subject.reference = "urn:uuid:a3445ca7-9865-54fe-9f30-6d938c9cf8f9"
* effectiveDateTime = "2019-10-10T15:35:00+02:00"
* issued = "2019-10-10T16:35:00+02:00"
* performer[0].reference = "urn:uuid:d5093235-4750-5eee-a297-a1009c103726"
* specimen.reference = "urn:uuid:3e3c418e-3fbd-50ec-8355-c9d28257ff5f"
* basedOn[0].reference = "urn:uuid:41ad592b-8af5-5046-a068-ee1118bf2331"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #68431000052104
* method.text = "ELISA"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 69
* valueQuantity.unit = "kE/L"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].high.value = 40
* referenceRange[0].high.unit = "kE/L"
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"
