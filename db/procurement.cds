namespace smartprocure;
using { smartprocure.Vendors, smartprocure.Materials } from './schema';
using { cuid, managed } from '@sap/cds/common';

entity PurchaseOrders : cuid, managed {
  poNumber    : String(20); // S/4 EKKO-EBELN
  orderDate   : Date;
  status      : String(20);
  currency    : String(3);
  totalAmount : Decimal(15,2);
  vendor      : Association to Vendors; // Creates vendorId FK
  s4PoNumber  : String(20);
  
  // Composition: If a PO is deleted, its items are deleted too
  items       : Composition of many POItems on items.po = $self; 
}

entity POItems : cuid {
  po          : Association to PurchaseOrders;
  itemNumber  : Integer;
  material    : Association to Materials; // Creates materialId FK
  quantity    : Decimal(13,3);
  netPrice    : Decimal(15,2);
  amount      : Decimal(15,2);
}