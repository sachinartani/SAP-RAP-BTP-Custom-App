@EndUserText.label: 'Custom Entity for ABAP Object Directory'
@ObjectModel.query.implementedBy: 'ABAP:ZSAC_CL_CE_ABAP_OBJ'
@UI: {
  headerInfo: {
    typeName: 'ABAP Object',
    typeNamePlural: 'ABAP Objects',
    title: { type: #STANDARD, value: 'ABAPObject' }
  }
}
define root custom entity ZSAC_CE_R_ABAP_OBJ
{
      @UI.facet: [ { id: 'id1', type: #IDENTIFICATION_REFERENCE, label: 'Object Details', position: 10 } ]

      @EndUserText.label: 'Object Category'
      @UI: { lineItem: [ { position: 10 } ], identification: [ { position: 10 } ], selectionField: [ { position: 10 } ] }
  key ABAPObjectCategory        : abap.char(4);

      @EndUserText.label: 'Object Type'
      @UI: { lineItem: [ { position: 20 } ], identification: [ { position: 20 } ], selectionField: [ { position: 20 } ] }
  key ABAPObjectType            : abap.char(4);

      @EndUserText.label: 'Object Name'
      @UI: { lineItem: [ { position: 30 } ], identification: [ { position: 30 } ], selectionField: [ { position: 30 } ] }
  key ABAPObject                : abap.char(40);

      @EndUserText.label: 'Responsible User'
      @UI: { lineItem: [ { position: 40 } ], identification: [ { position: 40 } ] }
      ABAPObjectResponsibleUser : abap.char(12);

      @EndUserText.label: 'Is Deleted'
      @UI: { lineItem: [ { position: 50 } ], identification: [ { position: 50 } ] }
      ABAPObjectIsDeleted       : abap.char(1);

      @EndUserText.label: 'Package'
      @UI: { lineItem: [ { position: 60 } ], identification: [ { position: 60 } ], selectionField: [ { position: 40 } ] }
      ABAPPackage               : abap.char(30);

      @EndUserText.label: 'Software Component'
      @UI: { lineItem: [ { position: 70 } ], identification: [ { position: 70 } ] }
      ABAPSoftwareComponent     : abap.char(30);
}
