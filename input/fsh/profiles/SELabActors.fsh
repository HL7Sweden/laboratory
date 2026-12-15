// ─────────────────────────────────────────────────────────────────────────────────────────────
// Patient, practitioner and organization.
//
// As in the Swiss laboratory report guide (CH LAB-Report), these profiles are derived from the
// national base profiles (here hl7se.fhir.base) and impose the corresponding HL7 Europe profiles
// with the extension imposeProfile, so that an instance has to conform to both.
// Whether the report profiles should restrict their references to these profiles is tracked in
// GitHub issue #23.
// ─────────────────────────────────────────────────────────────────────────────────────────────

Profile: SELabPatient
Parent: SEBasePatient
Id: SELabPatient
Title: "SE Lab Patient"
Description: "The patient that the laboratory report is about. Derived from SE Base Patient; the HL7 Europe profile Patient (EU core) is imposed."
* ^status = #draft
* ^extension[$imposeProfile].valueCanonical = Canonical(PatientEuCore)

Profile: SELabPractitioner
Parent: SEBasePractitioner
Id: SELabPractitioner
Title: "SE Lab Practitioner"
Description: "A healthcare professional (Hälso- och sjukvårdspersonal in the GLOO 4 information model). Derived from SE Base Practitioner; the HL7 Europe profile Practitioner (EU core) is imposed."
* ^status = #draft
* ^extension[$imposeProfile].valueCanonical = Canonical(PractitionerEuCore)

Profile: SELabPractitionerRole
Parent: SEBasePractitionerRole
Id: SELabPractitionerRole
Title: "SE Lab PractitionerRole"
Description: "The role of a healthcare professional at an organizational unit. Derived from SE Base PractitionerRole; the HL7 Europe profile PractitionerRole (EU core) is imposed."
* ^status = #draft
* ^extension[$imposeProfile].valueCanonical = Canonical(PractitionerRoleEuCore)

Profile: SELabOrganization
Parent: SEBaseOrganization
Id: SELabOrganization
Title: "SE Lab Organization"
Description: "An organizational unit (Organisatorisk enhet in the GLOO 4 information model), for example the laboratory that performed an analysis or the unit that receives the report. Derived from SE Base Organization; the HL7 Europe profile Organization (EU core) is imposed."
* ^status = #draft
* ^extension[$imposeProfile].valueCanonical = Canonical(OrganizationEuCore)

Mapping: GLOO4-SELabPatient
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabPatient
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
* -> "Patient, Person"
* identifier -> "Patient.id, Person.id (personnummer, samordningsnummer, nationellt reservnummer)"
* name -> "Person.namn"
* gender -> "Person.kön"
* birthDate -> "Person.födelsetidpunkt"

Mapping: GLOO4-SELabPractitioner
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabPractitioner
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
* -> "Hälso- och sjukvårdspersonal"
* identifier -> "Hälso- och sjukvårdspersonal.id (HSA-id)"
* name -> "Hälso- och sjukvårdspersonal.namn"

Mapping: GLOO4-SELabPractitionerRole
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabPractitionerRole
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
* -> "Hälso- och sjukvårdspersonal (in the role at an organizational unit)"
* practitioner -> "Hälso- och sjukvårdspersonal"
* organization -> "Hälso- och sjukvårdspersonal.har uppdrag för (Organisatorisk enhet)"
* code -> "Hälso- och sjukvårdspersonal.befattning"

Mapping: GLOO4-SELabOrganization
Id: gloo4
Title: "GLOO 4 information model"
Source: SELabOrganization
Target: "http://hl7.se/fhir/r4/ig/laboratory/StructureDefinition/gloo4-Laboratoriesvar-Dokument"
* -> "Organisatorisk enhet"
* identifier -> "Organisatorisk enhet.id (HSA-id)"
* type -> "Organisatorisk enhet.typ av verksamhet (HSA verksamhetskod)"
* name -> "Organisatorisk enhet.namn"
