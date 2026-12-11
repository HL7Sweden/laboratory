// Generated from the GLOO 4 XML in Inera's example 1.3.4 Urinodling utan resistensbestämning.
// Source: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354690082/1.3.4+Urinodling+utan+resistensbest+mning
// The codes and values are those of the XML. See the page Clinical scenarios (clinical-scenarios.md) for how the
// XML was converted, and the GitHub issues with label mappning for the open questions.

Instance: inera-1-3-4
InstanceOf: Bundle
Title: "Inera 1.3.4 Urinodling utan resistensbestämning"
Description: "Example 1.3.4 *Urinodling utan resistensbestämning* from Inera's application guidance for laboratory medicine (Tillämpningsanvisning för laboratoriemedicin, version 5.0), display format B. Converted from the GLOO 4 XML of the example: https://inera.atlassian.net/wiki/spaces/OITOF/pages/3354690082/1.3.4+Urinodling+utan+resistensbest+mning"
Usage: #example
* meta.profile = Canonical(SELabBundle)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:5afb3fd4-9037-5625-ad5f-6869640ae6a4"
* type = #document
* timestamp = "2018-02-02T14:30:00+01:00"
* entry[0].fullUrl = "urn:uuid:c150f0c3-b9ec-5769-aa70-48b9473c2d73"
* entry[0].resource = Inera1-3-4-Composition
* entry[1].fullUrl = "urn:uuid:07c9e091-2666-5eb6-931d-73b29fb840fc"
* entry[1].resource = Inera1-3-4-DiagnosticReport
* entry[2].fullUrl = "urn:uuid:7586d919-59d0-548a-b6fe-a598c81c0b8d"
* entry[2].resource = Inera1-3-4-Patient-1
* entry[3].fullUrl = "urn:uuid:bbbd7328-4109-5ee9-8d57-78f90782220a"
* entry[3].resource = Inera1-3-4-Organization-lab
* entry[4].fullUrl = "urn:uuid:7a5f0813-1278-54a1-bf84-033cb7afe21e"
* entry[4].resource = Inera1-3-4-Organization-recipient
* entry[5].fullUrl = "urn:uuid:726aa20e-82cb-505b-99ad-9b43ae70c976"
* entry[5].resource = Inera1-3-4-Organization-requester
* entry[6].fullUrl = "urn:uuid:8d9b96b8-df21-53b9-98bb-a6e6ce9b0c59"
* entry[6].resource = Inera1-3-4-Practitioner-requester
* entry[7].fullUrl = "urn:uuid:790cdf5f-caf9-5179-bf5a-8688bdf33267"
* entry[7].resource = Inera1-3-4-PractitionerRole-requester
* entry[8].fullUrl = "urn:uuid:64d4d6c4-70d2-584a-a09f-80a92895f138"
* entry[8].resource = Inera1-3-4-ServiceRequest-1
* entry[9].fullUrl = "urn:uuid:39cf1c21-b42a-5ca6-882e-c4d0b3ca7d4b"
* entry[9].resource = Inera1-3-4-Specimen-1
* entry[10].fullUrl = "urn:uuid:0195a053-e8e9-519a-b34e-d8f5ad192538"
* entry[10].resource = Inera1-3-4-Observation-g1a1

Instance: Inera1-3-4-Composition
InstanceOf: SELabComposition
Usage: #inline
* id = "c150f0c3-b9ec-5769-aa70-48b9473c2d73"
* extension[informationRecipient].valueReference.reference = "urn:uuid:7a5f0813-1278-54a1-bf84-033cb7afe21e"
* extension[diagnosticReport].valueReference.reference = "urn:uuid:07c9e091-2666-5eb6-931d-73b29fb840fc"
* identifier.value = "LOAD-MOCKS-GMH-DEMO-10"
* status = #final
* type = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:7586d919-59d0-548a-b6fe-a598c81c0b8d"
* date = "2018-02-02T14:30:00+01:00"
* author[0].reference = "urn:uuid:bbbd7328-4109-5ee9-8d57-78f90782220a"
* title = "Laboratoriesvar – Urinodling utan resistensbestämning"
* section[0].title = "Analyser"
* section[0].code = http://loinc.org#26436-6 "Laboratory studies (set)"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><table><tr><th>Analys</th><th>Resultat</th></tr><tr><td>U(mittstr)—Bakterieodling</td><td>negativ</td></tr></table></div>"
* section[0].entry[0].reference = "urn:uuid:0195a053-e8e9-519a-b34e-d8f5ad192538"

Instance: Inera1-3-4-DiagnosticReport
InstanceOf: SELabDiagnosticReport
Usage: #inline
* id = "07c9e091-2666-5eb6-931d-73b29fb840fc"
* extension[DiagnosticReportCompositionR5].valueReference.reference = "urn:uuid:c150f0c3-b9ec-5769-aa70-48b9473c2d73"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-10"
* basedOn[0].reference = "urn:uuid:64d4d6c4-70d2-584a-a09f-80a92895f138"
* status = #final
* code = http://loinc.org#11502-2 "Laboratory report"
* subject.reference = "urn:uuid:7586d919-59d0-548a-b6fe-a598c81c0b8d"
* issued = "2018-02-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:bbbd7328-4109-5ee9-8d57-78f90782220a"
* specimen[0].reference = "urn:uuid:39cf1c21-b42a-5ca6-882e-c4d0b3ca7d4b"
* result[0].reference = "urn:uuid:0195a053-e8e9-519a-b34e-d8f5ad192538"

Instance: Inera1-3-4-Patient-1
InstanceOf: SELabPatient
Usage: #inline
* id = "7586d919-59d0-548a-b6fe-a598c81c0b8d"
* identifier[personnummer].system = "http://electronichealth.se/identifier/personnummer"
* identifier[personnummer].value = "191212121212"
* name.text = "Tolvan Tolvansson"
* name.family = "Tolvansson"
* name.given = "Tolvan"
* gender = #male
* birthDate = "1912-12-12"

Instance: Inera1-3-4-Organization-lab
InstanceOf: SELabOrganization
Usage: #inline
* id = "bbbd7328-4109-5ee9-8d57-78f90782220a"
* name = "Laboratoriemedicin Södermanland"
* telecom[0].system = #phone
* telecom[0].value = "0150-123 456 789"

Instance: Inera1-3-4-Organization-recipient
InstanceOf: SELabOrganization
Usage: #inline
* id = "7a5f0813-1278-54a1-bf84-033cb7afe21e"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Medicinsk avdelning, Södermanland"

Instance: Inera1-3-4-Organization-requester
InstanceOf: SELabOrganization
Usage: #inline
* id = "726aa20e-82cb-505b-99ad-9b43ae70c976"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "SE2321000198-019221"
* name = "Medicinsk avdelning, Södermanland"

Instance: Inera1-3-4-Practitioner-requester
InstanceOf: SELabPractitioner
Usage: #inline
* id = "8d9b96b8-df21-53b9-98bb-a6e6ce9b0c59"
* identifier[0].system = "urn:oid:1.2.752.129.2.1.4.1"
* identifier[0].value = "TESTNMT00123-OJFG"
* name.text = "Erik Svensson"

Instance: Inera1-3-4-PractitionerRole-requester
InstanceOf: SELabPractitionerRole
Usage: #inline
* id = "790cdf5f-caf9-5179-bf5a-8688bdf33267"
* practitioner.reference = "urn:uuid:8d9b96b8-df21-53b9-98bb-a6e6ce9b0c59"
* organization.reference = "urn:uuid:726aa20e-82cb-505b-99ad-9b43ae70c976"
* code[0].text = "Läkare"

Instance: Inera1-3-4-ServiceRequest-1
InstanceOf: SELabServiceRequest
Usage: #inline
* id = "64d4d6c4-70d2-584a-a09f-80a92895f138"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-10"
* status = #completed
* intent = #order
* subject.reference = "urn:uuid:7586d919-59d0-548a-b6fe-a598c81c0b8d"
* authoredOn = "2018-02-02T14:30:00+01:00"
* requester.reference = "urn:uuid:790cdf5f-caf9-5179-bf5a-8688bdf33267"

Instance: Inera1-3-4-Specimen-1
InstanceOf: SELabSpecimen
Usage: #inline
* id = "39cf1c21-b42a-5ca6-882e-c4d0b3ca7d4b"
* type.coding[0].system = "http://snomed.info/sct"
* type.coding[0].version = "http://snomed.info/sct/45991000052106"
* type.coding[0].code = #258574006
* type.text = "urin, mittstråle"
* subject.reference = "urn:uuid:7586d919-59d0-548a-b6fe-a598c81c0b8d"
* request[0].reference = "urn:uuid:64d4d6c4-70d2-584a-a09f-80a92895f138"
* collection.collectedDateTime = "2018-02-02T14:30:00+01:00"

Instance: Inera1-3-4-Observation-g1a1
InstanceOf: SELabObservation
Usage: #inline
* id = "0195a053-e8e9-519a-b34e-d8f5ad192538"
* identifier[0].value = "LOAD-MOCKS-GMH-DEMO-10"
* status = #final
* category[laboratory] = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code.coding[0].system = "http://npu-terminology.org"
* code.coding[0].code = #NPU06096
* code.text = "U(mittstr)—Bakterieodling"
* subject.reference = "urn:uuid:7586d919-59d0-548a-b6fe-a598c81c0b8d"
* effectiveDateTime = "2018-02-02T14:30:00+01:00"
* performer[0].reference = "urn:uuid:bbbd7328-4109-5ee9-8d57-78f90782220a"
* specimen.reference = "urn:uuid:39cf1c21-b42a-5ca6-882e-c4d0b3ca7d4b"
* basedOn[0].reference = "urn:uuid:64d4d6c4-70d2-584a-a09f-80a92895f138"
* extension[accredited].valueBoolean = false
* valueCodeableConcept.coding[0].system = "http://snomed.info/sct"
* valueCodeableConcept.coding[0].version = "http://snomed.info/sct/45991000052106"
* valueCodeableConcept.coding[0].code = #260385009
* valueCodeableConcept.text = "negativ"
