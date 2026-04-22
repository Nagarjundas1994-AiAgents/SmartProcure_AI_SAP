using smartprocure from '../db/schema';

service CatalogService {
    entity Vendors as projection on smartprocure.Vendors;
}