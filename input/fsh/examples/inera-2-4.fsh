// Generated from the GLOO 4 XML in Inera's example 2.4 Diabetesdiagnostik.
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3537863486/2.4+Diabetesdiagnostik
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-2-4
InstanceOf: Bundle
Title: "Inera 2.4 Diabetesdiagnostik"
Description: "Example 2.4 *Diabetesdiagnostik* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3537863486/2.4+Diabetesdiagnostik"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:9b77313f-bf84-5737-9413-8dbba62f6ea9"
* type = #document
* timestamp = "2024-01-30T15:30:00+01:00"
* entry[0].fullUrl = "urn:uuid:85d3a04a-7c5c-58f2-8021-ee59beac57d1"
* entry[0].resource = Inera2-4-Composition
* entry[1].fullUrl = "urn:uuid:eba8d6f1-4cb8-5101-b1c9-f9bda69ffaf3"
* entry[1].resource = Inera2-4-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* entry[2].resource = Inera2-4-Patient-1
* entry[3].fullUrl = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* entry[3].resource = Inera2-4-Organization-lab
* entry[4].fullUrl = "urn:uuid:e0b9ee93-1853-5c24-afc2-c9ef12891f9f"
* entry[4].resource = Inera2-4-Organization-recipient
* entry[5].fullUrl = "urn:uuid:5778e907-b89b-5ff6-b8cb-24cbdd735db0"
* entry[5].resource = Inera2-4-Organization-requester
* entry[6].fullUrl = "urn:uuid:630c10ae-ced8-5cdb-974f-051337b0d556"
* entry[6].resource = Inera2-4-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:e9f70ff5-5597-5651-b02e-307803a6f1a3"
* entry[7].resource = Inera2-4-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* entry[8].resource = Inera2-4-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:31b85e12-80e2-51a9-8aba-8e0887468434"
* entry[9].resource = Inera2-4-Practitioner-author
* entry[10].fullUrl = "urn:uuid:50569f5a-7a1b-51a8-9582-1c46cf173ae6"
* entry[10].resource = Inera2-4-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:04ad4c24-4d11-5126-a517-54ee4540e066"
* entry[11].resource = Inera2-4-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:552a3af8-fc18-5653-863b-9989710fcd85"
* entry[12].resource = Inera2-4-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* entry[13].resource = Inera2-4-Specimen-1
* entry[14].fullUrl = "urn:uuid:88ad97df-9955-50ab-9ec2-cd3af7aa1aa0"
* entry[14].resource = Inera2-4-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:9239ecc7-801a-5df7-95ba-e87f25c2c388"
* entry[15].resource = Inera2-4-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:4aa7cf75-bb8f-5b0f-83a0-464d97996694"
* entry[16].resource = Inera2-4-Observation-g1a3
* entry[17].fullUrl = "urn:uuid:825fc9b9-00d0-5da9-b484-b9d0658df6a6"
* entry[17].resource = Inera2-4-Observation-g1a4
* entry[18].fullUrl = "urn:uuid:4dc1f8e8-9892-57d3-a0d1-8fc55c40c5c3"
* entry[18].resource = Inera2-4-Observation-g1a5
* entry[19].fullUrl = "urn:uuid:3fa7b9c5-e139-55df-9753-966ff4a2ce0f"
* entry[19].resource = Inera2-4-Observation-g1a6
* entry[20].fullUrl = "urn:uuid:eea4a5a4-d5a8-5264-b6ec-0fbf74f5bdcf"
* entry[20].resource = Inera2-4-Observation-g1a7
* entry[21].fullUrl = "urn:uuid:52181b42-4029-565c-a84e-38e5ee149bcc"
* entry[21].resource = Inera2-4-Observation-g1a8
* entry[22].fullUrl = "urn:uuid:868c93e5-2aff-5e48-8acb-771de2f25f7c"
* entry[22].resource = Inera2-4-Observation-g1a9
* entry[23].fullUrl = "urn:uuid:7b3d0d90-7380-5bb0-8453-cf4048a980ee"
* entry[23].resource = Inera2-4-Observation-g1a10

Instance: Inera2-4-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "85d3a04a-7c5c-58f2-8021-ee59beac57d1"
* extension[informationRecipient].valueReference.reference = "urn:uuid:e0b9ee93-1853-5c24-afc2-c9ef12891f9f"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:eba8d6f1-4cb8-5101-b1c9-f9bda69ffaf3"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* date = "2024-01-30T15:30:00+01:00"
* author[0].reference = "urn:uuid:50569f5a-7a1b-51a8-9582-1c46cf173ae6"
* title = "Laboratoriesvar – Diabetesdiagnostik"
* attester[0].mode = #legal
* attester[0].time = "2024-01-31T15:30:00+01:00"
* attester[0].party.reference = "urn:uuid:552a3af8-fc18-5653-863b-9989710fcd85"
* section[0].title = "Diabetesdiagnostik"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>P—Glukos</td><td>15,3 mmol/L</td></tr><tr><td>B—HbA1c (IFCC)</td><td>54 mmol/mol</td></tr><tr><td>P—GAD65-ak (IgG, ELISA)</td><td>12 kIE/L</td></tr><tr><td>P—Ö-cell(IA-2)-ak</td><td>9 kIE/L</td></tr><tr><td>P—C-peptid</td><td>0,42 nmol/L</td></tr><tr><td>P—Kolesterol</td><td>5,7 mmol/L</td></tr><tr><td>P—HDL-kolesterol</td><td>2,1 mmol/L</td></tr><tr><td>P—LDL-kolesterol, direkt</td><td>2,6 mmol/L</td></tr><tr><td>P—non-HDL-kolesterol</td><td>3,6 mmol/L</td></tr><tr><td>P—Triglycerider</td><td>4,2 mmol/L</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:88ad97df-9955-50ab-9ec2-cd3af7aa1aa0"
* section[0].entry[1].reference = "urn:uuid:9239ecc7-801a-5df7-95ba-e87f25c2c388"
* section[0].entry[2].reference = "urn:uuid:4aa7cf75-bb8f-5b0f-83a0-464d97996694"
* section[0].entry[3].reference = "urn:uuid:825fc9b9-00d0-5da9-b484-b9d0658df6a6"
* section[0].entry[4].reference = "urn:uuid:4dc1f8e8-9892-57d3-a0d1-8fc55c40c5c3"
* section[0].entry[5].reference = "urn:uuid:3fa7b9c5-e139-55df-9753-966ff4a2ce0f"
* section[0].entry[6].reference = "urn:uuid:eea4a5a4-d5a8-5264-b6ec-0fbf74f5bdcf"
* section[0].entry[7].reference = "urn:uuid:52181b42-4029-565c-a84e-38e5ee149bcc"
* section[0].entry[8].reference = "urn:uuid:868c93e5-2aff-5e48-8acb-771de2f25f7c"
* section[0].entry[9].reference = "urn:uuid:7b3d0d90-7380-5bb0-8453-cf4048a980ee"

Instance: Inera2-4-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "eba8d6f1-4cb8-5101-b1c9-f9bda69ffaf3"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:85d3a04a-7c5c-58f2-8021-ee59beac57d1"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* identifier[1].value = "LAB-IDENTIFIER-19"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* issued = "2024-01-30T15:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen[0].reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* result[0].reference = "urn:uuid:88ad97df-9955-50ab-9ec2-cd3af7aa1aa0"
* result[1].reference = "urn:uuid:9239ecc7-801a-5df7-95ba-e87f25c2c388"
* result[2].reference = "urn:uuid:4aa7cf75-bb8f-5b0f-83a0-464d97996694"
* result[3].reference = "urn:uuid:825fc9b9-00d0-5da9-b484-b9d0658df6a6"
* result[4].reference = "urn:uuid:4dc1f8e8-9892-57d3-a0d1-8fc55c40c5c3"
* result[5].reference = "urn:uuid:3fa7b9c5-e139-55df-9753-966ff4a2ce0f"
* result[6].reference = "urn:uuid:eea4a5a4-d5a8-5264-b6ec-0fbf74f5bdcf"
* result[7].reference = "urn:uuid:52181b42-4029-565c-a84e-38e5ee149bcc"
* result[8].reference = "urn:uuid:868c93e5-2aff-5e48-8acb-771de2f25f7c"
* result[9].reference = "urn:uuid:7b3d0d90-7380-5bb0-8453-cf4048a980ee"

Instance: Inera2-4-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "8603f19e-11f8-5013-a401-d393e726b0eb"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera2-4-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "4aca43ad-e991-58c1-8774-aea9cbf183e8"
* name = "Laboratoriemedicin Uppsala"
* telecom[0].system = #phone
* telecom[0].value = "018-123 456 789"

Instance: Inera2-4-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "e0b9ee93-1853-5c24-afc2-c9ef12891f9f"
* name = "Diabetes- och endokrinmottagningen, Uppsala"

Instance: Inera2-4-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "5778e907-b89b-5ff6-b8cb-24cbdd735db0"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Diabetes- och endokrinmottagningen, Uppsala"

Instance: Inera2-4-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "630c10ae-ced8-5cdb-974f-051337b0d556"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Erik Andersson"

Instance: Inera2-4-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "e9f70ff5-5597-5651-b02e-307803a6f1a3"
* practitioner.reference = "urn:uuid:630c10ae-ced8-5cdb-974f-051337b0d556"
* organization.reference = "urn:uuid:5778e907-b89b-5ff6-b8cb-24cbdd735db0"
* code[0].text = "Läkare"

Instance: Inera2-4-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "56318bcf-473a-5dde-a531-483c3703a005"
* identifier[0].value = "RID-19"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* authoredOn = "2024-01-30T15:30:00+01:00"
* requester.reference = "urn:uuid:e9f70ff5-5597-5651-b02e-307803a6f1a3"
* reasonCode[0].text = "Diabetes?"

Instance: Inera2-4-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "31b85e12-80e2-51a9-8aba-8e0887468434"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera2-4-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "50569f5a-7a1b-51a8-9582-1c46cf173ae6"
* practitioner.reference = "urn:uuid:31b85e12-80e2-51a9-8aba-8e0887468434"
* code[0].text = "Läkare"

Instance: Inera2-4-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "04ad4c24-4d11-5126-a517-54ee4540e066"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera2-4-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "552a3af8-fc18-5653-863b-9989710fcd85"
* practitioner.reference = "urn:uuid:04ad4c24-4d11-5126-a517-54ee4540e066"
* code[0].text = "Läkare"

Instance: Inera2-4-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "2198d88f-238e-5f2b-a739-d142f720dd4d"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119297000
* type.text = "blod"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* request[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* collection.collectedDateTime = "2024-01-30T15:30:00+01:00"

Instance: Inera2-4-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "88ad97df-9955-50ab-9ec2-cd3af7aa1aa0"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU02192
* code.text = "P—Glukos"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* effectiveDateTime = "2024-01-30T15:30:00+01:00"
* issued = "2024-01-30T16:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen.reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* extension[accredited].valueBoolean = false
* note[+].text = "Kommentar för enskild analys"
* valueQuantity.value = 15.3
* valueQuantity.unit = "mmol/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mmol/L
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* note[+].text = "Angivelse av kommentar som rör laboratorieanalysresultatet"
* referenceRange[0].text = "4,2-6,3"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-4-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "9239ecc7-801a-5df7-95ba-e87f25c2c388"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU27300
* code.text = "B—HbA1c (IFCC)"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* effectiveDateTime = "2024-01-30T15:30:00+01:00"
* issued = "2024-01-30T16:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen.reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 54
* valueQuantity.unit = "mmol/mol"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mmol/mol
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].text = "31-46"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-4-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "4aa7cf75-bb8f-5b0f-83a0-464d97996694"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU28628
* code.text = "P—GAD65-ak (IgG, ELISA)"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* effectiveDateTime = "2024-01-30T15:30:00+01:00"
* issued = "2024-01-30T16:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen.reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 12
* valueQuantity.unit = "kIE/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"k[IU]/L"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].high.value = 5
* referenceRange[0].high.unit = "kIE/L"
* referenceRange[0].high.system = "http://unitsofmeasure.org"
* referenceRange[0].high.code = #"k[IU]/L"
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-4-Observation-g1a4
InstanceOf: SELabObservation
Usage: #inline
* id = "825fc9b9-00d0-5da9-b484-b9d0658df6a6"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU28739
* code.text = "P—Ö-cell(IA-2)-ak"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* effectiveDateTime = "2024-01-30T15:30:00+01:00"
* issued = "2024-01-30T16:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen.reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 9
* valueQuantity.unit = "kIE/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #"k[IU]/L"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].high.value = 7.5
* referenceRange[0].high.unit = "kIE/L"
* referenceRange[0].high.system = "http://unitsofmeasure.org"
* referenceRange[0].high.code = #"k[IU]/L"
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-4-Observation-g1a5
InstanceOf: SELabObservation
Usage: #inline
* id = "4dc1f8e8-9892-57d3-a0d1-8fc55c40c5c3"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU03247
* code.text = "P—C-peptid"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* effectiveDateTime = "2024-01-30T15:30:00+01:00"
* issued = "2024-01-30T16:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen.reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 0.42
* valueQuantity.unit = "nmol/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #nmol/L
* referenceRange[0].text = "0,37-1,47"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-4-Observation-g1a6
InstanceOf: SELabObservation
Usage: #inline
* id = "3fa7b9c5-e139-55df-9753-966ff4a2ce0f"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU01566
* code.text = "P—Kolesterol"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* effectiveDateTime = "2024-01-30T15:30:00+01:00"
* issued = "2024-01-30T16:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen.reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 5.7
* valueQuantity.unit = "mmol/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mmol/L
* referenceRange[0].text = "3,9-7,8"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-4-Observation-g1a7
InstanceOf: SELabObservation
Usage: #inline
* id = "eea4a5a4-d5a8-5264-b6ec-0fbf74f5bdcf"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU01567
* code.text = "P—HDL-kolesterol"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* effectiveDateTime = "2024-01-30T15:30:00+01:00"
* issued = "2024-01-30T16:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen.reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 2.1
* valueQuantity.unit = "mmol/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mmol/L
* referenceRange[0].text = "1,0-2,7"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-4-Observation-g1a8
InstanceOf: SELabObservation
Usage: #inline
* id = "52181b42-4029-565c-a84e-38e5ee149bcc"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "urn:oid:1.2.752.108.1"
* code.coding[0].code = #SWE05408
* code.text = "P—LDL-kolesterol, direkt"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* effectiveDateTime = "2024-01-30T15:30:00+01:00"
* issued = "2024-01-30T16:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen.reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 2.6
* valueQuantity.unit = "mmol/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mmol/L
* referenceRange[0].text = "2,0-5,3"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-4-Observation-g1a9
InstanceOf: SELabObservation
Usage: #inline
* id = "868c93e5-2aff-5e48-8acb-771de2f25f7c"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU29055
* code.text = "P—non-HDL-kolesterol"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* effectiveDateTime = "2024-01-30T15:30:00+01:00"
* issued = "2024-01-30T16:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen.reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 3.6
* valueQuantity.unit = "mmol/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mmol/L
* referenceRange[0].text = "2,4-6,2"
* referenceRange[0].appliesTo[0].text = "vuxna"

Instance: Inera2-4-Observation-g1a10
InstanceOf: SELabObservation
Usage: #inline
* id = "7b3d0d90-7380-5bb0-8453-cf4048a980ee"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-19"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU04094
* code.text = "P—Triglycerider"
* subject.reference = "urn:uuid:8603f19e-11f8-5013-a401-d393e726b0eb"
* effectiveDateTime = "2024-01-30T15:30:00+01:00"
* issued = "2024-01-30T16:30:00+01:00"
* performer[0].reference = "urn:uuid:4aca43ad-e991-58c1-8774-aea9cbf183e8"
* specimen.reference = "urn:uuid:2198d88f-238e-5f2b-a739-d142f720dd4d"
* basedOn[0].reference = "urn:uuid:56318bcf-473a-5dde-a531-483c3703a005"
* extension[accredited].valueBoolean = false
* valueQuantity.value = 4.2
* valueQuantity.unit = "mmol/L"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #mmol/L
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #394844007
* interpretation[0].text = "Utanför referensintervall"
* referenceRange[0].high.value = 2.6
* referenceRange[0].high.unit = "mmol/L"
* referenceRange[0].high.system = "http://unitsofmeasure.org"
* referenceRange[0].high.code = #mmol/L
* referenceRange[0].modifierExtension[+].url = "http://hl7.eu/fhir/laboratory/StructureDefinition/observation-reference-range-high-comparator"
* referenceRange[0].modifierExtension[=].valueCode = #"<"
* referenceRange[0].appliesTo[0].text = "vuxna"
