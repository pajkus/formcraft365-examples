# FormCraft 365 complete examples

Five complete `FormConfig` objects, validated against the real Zod schema with `validate-config.mjs --strict` (run from repo root: `node .agents/skills/formcraft365-form-designer/scripts/validate-config.mjs .agents/skills/formcraft365-form-designer/references/examples.md --strict`).
Replace `internalName` values with the real columns of the user's list and keep the structure. Texts are English here; write them in the user's language.

## 1. Simple request form (one tab, no rules)

List columns: `Title` (text), `RequestType` (choice), `Priority` (choice), `DueDate` (date), `Description` (multiline), `Attachments`.

```json
{
  "displayLayout": "panel",
  "formDensity": "normal",
  "tabs": [
    {
      "id": "tab_main",
      "title": "Request",
      "icon": "info",
      "sections": [
        {
          "id": "sec_basic",
          "title": "Basic information",
          "columns": 2,
          "fields": [
            { "internalName": "Title", "fieldType": "text", "colSpan": 12, "defaultRequired": true },
            { "internalName": "RequestType", "fieldType": "choice", "options": ["Hardware", "Software", "Access"], "colSpan": 6 },
            { "internalName": "Priority", "fieldType": "choice", "options": ["Low", "Normal", "High"], "defaultValue": "Normal", "colSpan": 6 },
            { "internalName": "DueDate", "fieldType": "date", "colSpan": 6 }
          ]
        },
        {
          "id": "sec_detail",
          "title": "Details",
          "columns": 1,
          "fields": [
            { "internalName": "Description", "fieldType": "multiline", "colSpan": 12 },
            { "internalName": "Attachments", "fieldType": "attachments", "colSpan": 12 }
          ]
        }
      ]
    }
  ]
}
```

## 2. Approval form (2 tabs, rules, stepper, banner, Approve/Reject buttons)

List columns: `Title`, `Amount` (number), `Requester` (person), `Description` (multiline), `Status` (choice: Draft, Submitted, Approved, Rejected), `Approver` (person), `DecisionComment` (multiline), `DecisionDate` (date).
Shows: `$formMode` condition, `tab:` / `section:` targets, AND/OR rules, a banner that a rule reveals, `blockSave` on save, a stepper bound to `Status`, buttons that set values and submit. In buttons use `setValue` only for literals; `@Me` / `TODAY()` need `setExpression`.

```json
{
  "displayLayout": "full",
  "theme": { "sectionStyle": "card" },
  "afterSaveConfig": { "action": "close", "message": "Saved." },
  "tabs": [
    {
      "id": "tab_request",
      "title": "Request",
      "icon": "document",
      "sections": [
        {
          "id": "sec_flow",
          "columns": 1,
          "fields": [
            {
              "internalName": "ApprovalFlow",
              "fieldType": "stepper",
              "colSpan": 12,
              "stepperConfig": {
                "sourceField": "Status",
                "shape": "chevron",
                "steps": [
                  { "id": "step_draft", "label": "Draft", "value": "Draft" },
                  { "id": "step_submitted", "label": "Submitted", "value": "Submitted", "color": "warning" },
                  { "id": "step_approved", "label": "Approved", "value": "Approved", "color": "success" }
                ]
              }
            }
          ]
        },
        {
          "id": "sec_basic",
          "title": "Request",
          "columns": 2,
          "fields": [
            { "internalName": "Title", "fieldType": "text", "colSpan": 12, "defaultRequired": true },
            { "internalName": "Amount", "fieldType": "number", "colSpan": 6, "defaultRequired": true },
            { "internalName": "Requester", "fieldType": "user", "colSpan": 6, "defaultValue": "@Me", "defaultReadOnly": true },
            {
              "internalName": "LargeAmountNotice",
              "fieldType": "banner",
              "colSpan": 12,
              "defaultVisible": false,
              "bannerConfig": { "intent": "warning", "title": "High amount", "content": "Requests over 10 000 need a justification." }
            },
            { "internalName": "Description", "fieldType": "multiline", "colSpan": 12 },
            { "internalName": "Status", "fieldType": "choice", "options": ["Draft", "Submitted", "Approved", "Rejected"], "defaultValue": "Draft", "colSpan": 6 }
          ]
        }
      ]
    },
    {
      "id": "tab_decision",
      "title": "Decision",
      "icon": "task",
      "sections": [
        {
          "id": "sec_decision",
          "title": "Approver decision",
          "columns": 2,
          "fields": [
            { "internalName": "Approver", "fieldType": "user", "colSpan": 6, "defaultReadOnly": true },
            { "internalName": "DecisionDate", "fieldType": "date", "colSpan": 6, "defaultReadOnly": true },
            { "internalName": "DecisionComment", "fieldType": "multiline", "colSpan": 12 },
            { "internalName": "DecisionActions", "fieldType": "customButton", "colSpan": 12, "customButtonConfig": { "buttonId": "btn_approve", "alignment": "left" } }
          ]
        }
      ]
    }
  ],
  "rules": [
    {
      "id": "rule_hide_decision_new",
      "name": "Hide decision tab on a new item",
      "matchType": "all",
      "conditions": [{ "fieldInternalName": "$formMode", "operator": "equals", "value": "new" }],
      "actions": [{ "targetFieldInternalName": "tab:tab_decision", "action": "setVisible", "value": false }]
    },
    {
      "id": "rule_large_amount",
      "name": "Notice and justification for large amounts",
      "matchType": "all",
      "conditions": [{ "fieldInternalName": "Amount", "operator": "greaterThan", "value": 10000 }],
      "actions": [
        { "targetFieldInternalName": "LargeAmountNotice", "action": "setVisible", "value": true },
        { "targetFieldInternalName": "Description", "action": "setRequired", "value": true }
      ]
    },
    {
      "id": "rule_reject_needs_comment",
      "name": "Rejection needs a comment",
      "matchType": "all",
      "conditions": [{ "fieldInternalName": "Status", "operator": "equals", "value": "Rejected" }],
      "actions": [{ "targetFieldInternalName": "DecisionComment", "action": "setRequired", "value": true }]
    },
    {
      "id": "rule_lock_after_decision",
      "name": "Lock request after decision",
      "matchType": "any",
      "conditions": [
        { "fieldInternalName": "Status", "operator": "equals", "value": "Approved" },
        { "fieldInternalName": "Status", "operator": "equals", "value": "Rejected" }
      ],
      "actions": [{ "targetFieldInternalName": "section:sec_basic", "action": "setReadOnly", "value": true }]
    },
    {
      "id": "rule_amount_positive",
      "name": "Amount must not be negative",
      "trigger": "onSave",
      "matchType": "all",
      "conditions": [{ "fieldInternalName": "Amount", "operator": "lessThan", "value": 0 }],
      "actions": [{ "action": "blockSave", "value": "Amount cannot be negative." }]
    }
  ],
  "customButtons": [
    {
      "id": "btn_approve",
      "label": "Approve",
      "appearance": "primary",
      "icon": "checkmark",
      "placements": ["commandBar", "form"],
      "showInModes": ["edit"],
      "conditions": [{ "fieldInternalName": "Status", "operator": "equals", "value": "Submitted" }],
      "actions": [
        { "type": "setValue", "fieldInternalName": "Status", "value": "Approved" },
        { "type": "setExpression", "fieldInternalName": "Approver", "expression": "@Me" },
        { "type": "setExpression", "fieldInternalName": "DecisionDate", "expression": "TODAY()" }
      ],
      "submitForm": true,
      "confirmTitle": "Approve request",
      "confirmMessage": "Do you really want to approve this request?"
    },
    {
      "id": "btn_reject",
      "label": "Reject",
      "appearance": "outline",
      "icon": "warning",
      "placements": ["commandBar"],
      "showInModes": ["edit"],
      "conditions": [{ "fieldInternalName": "Status", "operator": "equals", "value": "Submitted" }],
      "actions": [
        { "type": "setValue", "fieldInternalName": "Status", "value": "Rejected" },
        { "type": "setExpression", "fieldInternalName": "Approver", "expression": "@Me" },
        { "type": "setExpression", "fieldInternalName": "DecisionDate", "expression": "TODAY()" }
      ],
      "submitForm": true
    }
  ]
}
```

Notes: the stepper is a virtual widget (made-up `internalName`, `fieldType: "stepper"`); `Status` stays a normal choice field. The banner starts hidden (`defaultVisible: false`) and a rule shows it.

## 3. Step wizard (employee onboarding, 3 steps; wizard and brand theme are Pro)

List columns: `Title` (employee name), `StartDate` (date), `Department` (choice), `Manager` (person), `Laptop` (yes/no), `AccessNotes` (multiline), `Notes` (multiline).
The wizard turns every visible tab into a step. Keep 3-6 tabs and put required fields in early steps.

```json
{
  "displayLayout": "full",
  "formDensity": "spacious",
  "theme": { "brandColor": "#0f4c81", "cornerRadius": "rounded", "sectionStyle": "filled", "headerAccent": true },
  "wizard": {
    "enabled": true,
    "linear": true,
    "validateBeforeNext": true,
    "indicator": { "style": "circles", "showProgressText": true, "showCheckmarks": true },
    "labels": { "finish": "Submit onboarding" }
  },
  "tabs": [
    {
      "id": "tab_person",
      "title": "Employee",
      "icon": "people",
      "sections": [
        {
          "id": "sec_person",
          "title": "Who is joining",
          "columns": 2,
          "fields": [
            { "internalName": "Title", "fieldType": "text", "colSpan": 12, "defaultRequired": true },
            { "internalName": "StartDate", "fieldType": "date", "colSpan": 6, "defaultRequired": true },
            { "internalName": "Department", "fieldType": "choice", "options": ["Sales", "Finance", "IT", "HR"], "colSpan": 6 },
            { "internalName": "Manager", "fieldType": "user", "colSpan": 6 }
          ]
        }
      ]
    },
    {
      "id": "tab_equipment",
      "title": "Equipment",
      "icon": "settings",
      "wizardButtonLabelOverride": "Next: review",
      "sections": [
        {
          "id": "sec_equipment",
          "title": "Equipment and access",
          "columns": 1,
          "fields": [
            { "internalName": "Laptop", "fieldType": "boolean", "colSpan": 12 },
            { "internalName": "AccessNotes", "fieldType": "multiline", "colSpan": 12 }
          ]
        }
      ]
    },
    {
      "id": "tab_review",
      "title": "Review",
      "icon": "checkmark",
      "sections": [
        {
          "id": "sec_review",
          "title": "Before you submit",
          "columns": 1,
          "fields": [
            {
              "internalName": "ReviewHint",
              "fieldType": "textBlock",
              "colSpan": 12,
              "textBlockConfig": { "variant": "paragraph", "content": "Check the previous steps. Submit creates the onboarding record." }
            },
            { "internalName": "Notes", "fieldType": "multiline", "colSpan": 12 }
          ]
        }
      ]
    }
  ]
}
```

## 4. Order / budget form (repeatingTable, setExpression, KPI, relatedItems, listActions)

List columns: `Title` (text), `Status` (choice: Draft, Open, Closed), `BudgetLimit` (number), `LineItems` (multiline, stores repeating table JSON), `NetTotal` (number), `GrossTotal` (number). Related list: `OrderTasks` (GUID `00000000-0000-0000-0000-000000000004`, foreign key `OrderId`).
Shows: `repeatingTable` syncing its sum into `NetTotal`, `setExpression` computing `GrossTotal` with `ROUND`, `kpi` progress widget comparing `GrossTotal` against `BudgetLimit`, `relatedItems` with `filter` and `columnFormatting` (`badge`, `dateAlert`), and a SharePoint list Command Bar `listActions` button.

```json
{
  "displayLayout": "full",
  "formDensity": "normal",
  "tabs": [
    {
      "id": "tab_order",
      "title": "Order",
      "icon": "budget",
      "sections": [
        {
          "id": "sec_header",
          "title": "Summary",
          "columns": 2,
          "fields": [
            { "internalName": "Title", "fieldType": "text", "colSpan": 8, "defaultRequired": true },
            { "internalName": "Status", "fieldType": "choice", "options": ["Draft", "Open", "Closed"], "defaultValue": "Draft", "colSpan": 4 },
            { "internalName": "BudgetLimit", "fieldType": "number", "colSpan": 4 },
            { "internalName": "NetTotal", "fieldType": "number", "colSpan": 4, "defaultReadOnly": true },
            { "internalName": "GrossTotal", "fieldType": "number", "colSpan": 4, "defaultReadOnly": true },
            {
              "internalName": "BudgetUsageKpi",
              "fieldType": "kpi",
              "colSpan": 12,
              "kpiConfig": {
                "mode": "progress",
                "sourceField": "GrossTotal",
                "targetSource": "field",
                "targetField": "BudgetLimit",
                "targetValue": 100,
                "title": "Budget usage (incl. 21% VAT)",
                "color": "brand",
                "thresholdBy": "percent",
                "thresholds": [
                  { "operator": "gte", "value": 100, "color": "danger" },
                  { "operator": "gte", "value": 80, "color": "warning" }
                ]
              }
            }
          ]
        },
        {
          "id": "sec_lines",
          "title": "Line items",
          "columns": 1,
          "fields": [
            {
              "internalName": "LineItems",
              "fieldType": "repeatingTable",
              "colSpan": 12,
              "repeatingTableConfig": {
                "columns": [
                  { "id": "col_item", "key": "item", "label": "Item", "type": "text", "required": true },
                  { "id": "col_qty", "key": "qty", "label": "Qty", "type": "number", "required": true },
                  { "id": "col_amount", "key": "amount", "label": "Amount", "type": "number", "required": true, "summary": "sum" }
                ],
                "minRows": 1,
                "maxRows": 50,
                "syncSumToField": { "sourceColumnKey": "amount", "targetFieldInternalName": "NetTotal" }
              }
            }
          ]
        }
      ]
    },
    {
      "id": "tab_tasks",
      "title": "Tasks",
      "icon": "task",
      "sections": [
        {
          "id": "sec_tasks",
          "title": "Open follow-up tasks",
          "columns": 1,
          "fields": [
            {
              "internalName": "RelatedTasks",
              "fieldType": "relatedItems",
              "colSpan": 12,
              "relatedItemsConfig": {
                "targetListId": "00000000-0000-0000-0000-000000000004",
                "targetListTitle": "OrderTasks",
                "foreignKeyField": "OrderId",
                "viewFields": ["Title", "Status", "DueDate"],
                "defaultSortField": "DueDate",
                "rowLimit": 25,
                "filter": {
                  "logicalOperator": "and",
                  "conditions": [{ "field": "Status", "operator": "ne", "value": "Done" }]
                },
                "columnFormatting": {
                  "Status": {
                    "type": "badge",
                    "badgeOptions": { "Done": { "color": "success", "icon": "Checkmark" } },
                    "defaultColor": "subtle"
                  },
                  "DueDate": {
                    "type": "dateAlert",
                    "highlightPastDue": true,
                    "statusField": "Status",
                    "neutralIfStatusIn": ["Done"]
                  }
                }
              }
            }
          ]
        }
      ]
    }
  ],
  "rules": [
    {
      "id": "rule_calc_gross",
      "name": "Compute gross total with 21% VAT",
      "matchType": "all",
      "conditions": [{ "fieldInternalName": "NetTotal", "operator": "isNotEmpty" }],
      "actions": [{ "targetFieldInternalName": "GrossTotal", "action": "setExpression", "value": "ROUND([NetTotal] * 1.21, 2)" }]
    }
  ],
  "listActions": [
    {
      "id": "la_close_order",
      "title": "Close order",
      "icon": "Checkmark",
      "location": "both",
      "selectionMode": "single",
      "visibilityCondition": "item.Status === 'Open'",
      "action": {
        "type": "updateItem",
        "updateValues": { "Status": "Closed" }
      },
      "confirmation": {
        "required": true,
        "title": "Close {Title}?",
        "message": "The order status will be set to Closed."
      }
    }
  ]
}
```

## 5. Part detail (Display mode: quick write button, link in text, openForm/openUrl, related items "+ New")

List columns: `Title` (text), `PartCode` (text), `Status` (choice: New, Ordered), `OrderedBy` (user), `OrderDate` (date). Related list `SubParts` (GUID `00000000-0000-0000-0000-000000000005`, foreign key `ParentPart` lookup).
Shows: `writeMode: "quickUpdate"` button (saves only the changed fields at once; `@Me`/`@Today` via `setExpression`, `setValue` would write literal text), markdown link in a `textBlock` (`[Field]` is URL-encoded), `openForm` with `prefill` and `openUrl`, `relatedItems` with `allowAddNew` (dialog with `foreignKeyField` prefilled, needs GUID `targetListId`; hide the foreign-key field on the target form rather than lock it).

```json
{
  "displayLayout": "panel",
  "tabs": [
    {
      "id": "tab_main",
      "title": "Part",
      "icon": "info",
      "sections": [
        {
          "id": "sec_part",
          "title": "Part",
          "columns": 2,
          "fields": [
            { "internalName": "Title", "fieldType": "text", "colSpan": 12 },
            { "internalName": "Status", "fieldType": "choice", "options": ["New", "Ordered"], "colSpan": 6 },
            { "internalName": "OrderedBy", "fieldType": "user", "colSpan": 6 },
            { "internalName": "OrderDate", "fieldType": "date", "colSpan": 6 },
            {
              "internalName": "tb_erp",
              "fieldType": "textBlock",
              "colSpan": 12,
              "textBlockConfig": {
                "variant": "paragraph",
                "content": "Part [Title]: [Detail in ERP](https://erp.example.com/part?code=[PartCode])"
              }
            }
          ]
        },
        {
          "id": "sec_sub",
          "title": "Sub-parts",
          "columns": 1,
          "fields": [
            {
              "internalName": "RelatedSubParts",
              "fieldType": "relatedItems",
              "colSpan": 12,
              "relatedItemsConfig": {
                "targetListId": "00000000-0000-0000-0000-000000000005",
                "targetListTitle": "SubParts",
                "foreignKeyField": "ParentPart",
                "viewFields": ["Title", "Status"],
                "allowAddNew": true
              }
            }
          ]
        }
      ]
    }
  ],
  "customButtons": [
    {
      "id": "btn_ordered",
      "label": "Mark as ordered",
      "showInModes": ["display", "edit"],
      "writeMode": "quickUpdate",
      "confirmMessage": "Mark as ordered?",
      "actions": [
        { "type": "setValue", "fieldInternalName": "Status", "value": "Ordered" },
        { "type": "setExpression", "fieldInternalName": "OrderedBy", "expression": "@Me" },
        { "type": "setExpression", "fieldInternalName": "OrderDate", "expression": "@Today" }
      ]
    },
    {
      "id": "btn_new_sub",
      "label": "New sub-part",
      "showInModes": ["display"],
      "submitForm": false,
      "actions": [
        {
          "type": "openForm",
          "listId": "00000000-0000-0000-0000-000000000005",
          "formMode": "new",
          "target": "dialog",
          "prefill": [{ "fieldInternalName": "ParentPart", "expression": "[ID]" }]
        }
      ]
    },
    {
      "id": "btn_erp",
      "label": "Open in ERP",
      "showInModes": ["display"],
      "submitForm": false,
      "actions": [
        { "type": "openUrl", "url": "https://erp.example.com/part?code=[PartCode]", "target": "newTab" }
      ]
    }
  ]
}
```
