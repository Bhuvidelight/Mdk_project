using { pawsitive as db } from '../db/schema';

service PawsitiveService {

    entity Customers    as projection on db.Customers;
    entity Pets         as projection on db.Pets;
    entity Appointments as projection on db.Appointments;

}