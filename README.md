# HL7 Sweden Laboratory Report FHIR implementation guide

FHIR implementation guide for laboratory reports (laboratoriesvar) in Sweden, published by HL7 Sweden.

- Derived from [HL7 Europe Laboratory Report](https://hl7.eu/fhir/laboratory/) 2.1.0 and the [Swedish base profiles](https://hl7.se/fhir/ig/base/) (`hl7se.fhir.base`) 1.1.0.
- The clinical requirements and clinical scenarios come from the information model of the service contract GetLaboratoryOrderOutcome (GLOO) 4, included as logical models (converted with [oskthu2/xmi-to-fsh](https://github.com/oskthu2/xmi-to-fsh)).
- Organised as the guide for [medical alert information (UMI)](https://github.com/HL7Sweden/hl7.fhir.r4.ig.medicalalertinformation).

The profiles, logical models and examples are written in [FHIR Shorthand](https://fshschool.org/) in `input/fsh`, and the pages in `input/pagecontent`.

## Branches

- `master`: the latest published version.
- `develop`: ongoing work, and the CI build. Feature branches are made from `develop` and merged back with a pull request.

## Building locally

The repository contains no build scripts: the IG Publisher reports scripts in an IG's repository as errors.

Requirements: Java 17 or later, Node.js, Ruby with [Jekyll](https://jekyllrb.com/) and an internet connection (FHIR packages and the terminology server).

```bash
npm install -g fsh-sushi
mkdir -p input-cache && curl -L -o input-cache/publisher.jar https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar
java -jar input-cache/publisher.jar -ig .
```

The result is in `output/index.html`, and the QA report in `output/qa.html`.

If you prefer the helper scripts (`_genonce`, `_updatePublisher` and so on), get them from [HL7/ig-publisher-scripts](https://github.com/HL7/ig-publisher-scripts) and keep them out of this repository.
