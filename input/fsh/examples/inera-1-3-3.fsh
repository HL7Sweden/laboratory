// Generated from the GLOO 4 XML in Inera's example 1.3.3 Urinodling: kvantitativ och resistensbestämning (SIR).
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354624510/1.3.3+Urinodling+kvantitativ+och+resistensbest+mning+SIR
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-3-3
InstanceOf: Bundle
Title: "Inera 1.3.3 Urinodling: kvantitativ och resistensbestämning (SIR)"
Description: "Example 1.3.3 *Urinodling: kvantitativ och resistensbestämning (SIR)* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format B, clinical scenario B-E03. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354624510/1.3.3+Urinodling+kvantitativ+och+resistensbest+mning+SIR"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:191bbb6e-8b15-5c90-afe5-cef619b0d5cb"
* type = #document
* timestamp = "2018-01-02T14:30:00+01:00"
* entry[0].fullUrl = "urn:uuid:61d06b12-3a26-5769-b539-3b6afb879b7f"
* entry[0].resource = Inera1-3-3-Composition
* entry[1].fullUrl = "urn:uuid:008d0901-2e41-596b-9c69-03f125751d49"
* entry[1].resource = Inera1-3-3-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* entry[2].resource = Inera1-3-3-Patient-1
* entry[3].fullUrl = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* entry[3].resource = Inera1-3-3-Organization-lab
* entry[4].fullUrl = "urn:uuid:272014b7-d2eb-59fa-86c4-af1a95ee7939"
* entry[4].resource = Inera1-3-3-Organization-recipient
* entry[5].fullUrl = "urn:uuid:b6a33e2d-6340-5b88-ac1b-5ca4f57f33ed"
* entry[5].resource = Inera1-3-3-Organization-requester
* entry[6].fullUrl = "urn:uuid:83de5fa0-ea04-5ea8-b4de-3852d8f63cdc"
* entry[6].resource = Inera1-3-3-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:01a51cc3-c79b-5409-a547-5a488fd4fcd4"
* entry[7].resource = Inera1-3-3-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* entry[8].resource = Inera1-3-3-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* entry[9].resource = Inera1-3-3-Specimen-1
* entry[10].fullUrl = "urn:uuid:ea7a05b5-4b71-563f-ac29-5b89533c3571"
* entry[10].resource = Inera1-3-3-Observation-g1a1r1d1
* entry[11].fullUrl = "urn:uuid:5089c7ee-776a-5f17-b548-0c0b06d5f018"
* entry[11].resource = Inera1-3-3-Observation-g1a1r1d2
* entry[12].fullUrl = "urn:uuid:1223e267-82e8-5ce6-b150-dae4ed0d9705"
* entry[12].resource = Inera1-3-3-Observation-g1a1r1d3
* entry[13].fullUrl = "urn:uuid:fb0841a3-6580-5714-a285-b699e4ae17eb"
* entry[13].resource = Inera1-3-3-Observation-g1a1r1d4
* entry[14].fullUrl = "urn:uuid:333eff89-1835-598b-9233-34a72f659379"
* entry[14].resource = Inera1-3-3-Observation-g1a1r1
* entry[15].fullUrl = "urn:uuid:9d5d479d-14cb-592a-8b2b-f7f417cb1eb1"
* entry[15].resource = Inera1-3-3-Observation-g1a1r2d1
* entry[16].fullUrl = "urn:uuid:4caf0bd6-8d23-5157-a56d-a3c7a7e9135b"
* entry[16].resource = Inera1-3-3-Observation-g1a1r2d2
* entry[17].fullUrl = "urn:uuid:a7788731-8fac-573d-a165-14554714b69c"
* entry[17].resource = Inera1-3-3-Observation-g1a1r2d3
* entry[18].fullUrl = "urn:uuid:5c735be9-6b4e-542a-8316-435aff90d21d"
* entry[18].resource = Inera1-3-3-Observation-g1a1r2d4
* entry[19].fullUrl = "urn:uuid:ea4f3569-629e-5ad0-906f-bfa1cf7d4744"
* entry[19].resource = Inera1-3-3-Observation-g1a1r2
* entry[20].fullUrl = "urn:uuid:2687af58-8e9c-5902-a287-5e29253791fa"
* entry[20].resource = Inera1-3-3-Observation-g1a1

Instance: Inera1-3-3-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "61d06b12-3a26-5769-b539-3b6afb879b7f"
* extension[informationRecipient].valueReference.reference = "urn:uuid:272014b7-d2eb-59fa-86c4-af1a95ee7939"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:008d0901-2e41-596b-9c69-03f125751d49"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-9"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* date = "2018-01-02T14:30:00+01:00"
* author[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* title = "Laboratoriesvar – Urinodling: kvantitativ och resistensbestämning (SIR)"
* section[0].title = "Urinodling"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>U(mittstr)—Bakterieodling</td><td></td></tr><tr><td>  U(mittstr)—Bakterieodling</td><td>Enterococcus faecalis</td></tr><tr><td>    Amoxicillin</td><td>S</td></tr><tr><td>    Piperacillin+Tazobaktam</td><td>S</td></tr><tr><td>    Ciprofloxacin</td><td>R</td></tr><tr><td>    Trimetoprim</td><td>I</td></tr><tr><td>  U(mittstr)—Bakterieodling</td><td>Escherichia coli</td></tr><tr><td>    Amoxicillin+Klavulansyra</td><td>S</td></tr><tr><td>    Mecillinam</td><td>S</td></tr><tr><td>    Nitrofurantoin</td><td>S</td></tr><tr><td>    Trimetoprim</td><td>S</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:2687af58-8e9c-5902-a287-5e29253791fa"

Instance: Inera1-3-3-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "008d0901-2e41-596b-9c69-03f125751d49"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:61d06b12-3a26-5769-b539-3b6afb879b7f"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-9"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* issued = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen[0].reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* result[0].reference = "urn:uuid:2687af58-8e9c-5902-a287-5e29253791fa"

Instance: Inera1-3-3-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "4ab6171f-a7be-5a30-b653-5feb529d568f"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-3-3-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* name = "Laboratoriemedicin Stockholm"
* telecom[0].system = #phone
* telecom[0].value = "08-123 456 789"

Instance: Inera1-3-3-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "272014b7-d2eb-59fa-86c4-af1a95ee7939"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Akutmottagning, Stockholm"

Instance: Inera1-3-3-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "b6a33e2d-6340-5b88-ac1b-5ca4f57f33ed"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Akutmottagning, Stockholm"

Instance: Inera1-3-3-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "83de5fa0-ea04-5ea8-b4de-3852d8f63cdc"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Johan Olsson"

Instance: Inera1-3-3-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "01a51cc3-c79b-5409-a547-5a488fd4fcd4"
* practitioner.reference = "urn:uuid:83de5fa0-ea04-5ea8-b4de-3852d8f63cdc"
* organization.reference = "urn:uuid:b6a33e2d-6340-5b88-ac1b-5ca4f57f33ed"
* code[0].text = "Läkare"

Instance: Inera1-3-3-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "7bbb778b-543e-5ab9-9419-33503172ce45"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-9"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* authoredOn = "2018-01-02T14:30:00+01:00"
* requester.reference = "urn:uuid:01a51cc3-c79b-5409-a547-5a488fd4fcd4"

Instance: Inera1-3-3-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "a895550f-6e23-5f4f-9a7a-1dd32957299e"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #258574006
* type.text = "urin, mittstråle"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* request[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* collection.collectedDateTime = "2018-01-02T14:30:00+01:00"

Instance: Inera1-3-3-Observation-g1a1r1d1
InstanceOf: SELabObservation
Usage: #inline
* id = "ea7a05b5-4b71-563f-ac29-5b89533c3571"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06001
* code.text = "Amoxicillin"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-3-Observation-g1a1r1d2
InstanceOf: SELabObservation
Usage: #inline
* id = "5089c7ee-776a-5f17-b548-0c0b06d5f018"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU07424
* code.text = "Piperacillin+Tazobaktam"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-3-Observation-g1a1r1d3
InstanceOf: SELabObservation
Usage: #inline
* id = "1223e267-82e8-5ce6-b150-dae4ed0d9705"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06049
* code.text = "Ciprofloxacin"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #30714006
* valueCodeableConcept.text = "R"

Instance: Inera1-3-3-Observation-g1a1r1d4
InstanceOf: SELabObservation
Usage: #inline
* id = "fb0841a3-6580-5714-a285-b699e4ae17eb"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06047
* code.text = "Trimetoprim"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #264841006
* valueCodeableConcept.text = "I"

Instance: Inera1-3-3-Observation-g1a1r1
InstanceOf: SELabObservation
Usage: #inline
* id = "333eff89-1835-598b-9233-34a72f659379"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06096
* code.text = "U(mittstr)—Bakterieodling"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #78065002
* valueCodeableConcept.text = "Enterococcus faecalis"
* note[+].text = "100 000 CFU/mL"
* hasMember[0].reference = "urn:uuid:ea7a05b5-4b71-563f-ac29-5b89533c3571"
* hasMember[1].reference = "urn:uuid:5089c7ee-776a-5f17-b548-0c0b06d5f018"
* hasMember[2].reference = "urn:uuid:1223e267-82e8-5ce6-b150-dae4ed0d9705"
* hasMember[3].reference = "urn:uuid:fb0841a3-6580-5714-a285-b699e4ae17eb"

Instance: Inera1-3-3-Observation-g1a1r2d1
InstanceOf: SELabObservation
Usage: #inline
* id = "9d5d479d-14cb-592a-8b2b-f7f417cb1eb1"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06002
* code.text = "Amoxicillin+Klavulansyra"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-3-Observation-g1a1r2d2
InstanceOf: SELabObservation
Usage: #inline
* id = "4caf0bd6-8d23-5157-a56d-a3c7a7e9135b"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06044
* code.text = "Mecillinam"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-3-Observation-g1a1r2d3
InstanceOf: SELabObservation
Usage: #inline
* id = "a7788731-8fac-573d-a165-14554714b69c"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06048
* code.text = "Nitrofurantoin"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-3-Observation-g1a1r2d4
InstanceOf: SELabObservation
Usage: #inline
* id = "5c735be9-6b4e-542a-8316-435aff90d21d"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06047
* code.text = "Trimetoprim"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #131196009
* valueCodeableConcept.text = "S"

Instance: Inera1-3-3-Observation-g1a1r2
InstanceOf: SELabObservation
Usage: #inline
* id = "ea4f3569-629e-5ad0-906f-bfa1cf7d4744"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06096
* code.text = "U(mittstr)—Bakterieodling"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #112283007
* valueCodeableConcept.text = "Escherichia coli"
* note[+].text = "100 000 CFU/mL"
* hasMember[0].reference = "urn:uuid:9d5d479d-14cb-592a-8b2b-f7f417cb1eb1"
* hasMember[1].reference = "urn:uuid:4caf0bd6-8d23-5157-a56d-a3c7a7e9135b"
* hasMember[2].reference = "urn:uuid:a7788731-8fac-573d-a165-14554714b69c"
* hasMember[3].reference = "urn:uuid:5c735be9-6b4e-542a-8316-435aff90d21d"

Instance: Inera1-3-3-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "2687af58-8e9c-5902-a287-5e29253791fa"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-9"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06096
* code.text = "U(mittstr)—Bakterieodling"
* subject.reference = "urn:uuid:4ab6171f-a7be-5a30-b653-5feb529d568f"
* effectiveDateTime = "2018-01-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:cd9fb6b6-1c20-542f-a10f-ea6abc6430eb"
* specimen.reference = "urn:uuid:a895550f-6e23-5f4f-9a7a-1dd32957299e"
* basedOn[0].reference = "urn:uuid:7bbb778b-543e-5ab9-9419-33503172ce45"
* method.coding[0].system = "http://snomed.info/sct"
* method.coding[0].version = "http://snomed.info/sct/45991000052106"
* method.coding[0].code = #703725008
* method.text = "odling"
* extension[accredited].valueBoolean = true
* hasMember[0].reference = "urn:uuid:333eff89-1835-598b-9233-34a72f659379"
* hasMember[1].reference = "urn:uuid:ea4f3569-629e-5ad0-906f-bfa1cf7d4744"
