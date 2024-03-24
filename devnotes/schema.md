# A schema proposal for ACMEMVP
This document describes a proposed schema organization for ACMEMVP, as per the app's requirements. Some key features of this schema are the possibility to manage team members, without requiring their registration to the system. Registered users may later be linked to those team member accounts, but this is facultative. The schema also takes into account a role-based access control built around what is currently offered by Firebase's [authentication](https://firebase.google.com/docs/auth?authuser=0) and its Realtime Database's [security rules](https://firebase.google.com/docs/database/security?authuser=0).  

The schema described here focuses on the core ideas around organizing and accessing data in the main entities. Simpler or more obvious entities have been abreviated or omitted.

As development progresses, more auxiliary data entities might be added, removed, or reorganized around the core, to facilitate, secure, or optimize access. This is expected when developing with a non-relational and schemaless document-oriented storage system (see links: [on structuring](https://firebase.google.com/docs/database/rest/structure-data?authuser=0), [on denormalizing](https://firebase.blog/posts/2013/04/denormalizing-your-data-is-normal)). As the schema evolves, however, the core concepts presented here should remain consistent.

## The Main Entities
The system has five main data entities: `Admin`, `User`, `Team`, `Athlete`, and `Coach`. These are the core entities, around which other more auxiliary entities are organized to facilitate data storage and retrieval, as it pertains specifically to the ACMEMVP app.

###### `Admin`
- The `Admin` is the superuser.
- It can create/delete other entities.
- It also issues and manages keys to associate `Users` to other entities (see section on roles).

###### `User`
- Besides `Admins`, the other common interacting agents of the system are `Users` fulfilling a specific role at any given time.
- The `User` is a generic profile in the system. It must be given a role against another entity to have any real meaning.
- Creating a `User` happens through the registration screen, which is the only public interface that can modify the backend (i.e. by creating a new `User`), incidentally making that operation the only public one in the system. Any other interactions with write capability to the backend requires a registered user.  
- Beyond the possibility to edit its own profile, a `User`'s interactions with other entities (essentially `Team`, `Athlete` and `Coach`) require an association with those entiti2es.
- A `User` is linked to another entity through an association key provided by an `Admin`.
- The association key also determines in which capacity the `User` will act on the linked entity (see section on **User roles**).

###### `Team`
- The `Team` is the encompassing entity of an organization. 
- It is created by an `Admin`.
- At inception it owns a number of `Athletes` and `Coaches` entities, but more can be added over the course of its lifetime.
- `Team`, `Athletes` and `Coaches` are managed in certain capacities by `Users` who have been associated with them.

###### `Athlete`
- The `Athlete` is the `Team`'s participatory member.
- At creation the entity is already associated with a `Team` and cannot exist independently from it.
- Although it is not necessarily linked to a registered `User` from the start, the entity can be associated with one (or more) in different capacities (roles), at a later time.
- Access to the entity is granted to a `User` through an association key.
- Possible functions available to the associated `User` depend on the role (*parent*, *child*, *coach*) assumed by the `User`.

###### `Coach`
- The `Coach` is a `Team`'s managing member.
- Like the `Athlete`, it is created and associated with a `Team` at inception and cannot exists independently from it.
- Access to the entity is granted to a `User` through an association key.
- A `Team` can have many `Coaches`.

## User roles
- Associating a `User` to another entity in the system allows that `User` to manipulate the entity in a certain capacity.
- The role is the scope through which a `User` can interact with its associated entity.
- A `User` can play three roles: "parent", "athlete", and "coach". Although the names of entities and roles somewhat mirror each other, their meaning should not be confused. An entity represents a data set, the role is a limited set of permissions given to a `User` on that data set.
- A role is directly applied to the relationship between a `User` and the entity it is being associated with.
- The association between a `User` and another entity happens via a key provided to the `User` and which specifies its role in regard to the linked entity.
- On screen, a logged in `User` should be presented a set of choice interfaces corresponding to the various roles it was granted.
- Depending on the role currently assumed by a `User`, its screen interaction with an entity will be different.

###### The `coach`
- The *`coach`* role is given to a `User` who has been linked to at least one of a `Team`'s `Coach` entities. 
- This role allows the `User` access to the "Coaching" screen, from which they can select a `Team` to manage.

###### The `athlete`
- The *`athlete`* role is given to a `User` who has been linked to at least one of a `Team`'s `Athlete` entities, as a participant.
- The `User` manages the `Athlete` entity as its owner.
- The `User`'s "Teams" screen may display multiple links to various `Athlete` profiles (one per `Athlete/Team` combination) the `User` has access to as an athlete.

###### The `parent`
- The *`parent`* role is given to a `User` who has been linked to at least one of a `Team`'s `Athlete` entities, as a parent of the team member represented by the entity.
- The `User` manages the `Athlete` as a parent (which may not be very different from the *`athlete`* role described above.)
- The `User`'s "Athletes" screen may display multiple links to various `Athlete` profiles (one per `Athlete/Team` combination) the `User` has access to as a parent.

## Remarks
The above organization of entities and roles inevitably has some implications:

- Because the role is applied directly on the relationship between `User` and entity, an entity must have different keys for different roles. Thus, a `User` does not decide how they will be associated with another entity. The key makes that decision.
- A `User` could be associated to the same entity multiple times through different roles. E.g. a `User` could be a `parent` for an `Athlete`, while simultaneously also being a `coach` for the same `Athlete`. The same `User` could even also link as on the same `Athlete` as the `athlete`. This can be handy for situations where the parent would prefer for the child to manage their `Athlete` profile through the same logon credentials.
- Users will only see screen choices corresponding to roles they were granted in the system. It would make no sense for a parent to see the "Coaching" screen if they were never given that role.
- The interacting user must be logged in to see the screen choices. Without logging in, it's difficult to know which roles have been assigned to a user.
- Each `Team` having its own `Athletes` implies that each `Team` has its own copy of an underlying person's information. If/when that person becomes a registered `User` in the system and connects to their team's `Athlete` profile, some data may become duplicated. Eventual efforts towards more user friendly interactions imply the development of some way to merge/sync existing data. For the MVP, some simple copy/paste/editing may suffice, but as the project advances smarter (and more elaborate) solutions may have to be explored.
