namespace smartprocure;
using { smartprocure.Vendors } from './schema';
using { smartprocure.PurchaseOrders } from './procurement';
using { cuid } from '@sap/cds/common';

entity Invoices : cuid {
  invoiceNumber    : String;
  invoiceDate      : Date;
  status           : String;
  totalAmount      : Decimal(15,2);
  currency         : String(3);
  vendor           : Association to Vendors;        // Creates vendorId FK
  matchedPO        : Association to PurchaseOrders; // Creates matchedPO_ID FK
  s4DocumentNumber : String;
}