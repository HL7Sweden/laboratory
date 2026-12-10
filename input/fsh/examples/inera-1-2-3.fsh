// Generated from the GLOO 4 XML in Inera's example 1.2.3 Virusserologi (CMV, EBV, Mässlingsvirus).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354329266/1.2.3+Virusserologi+CMV+EBV+M+sslingsvirus
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-2-3
InstanceOf: Bundle
Title: "Inera 1.2.3 Virusserologi (CMV, EBV, Mässlingsvirus)"
Description: "Example 1.2.3 *Virusserologi (CMV, EBV, Mässlingsvirus)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format A. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354329266/1.2.3+Virusserologi+CMV+EBV+M+sslingsvirus"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:4e7bd425-3aef-532b-aae6-2ac51ddcbbac"
* type = #document
* timestamp = "2020-01-05T12:05:00+01:00"
* entry[0].fullUrl = "urn:uuid:fee40901-6fe3-58c6-94d4-84e8b75c965c"
* entry[0].resource = Inera1-2-3-Composition
* entry[1].fullUrl = "urn:uuid:f8a1ea06-d0d2-5a05-a71a-fc8900204a78"
* entry[1].resource = Inera1-2-3-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:ed90b1f3-01ba-52f9-9bbc-1cdca86d997c"
* entry[2].resource = Inera1-2-3-Patient-1
* entry[3].fullUrl = "urn:uuid:17f8eea6-aa41-573b-a712-b91cc1c4d59e"
* entry[3].resource = Inera1-2-3-Organization-lab
* entry[4].fullUrl = "urn:uuid:21e1d5b5-0d97-5408-8879-f7dc5c774b6e"
* entry[4].resource = Inera1-2-3-Organization-recipient
* entry[5].fullUrl = "urn:uuid:9932c27d-4295-5741-bc67-85d6b0d2e22a"
* entry[5].resource = Inera1-2-3-Organization-requester
* entry[6].fullUrl = "urn:uuid:504cd2a8-30a3-5fb7-b0d0-f609b6b3732f"
* entry[6].resource = Inera1-2-3-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:9a0b8c69-4561-5135-aa09-97b4697664db"
* entry[7].resource = Inera1-2-3-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:807a8e7c-6da2-5b87-bea6-6746421e7346"
* entry[8].resource = Inera1-2-3-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:6ca4f303-95fe-5531-8bc0-ed3b73b90b14"
* entry[9].resource = Inera1-2-3-Practitioner-author
* entry[10].fullUrl = "urn:uuid:c247f5e3-a321-5168-ab9a-372308407566"
* entry[10].resource = Inera1-2-3-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:f4b06c18-3b1c-5f01-857c-ee9459ccfef7"
* entry[11].resource = Inera1-2-3-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:f2da8612-a9df-566f-8e6d-a163798fe67e"
* entry[12].resource = Inera1-2-3-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:b033d33a-da63-55a5-b001-9308440606c3"
* entry[13].resource = Inera1-2-3-Specimen-1
* entry[14].fullUrl = "urn:uuid:180a8fdd-f7eb-51bb-98af-21ec66fb1c84"
* entry[14].resource = Inera1-2-3-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:8561dc9f-a2cd-50c7-95d5-6a584347b06d"
* entry[15].resource = Inera1-2-3-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:7c135f46-ebc1-5ec1-b8e1-8da6a5ee7732"
* entry[16].resource = Inera1-2-3-Observation-g1a3
* entry[17].fullUrl = "urn:uuid:e4d6858e-2953-5c74-b364-7ac461968ae6"
* entry[17].resource = Inera1-2-3-Observation-g1a4

Instance: Inera1-2-3-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "fee40901-6fe3-58c6-94d4-84e8b75c965c"
* extension[informationRecipient].valueReference.reference = "urn:uuid:21e1d5b5-0d97-5408-8879-f7dc5c774b6e"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:f8a1ea06-d0d2-5a05-a71a-fc8900204a78"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-3"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:ed90b1f3-01ba-52f9-9bbc-1cdca86d997c"
* date = "2020-01-05T12:05:00+01:00"
* author[0].reference = "urn:uuid:c247f5e3-a321-5168-ab9a-372308407566"
* title = "Laboratoriesvar – Virusserologi (CMV, EBV, Mässlingsvirus)"
* attester[0].mode = #legal
* attester[0].time = "2020-01-05T12:05:00+01:00"
* attester[0].party.reference = "urn:uuid:f2da8612-a9df-566f-8e6d-a163798fe67e"
* section[0].title = "Analyser"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>P—CMV IgG-ak</td><td>&gt;250,0 AU/mL</td></tr><tr><td>P—CMV IgM-ak</td><td>negativ</td></tr><tr><td>P—EBV, EBNA IgG-ak</td><td>påvisad</td></tr><tr><td>P—Mässlingsvirus IgG-ak</td><td>123 AU/mL</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:180a8fdd-f7eb-51bb-98af-21ec66fb1c84"
* section[0].entry[1].reference = "urn:uuid:8561dc9f-a2cd-50c7-95d5-6a584347b06d"
* section[0].entry[2].reference = "urn:uuid:7c135f46-ebc1-5ec1-b8e1-8da6a5ee7732"
* section[0].entry[3].reference = "urn:uuid:e4d6858e-2953-5c74-b364-7ac461968ae6"

Instance: Inera1-2-3-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "f8a1ea06-d0d2-5a05-a71a-fc8900204a78"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:fee40901-6fe3-58c6-94d4-84e8b75c965c"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-3"
* identifier[1].value = "LAB-IDENTIFIER-1"
* basedOn[0].reference = "urn:uuid:807a8e7c-6da2-5b87-bea6-6746421e7346"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:ed90b1f3-01ba-52f9-9bbc-1cdca86d997c"
* issued = "2020-01-05T12:05:00+01:00"
* performer[0].reference = "urn:uuid:17f8eea6-aa41-573b-a712-b91cc1c4d59e"
* specimen[0].reference = "urn:uuid:b033d33a-da63-55a5-b001-9308440606c3"
* result[0].reference = "urn:uuid:180a8fdd-f7eb-51bb-98af-21ec66fb1c84"
* result[1].reference = "urn:uuid:8561dc9f-a2cd-50c7-95d5-6a584347b06d"
* result[2].reference = "urn:uuid:7c135f46-ebc1-5ec1-b8e1-8da6a5ee7732"
* result[3].reference = "urn:uuid:e4d6858e-2953-5c74-b364-7ac461968ae6"

Instance: Inera1-2-3-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "ed90b1f3-01ba-52f9-9bbc-1cdca86d997c"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-2-3-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "17f8eea6-aa41-573b-a712-b91cc1c4d59e"
* name = "Laboratoriemedicin Gävleborg"
* telecom[0].system = #phone
* telecom[0].value = "026-123 456 789"

Instance: Inera1-2-3-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "21e1d5b5-0d97-5408-8879-f7dc5c774b6e"
* name = "Infektionsavdelning, Gävleborg"

Instance: Inera1-2-3-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "9932c27d-4295-5741-bc67-85d6b0d2e22a"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Infektionsavdelning, Gävleborg"

Instance: Inera1-2-3-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "504cd2a8-30a3-5fb7-b0d0-f609b6b3732f"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Sara Karlsson"

Instance: Inera1-2-3-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "9a0b8c69-4561-5135-aa09-97b4697664db"
* practitioner.reference = "urn:uuid:504cd2a8-30a3-5fb7-b0d0-f609b6b3732f"
* organization.reference = "urn:uuid:9932c27d-4295-5741-bc67-85d6b0d2e22a"
* code[0].text = "Läkare"

Instance: Inera1-2-3-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "807a8e7c-6da2-5b87-bea6-6746421e7346"
* identifier[0].value = "RID-1"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:ed90b1f3-01ba-52f9-9bbc-1cdca86d997c"
* authoredOn = "2020-01-05T12:05:00+01:00"
* requester.reference = "urn:uuid:9a0b8c69-4561-5135-aa09-97b4697664db"
* reasonCode[0].text = "Infektion?"

Instance: Inera1-2-3-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "6ca4f303-95fe-5531-8bc0-ed3b73b90b14"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera1-2-3-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "c247f5e3-a321-5168-ab9a-372308407566"
* practitioner.reference = "urn:uuid:6ca4f303-95fe-5531-8bc0-ed3b73b90b14"
* code[0].text = "Läkare"

Instance: Inera1-2-3-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "f4b06c18-3b1c-5f01-857c-ee9459ccfef7"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera1-2-3-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "f2da8612-a9df-566f-8e6d-a163798fe67e"
* practitioner.reference = "urn:uuid:f4b06c18-3b1c-5f01-857c-ee9459ccfef7"
* code[0].text = "Läkare"

Instance: Inera1-2-3-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "b033d33a-da63-55a5-b001-9308440606c3"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #119364003
* type.text = "serum"
* subject.reference = "urn:uuid:ed90b1f3-01ba-52f9-9bbc-1cdca86d997c"
* request[0].reference = "urn:uuid:807a8e7c-6da2-5b87-bea6-6746421e7346"
* collection.collectedDateTime = "2020-01-05T12:05:00+01:00"

Instance: Inera1-2-3-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "180a8fdd-f7eb-51bb-98af-21ec66fb1c84"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-3"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12067
* code.text = "P—CMV IgG-ak"
* subject.reference = "urn:uuid:ed90b1f3-01ba-52f9-9bbc-1cdca86d997c"
* effectiveDateTime = "2020-01-05T12:05:00+01:00"
* issued = "2020-01-05T13:05:00+01:00"
* performer[0].reference = "urn:uuid:17f8eea6-aa41-573b-a712-b91cc1c4d59e"
* specimen.reference = "urn:uuid:b033d33a-da63-55a5-b001-9308440606c3"
* basedOn[0].reference = "urn:uuid:807a8e7c-6da2-5b87-bea6-6746421e7346"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 250.0
* valueQuantity.unit = "AU/mL"
* valueQuantity.comparator = #">"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #260373001
* interpretation[0].text = "påvisad"

Instance: Inera1-2-3-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "8561dc9f-a2cd-50c7-95d5-6a584347b06d"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-3"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU14138
* code.text = "P—CMV IgM-ak"
* subject.reference = "urn:uuid:ed90b1f3-01ba-52f9-9bbc-1cdca86d997c"
* effectiveDateTime = "2020-01-05T12:05:00+01:00"
* issued = "2020-01-05T13:05:00+01:00"
* performer[0].reference = "urn:uuid:17f8eea6-aa41-573b-a712-b91cc1c4d59e"
* specimen.reference = "urn:uuid:b033d33a-da63-55a5-b001-9308440606c3"
* basedOn[0].reference = "urn:uuid:807a8e7c-6da2-5b87-bea6-6746421e7346"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"

Instance: Inera1-2-3-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "7c135f46-ebc1-5ec1-b8e1-8da6a5ee7732"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-3"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12085
* code.text = "P—EBV, EBNA IgG-ak"
* subject.reference = "urn:uuid:ed90b1f3-01ba-52f9-9bbc-1cdca86d997c"
* effectiveDateTime = "2020-01-05T12:05:00+01:00"
* issued = "2020-01-05T13:05:00+01:00"
* performer[0].reference = "urn:uuid:17f8eea6-aa41-573b-a712-b91cc1c4d59e"
* specimen.reference = "urn:uuid:b033d33a-da63-55a5-b001-9308440606c3"
* basedOn[0].reference = "urn:uuid:807a8e7c-6da2-5b87-bea6-6746421e7346"
* extension[accredited].valueBoolean = true
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260373001
* valueCodeableConcept.text = "påvisad"

Instance: Inera1-2-3-Observation-g1a4
InstanceOf: SELabObservation
Usage: #inline
* id = "e4d6858e-2953-5c74-b364-7ac461968ae6"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-3"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU17734
* code.text = "P—Mässlingsvirus IgG-ak"
* subject.reference = "urn:uuid:ed90b1f3-01ba-52f9-9bbc-1cdca86d997c"
* effectiveDateTime = "2020-01-05T12:05:00+01:00"
* issued = "2020-01-05T13:05:00+01:00"
* performer[0].reference = "urn:uuid:17f8eea6-aa41-573b-a712-b91cc1c4d59e"
* specimen.reference = "urn:uuid:b033d33a-da63-55a5-b001-9308440606c3"
* basedOn[0].reference = "urn:uuid:807a8e7c-6da2-5b87-bea6-6746421e7346"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 123
* valueQuantity.unit = "AU/mL"
* interpretation[0].coding[0].system = "http://snomed.info/sct"
* interpretation[0].coding[0].version = "http://snomed.info/sct/45991000052106"
* interpretation[0].coding[0].code = #260373001
* interpretation[0].text = "påvisad"
