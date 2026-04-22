namespace smartprocure;
using { cuid, managed } from '@sap/cds/common';

entity Vendors : cuid, managed {
  externalId    : String(20); // S/4 LFA1-LIFNR
  name          : String(100);
  country       : String(2);
  paymentTerms  : String(10);
  riskScore     : Decimal(4,2);
  status        : String(20);
}

entity Materials : cuid {
  materialNumber : String(18); // S/4 MARA-MATNR
  description    : String(255);
  category       : String(50);
  baseUnit       : String(10);
  price          : Decimal(15,2);
  leadTimeDays   : Integer;
}

// Vendor Embeddings are tightly coupled to Vendors
entity VendorEmbeddings : cuid {
  vendor    : Association to Vendors;
  chunkText : LargeString;
  embedding : LargeString; // REAL_VECTOR(512)
  chunkType : String(50);
}