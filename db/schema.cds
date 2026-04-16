namespace riskmanagement;

using { managed } from '@sap/cds/common';

entity Risks : managed {
    key ID         : UUID @Core.Computed;
    title          : String(100);
    owner          : String;
    prio_code      : String(5);
    descr          : String;

    miti_ID        : UUID;
    miti           : Association to Mitigations
                     on miti.ID = miti_ID;

    impact         : Integer;
    criticality    : Integer;
}

entity Mitigations : managed {
    key ID         : UUID @Core.Computed;
    descr          : String;
    owner          : String;
    timeline       : String;

    risks          : Association to many Risks
                     on risks.miti = $self;
}