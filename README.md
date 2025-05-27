# PurposeMed Technical Project

## Setup

### Prerequisites
- Ruby 3.2.2 (check with `ruby -v`)
- Bundler (install with `gem install bundler`)
- Docker (optional, for containerized setup)
- PostgreSQL (if not using Docker)

### Installation
1. Install dependencies:
   ```bash
   bundle install
   ```
2. Setup database:
   ```bash
   rake db:create db:migrate
   ```
3. Start the server:
   ```bash
   bin/dev
   ```

The server will be available at http://localhost:3000

## Core Requirements
- [x] Patient can...
  - [x] View their record
  - [x] Update DoB
  - [x] Update Medications
- [x] Practitioner can...
  - [x] View patients
  - [x] Pull report on patients
  - [x] See insights into the patients in aggregate
    - 'insights into medication that might be contraindicated for another treatment'
- [x] Front end system accessing another system via api and referencing data in a database
- [x] Models your database objects to support API interactions and data retrieval as you
see fit.

## Summary

You'll want to see a system that supports different roles, of patients and internal users (Practitioners and administrators, etc). The service should allow Patients to manage their own data, and practitioners and admins should be able to access that data. We want medications to be involved, and associated with the users that are taking them. We want the practitioners to be able to make insisghts on the patients as a group, learning about the medications and contraindications they are taking.


## My approach

This project is fun, in that there are so many directions it can go. This project is hard, in that there are so many directions it can go. Cutting scope is unavoidable, so I'll share in this README some of the decisions I made along the way.

If there's something you wanted to see here that you don't (React, for instance), I encourage you to bring it up. There's a good chance I considered it, and decided against including it. I expect the most interesting discussions will come from what I didn't do, rather than what I did. 😄

#### No React

It would have been nice to include it, as a way to share with the team some of my approaches and opinions around the framework. It would have added a lot boilerplate to the project, however, and I didn't see any core requirements that lended to choosing React over modern Rails. I decided to skip the React, and focus a Rails environment. 

#### Pundit

Access Control is vital to almost every web app. Especially ones that manage a good deal of sensitive medical data. I wanted to feature RBAC in some way, and Pundit was a good choice for a quick-and-dirty demo, primarily because I'm familiar with it already. I think I'd shop around on RBAC and authorization systems if I were to do this in the long run. cancancan, for instance, looks great.

#### Authentication

Rails 8 has a built-in authentication generator, that quickly sets up the system to have a method of generating secure sessions. It makes sense to include with the policies, so I added it in.

## Topics of Discussion

Topics From the spec sheet:

> *Be prepared to discuss at least two of the following:*
> - Testability or test systems
> - Separation of concerns and design patterns
> - Code clarity for maintenance
> - Performance considerations
> - **Security or privacy considerations**
> - Deployability and manageability
> - Data modelling
> - Tech design approach to change

### Testability

<s>I'll aim for a vertical slice of tests, target one model and one controller.</s>

Due to time constraints, I won't be implementing any tests. We can discuss the approach, of course. The answers I'd give are pretty predictable, though! Naturally, I'd continue to follow the standard Ruby patterns.

### Separation of Concerns and Design Patterns

I used `rails generate` as much as possible to springboard the work, and the design patterns followed. After all, [Boring is not bad!](https://mcfunley.com/choose-boring-technology).

### Code Clarity for maintenance.

Following Rails convention, this will look and feel a lot like every other competent 2-4 hour rails project, which means easy consumption and modification for other Rails developers.

### Performance Considerations

I've certainly got some crimes in the code here! Given more time, I'd have taken a pass and make some optimizations.

#### Performance discussion points
- Enable strict load to prevent n+1 queries
- Caching for insights page (using Rails low-level caching or fragment caching)
- Modeling Adverse Interactions (I found myself mulling this one over a fair bit)

### Security or Privacy considerations

I think this one has the most compelling story of the lot. Even with the limited features expected in this demo, HIPAA and PIPEDA expecations aren't diminished.

In an app carrying PHI, one needs secure data and well defined access control. I've only grazed the tip of the iceberg in this project, but I chose to include Pundit specifically because I think it's a 'foundational' piece of developing an app like this. I'm not going to pretend I'm an expert in HIPAA, but in tech, security is everyone's job!

### Deployability and Manageability

Re Manageablity: Again, Rails Way, baby! Rails 8 has been a little... *lumpy* in my previous experiments in it, but I think the bugs and lack of documentation of new features will eventually be ironed out. The good that comes from it aligns with that makes Ruby on Rails so amazing: Convention over Configuration!

In terms of deployability, I think that's a very big domain with a very small role in this application. Were I to host this little demo, I'd benefit from using SQLite and having no SPA. I'd probably quickly throw it up on render.com or digitalocean, and set up some billing alerts while the project developed.

What application changes would I make were this more than a demo, or proof of concept? A Postgres DB would be warranted, I think. I'd also spend a good deal of time weighing Hotwire and React as our frontend solutions. Being well established in Rails, and having already done work in Hotwire, I love it. That said, it's still got rough edges, and React has a huuuge online ecosystem More developers are familiar with React, too.

If I were to deploy a real project? I'd be intrigued by Kamal, but it seems like the reviews are mixed. I'm not sure if I wanted to hitch my horse to that wagon while it's still so fresh.

### Data modelling

My choice of structure between Users, Practitioners, and Patients involved a lot of tradeoff. I also changed course on the AdverseInteraction model, migrating to a 'bulkier, but easier to grok' approach. Both of these would be fun to discuss!

#### Medications and Adverse interactions

If this were a professional project, I'd be paying whatever it costs to use a third-party service to handle the data around medication. Collecting and structuring the data is a product all in itself! In the context of targeted virtual care, however, I can see the medications that are actively prescribed having their own presence in the db, but they would be more of a 'product' model for what it is we're offering.

### Tech design approach to change

I won't get into specifics, but Sandi Metz and Martin Fowler are big influences in my approaches to design, refactoring, and changing code. Sandi Metz is a ruby developer, specifically, and Practical Object Oriented Design is a fantastic way of looking at agile code structure.

### Even more topics

- Subdomains
- Hotwire
- 'Single Role' limitations
- Implementing React