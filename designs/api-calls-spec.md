# API Calls Spec

<!--toc:start-->
- [API Calls Spec](#api-calls-spec)
  - [Check If Dataset in a Project Exist or Not](#check-if-dataset-in-a-project-exist-or-not)
    - [Endpoint Name](#endpoint-name)
    - [Function](#function)
    - [Return JSON](#return-json)
    - [JSON Body Shape](#json-body-shape)
  - [Download Datasets from URL](#download-datasets-from-url)
    - [Endpoint Name](#endpoint-name)
    - [Function](#function)
    - [Return JSON](#return-json)
    - [JSON Body shape](#json-body-shape)
<!--toc:end-->

---

## Check If Dataset in a Project Exist or Not

### Endpoint Name

`TBA`

### Function

Simple Ping server to check if `project-uuid` has dataset already or not

### Return JSON

```json
{
    "dataset-exist": true,
}
```

### JSON Body Shape

```json
{
    "project-uuid": 1,
}
```

---

## Download Datasets from URL

### Endpoint Name

`TBA`

### Function

Download datasets from given URL for specific `project-uuid`, using WGET to be processed by the Backend

overwrite if its yes

### Return JSON

TBA

### JSON Body shape

```json
{
    "project-uuid": 1,
    "url": "https://example.com",
    "overwrite": true,
}
```

---
