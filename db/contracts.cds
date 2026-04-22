namespace smartprocure;
using { smartprocure.Vendors } from './schema';
using { cuid } from '@sap/cds/common';

entity Contracts : cuid {
  title         : String;
  startDate     : Date;
  endDate       : Date;
  contractValue : Decimal(15,2);
  status        : String;
  autoRenewal   : Boolean;
  vendor        : Association to Vendors; // Creates vendorId FK
  
  clauses       : Composition of many ContractClauses on clauses.contract = $self;
}

entity ContractClauses : cuid {
  contract   : Association to Contracts;
  clauseType : String;
  clauseText : LargeString;
  embedding  : LargeString; // REAL_VECTOR(512)
}