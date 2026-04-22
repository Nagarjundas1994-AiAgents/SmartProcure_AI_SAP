namespace smartprocure;
using { smartprocure.Vendors, smartprocure.Materials } from './schema';
using { cuid } from '@sap/cds/common';

entity SpendAnalysis : cuid {
  vendor       : Association to Vendors; // Creates vendorId FK
  year         : Integer;
  period       : Integer;
  category     : String;
  costCenter   : String;
  totalSpend   : Decimal(15,2);
  budgetAmount : Decimal(15,2);
}

entity StockLevels : cuid {
  material     : Association to Materials; // Creates materialId FK
  unrestricted : Decimal(13,3);
  unit         : String;
  plant        : String;
  syncedAt     : Timestamp;
}