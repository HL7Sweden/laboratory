// Generated from the GLOO 4 XML in Inera's example 1.2.5 Samtest (Intratekala antikroppar).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3352068273/1.2.5+Samtest+Intratekala+antikroppar
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-2-5
InstanceOf: Bundle
Title: "Inera 1.2.5 Samtest (Intratekala antikroppar)"
Description: "Example 1.2.5 *Samtest (Intratekala antikroppar)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format C, clinical scenario C-E01. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3352068273/1.2.5+Samtest+Intratekala+antikroppar"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a8e00cb1-e0a4-50af-ac77-bbd7ee9ac866"
* type = #document
* timestamp = "2017-11-29T09:15:00+01:00"
* entry[0].fullUrl = "urn:uuid:2aead8a5-aae9-5327-944a-cefe375787b0"
* entry[0].resource = Inera1-2-5-Composition
* entry[1].fullUrl = "urn:uuid:0808d865-2d43-57c6-8bb1-e8cd754bfe9a"
* entry[1].resource = Inera1-2-5-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:7d9c5855-02af-5d7a-99d7-3f34efa470f9"
* entry[2].resource = Inera1-2-5-Patient-1
* entry[3].fullUrl = "urn:uuid:a6edea4d-a6f2-5605-a13e-59589ee9de66"
* entry[3].resource = Inera1-2-5-Organization-lab
* entry[4].fullUrl = "urn:uuid:f1f5058c-f398-5260-a6d5-6db1f75206a5"
* entry[4].resource = Inera1-2-5-Organization-recipient
* entry[5].fullUrl = "urn:uuid:55082cb2-3144-54fe-a9ff-ebcebf47ad5b"
* entry[5].resource = Inera1-2-5-Organization-requester
* entry[6].fullUrl = "urn:uuid:74820b11-c2fa-5503-9a08-b68a63bffb5f"
* entry[6].resource = Inera1-2-5-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:0b7cc14e-42da-5b7e-bb12-4a0f57bbb9f4"
* entry[7].resource = Inera1-2-5-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:89d84b5d-2212-5362-8e8f-c3f9e3d85cc2"
* entry[8].resource = Inera1-2-5-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:bbf93cb3-b2bb-531c-8559-e63e36448ede"
* entry[9].resource = Inera1-2-5-Practitioner-author
* entry[10].fullUrl = "urn:uuid:a8e969f0-81b9-5607-ad89-8775451b84ce"
* entry[10].resource = Inera1-2-5-PractitionerRole-author
* entry[11].fullUrl = "urn:uuid:3350ff70-e9bb-588e-8d69-7ad4c69f354c"
* entry[11].resource = Inera1-2-5-Practitioner-signer
* entry[12].fullUrl = "urn:uuid:4654fb2b-447d-5aa0-acc1-1b89b0c2ff60"
* entry[12].resource = Inera1-2-5-PractitionerRole-signer
* entry[13].fullUrl = "urn:uuid:c98756ed-6f53-5d18-9e9e-dee47564adf0"
* entry[13].resource = Inera1-2-5-Specimen-1
* entry[14].fullUrl = "urn:uuid:6ddc7b5f-ad78-55af-979e-79bbf9034535"
* entry[14].resource = Inera1-2-5-Observation-g1a1
* entry[15].fullUrl = "urn:uuid:5f5eae91-6bb0-56e4-897d-b098ab8bf34c"
* entry[15].resource = Inera1-2-5-Observation-g1a2
* entry[16].fullUrl = "urn:uuid:a0103e51-891c-5c80-951b-6ef5bae0a419"
* entry[16].resource = Inera1-2-5-Observation-g1a3

Instance: Inera1-2-5-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "2aead8a5-aae9-5327-944a-cefe375787b0"
* extension[informationRecipient].valueReference.reference = "urn:uuid:f1f5058c-f398-5260-a6d5-6db1f75206a5"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:0808d865-2d43-57c6-8bb1-e8cd754bfe9a"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-5"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:7d9c5855-02af-5d7a-99d7-3f34efa470f9"
* date = "2017-11-29T09:15:00+01:00"
* author[0].reference = "urn:uuid:a8e969f0-81b9-5607-ad89-8775451b84ce"
* title = "Laboratoriesvar – Samtest (Intratekala antikroppar)"
* attester[0].mode = #legal
* attester[0].time = "2017-11-30T09:15:00+01:00"
* attester[0].party.reference = "urn:uuid:4654fb2b-447d-5aa0-acc1-1b89b0c2ff60"
* section[0].title = "Samtest"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Ingen intratekal antikroppsproduktion påvisad</p><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>Csv—HSV 1+2 IgG-ak</td><td>&lt;10</td></tr><tr><td>Csv—VZV IgG-ak</td><td>10</td></tr><tr><td>Csv—Mässlingsvirus IgG-ak</td><td>100</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:6ddc7b5f-ad78-55af-979e-79bbf9034535"
* section[0].entry[1].reference = "urn:uuid:5f5eae91-6bb0-56e4-897d-b098ab8bf34c"
* section[0].entry[2].reference = "urn:uuid:a0103e51-891c-5c80-951b-6ef5bae0a419"

Instance: Inera1-2-5-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "0808d865-2d43-57c6-8bb1-e8cd754bfe9a"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:2aead8a5-aae9-5327-944a-cefe375787b0"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-5"
* identifier[1].value = "LAB-IDENTIFIER-1"
* basedOn[0].reference = "urn:uuid:89d84b5d-2212-5362-8e8f-c3f9e3d85cc2"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:7d9c5855-02af-5d7a-99d7-3f34efa470f9"
* issued = "2017-11-29T09:15:00+01:00"
* performer[0].reference = "urn:uuid:a6edea4d-a6f2-5605-a13e-59589ee9de66"
* specimen[0].reference = "urn:uuid:c98756ed-6f53-5d18-9e9e-dee47564adf0"
* result[0].reference = "urn:uuid:6ddc7b5f-ad78-55af-979e-79bbf9034535"
* result[1].reference = "urn:uuid:5f5eae91-6bb0-56e4-897d-b098ab8bf34c"
* result[2].reference = "urn:uuid:a0103e51-891c-5c80-951b-6ef5bae0a419"

Instance: Inera1-2-5-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "7d9c5855-02af-5d7a-99d7-3f34efa470f9"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-2-5-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "a6edea4d-a6f2-5605-a13e-59589ee9de66"
* name = "Laboratoriemedicin Östergötland"
* telecom[0].system = #phone
* telecom[0].value = "011-123 456 789"

Instance: Inera1-2-5-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "f1f5058c-f398-5260-a6d5-6db1f75206a5"
* name = "Neurologisk avdelning, Östergötland"

Instance: Inera1-2-5-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "55082cb2-3144-54fe-a9ff-ebcebf47ad5b"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TSTNMT2321000156-1003"
* name = "Neurologisk avdelning, Östergötland"

Instance: Inera1-2-5-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "74820b11-c2fa-5503-9a08-b68a63bffb5f"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Emma Persson"

Instance: Inera1-2-5-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "0b7cc14e-42da-5b7e-bb12-4a0f57bbb9f4"
* practitioner.reference = "urn:uuid:74820b11-c2fa-5503-9a08-b68a63bffb5f"
* organization.reference = "urn:uuid:55082cb2-3144-54fe-a9ff-ebcebf47ad5b"
* code[0].text = "Läkare"

Instance: Inera1-2-5-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "89d84b5d-2212-5362-8e8f-c3f9e3d85cc2"
* identifier[0].value = "RID-1"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:7d9c5855-02af-5d7a-99d7-3f34efa470f9"
* authoredOn = "2017-11-29T09:15:00+01:00"
* requester.reference = "urn:uuid:0b7cc14e-42da-5b7e-bb12-4a0f57bbb9f4"
* reasonCode[0].text = "Intratekala antikroppar?"

Instance: Inera1-2-5-Practitioner-author
InstanceOf: SELabPractitioner
Usage: #inline
* id = "bbf93cb3-b2bb-531c-8559-e63e36448ede"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "PC Jersild"

Instance: Inera1-2-5-PractitionerRole-author
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "a8e969f0-81b9-5607-ad89-8775451b84ce"
* practitioner.reference = "urn:uuid:bbf93cb3-b2bb-531c-8559-e63e36448ede"
* code[0].text = "Läkare"

Instance: Inera1-2-5-Practitioner-signer
InstanceOf: SELabPractitioner
Usage: #inline
* id = "3350ff70-e9bb-588e-8d69-7ad4c69f354c"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE162321000024-0004"
* name.text = "Marie Carlsson"

Instance: Inera1-2-5-PractitionerRole-signer
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "4654fb2b-447d-5aa0-acc1-1b89b0c2ff60"
* practitioner.reference = "urn:uuid:3350ff70-e9bb-588e-8d69-7ad4c69f354c"
* code[0].text = "Läkare"

Instance: Inera1-2-5-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "c98756ed-6f53-5d18-9e9e-dee47564adf0"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #258450006
* type.text = "cerebrospinalvätska"
* subject.reference = "urn:uuid:7d9c5855-02af-5d7a-99d7-3f34efa470f9"
* request[0].reference = "urn:uuid:89d84b5d-2212-5362-8e8f-c3f9e3d85cc2"
* collection.collectedDateTime = "2017-11-29T09:15:00+01:00"

Instance: Inera1-2-5-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "6ddc7b5f-ad78-55af-979e-79bbf9034535"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-5"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU60444
* code.text = "Csv—HSV 1+2 IgG-ak"
* subject.reference = "urn:uuid:7d9c5855-02af-5d7a-99d7-3f34efa470f9"
* effectiveDateTime = "2017-11-29T09:15:00+01:00"
* issued = "2017-11-29T16:00:00+01:00"
* performer[0].reference = "urn:uuid:a6edea4d-a6f2-5605-a13e-59589ee9de66"
* specimen.reference = "urn:uuid:c98756ed-6f53-5d18-9e9e-dee47564adf0"
* basedOn[0].reference = "urn:uuid:89d84b5d-2212-5362-8e8f-c3f9e3d85cc2"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 10
* valueQuantity.comparator = #"<"
* note[+].text = "Samtidigt testat prov: 20171129. Serum 100"

Instance: Inera1-2-5-Observation-g1a2
InstanceOf: SELabObservation
Usage: #inline
* id = "5f5eae91-6bb0-56e4-897d-b098ab8bf34c"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-5"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU12440
* code.text = "Csv—VZV IgG-ak"
* subject.reference = "urn:uuid:7d9c5855-02af-5d7a-99d7-3f34efa470f9"
* effectiveDateTime = "2017-11-29T09:15:00+01:00"
* issued = "2017-11-29T16:00:00+01:00"
* performer[0].reference = "urn:uuid:a6edea4d-a6f2-5605-a13e-59589ee9de66"
* specimen.reference = "urn:uuid:c98756ed-6f53-5d18-9e9e-dee47564adf0"
* basedOn[0].reference = "urn:uuid:89d84b5d-2212-5362-8e8f-c3f9e3d85cc2"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 10
* note[+].text = "Samtidigt testat prov: 20171129. Serum 1000"

Instance: Inera1-2-5-Observation-g1a3
InstanceOf: SELabObservation
Usage: #inline
* id = "a0103e51-891c-5c80-951b-6ef5bae0a419"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-5"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU58622
* code.text = "Csv—Mässlingsvirus IgG-ak"
* subject.reference = "urn:uuid:7d9c5855-02af-5d7a-99d7-3f34efa470f9"
* effectiveDateTime = "2017-11-29T09:15:00+01:00"
* issued = "2017-11-29T16:00:00+01:00"
* performer[0].reference = "urn:uuid:a6edea4d-a6f2-5605-a13e-59589ee9de66"
* specimen.reference = "urn:uuid:c98756ed-6f53-5d18-9e9e-dee47564adf0"
* basedOn[0].reference = "urn:uuid:89d84b5d-2212-5362-8e8f-c3f9e3d85cc2"
* extension[accredited].valueBoolean = true
* valueQuantity.value = 100
* note[+].text = "Samtidigt testat prov: 20171129. Serum 10000"
