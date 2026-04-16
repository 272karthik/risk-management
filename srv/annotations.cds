using RiskService from './risk-service';
 
annotate RiskService.Risks with @(
 
  UI.HeaderInfo: {
    TypeName: 'Risk',
    TypeNamePlural: 'Risks',
    Title: { Value: title },
    Description: { Value: descr }
  },
 
  UI.LineItem: [
    { Value: title },
    { Value: owner },
    { Value: prio_code },
    { Value: impact },
    {
      Value: criticality,
      Criticality: criticality
    }
  ],
 
  UI.SelectionFields: [
    title,
    owner,
    prio_code
  ],
 
  UI.Facets: [
    {
      $Type: 'UI.ReferenceFacet',
      Label: 'Risk Details',
      Target: '@UI.FieldGroup#RiskInfo'
    },
    {
      $Type: 'UI.ReferenceFacet',
      Label: 'Mitigations',
      Target: 'miti'
    }
  ],
 
  UI.FieldGroup#RiskInfo: {
    Data: [
      { Value: title },
      { Value: owner },
      { Value: prio_code },
      { Value: impact },
      { Value: criticality },
      { Value: descr }
    ]
  }
);
 
annotate RiskService.Mitigations with @(
 
  UI.HeaderInfo: {
    TypeName: 'Mitigation',
    TypeNamePlural: 'Mitigations',
    Title: { Value: descr },
    Description: { Value: owner }
  },
 
  UI.LineItem: [
    { Value: descr },
    { Value: owner },
    { Value: timeline }
  ],
 
  UI.FieldGroup#MitigationInfo: {
    Data: [
      { Value: descr },
      { Value: owner },
      { Value: timeline }
    ]
  }
);
 