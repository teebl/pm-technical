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
- [x] Front end system accessing another system via api and referencing data in a database[^1]
- [x] Models your database objects to support API interactions and data retrieval as you
see fit.

## Summary

You'll want to see a system that supports different roles, of patients and internal users (Practitioners and administrators, etc). The service should allow Patients to manage their own data, and practitioners and admins should be able to access that data. We want medications to be involved, and associated with the users that are taking them. We want the practitioners to be able to make insisghts on the patients as a group, learning about the medications and contraindications they are taking.


## My approach

This project is fun, in that there are so many directions it can go. What do I want to demonstrate to the PurposeMed team, here?

This project is hard, in that there are so many directions it can go. I'm going to make some calls right off the bat in order to limit the scope a bit.

Naturally, I'll need to limit the scope a fair bit. If there's something you wanted to see here that you don't (React, for instance), I encourage you to bring it up. There's a good chance I considered it, and decided against including it.

I expect the most interesting discussions will come from what I didn't do, rather than what I did. 😄


## Topics of Discussion

*Be prepared to discuss at least two of the following:*

- Testability or test systems
- Separation of concerns and design patterns
- Code clarity for maintenance
- Performance considerations
- **Security or privacy considerations**
- Deployability and manageability
- Data modelling
- Tech design approach to change

### Testability

# TODO

I'll aim for a vertical slice of tests, target one model and one controller.

### Separation of Concerns and Design Patterns

A lot of what I'm seeing here has a straightforward answer via the typical Ruby on Rails approach. I anticipate a lot of the code will be written by `rails generate`, but if it ain't broke, don't fix it. After all, [Boring is not bad!](https://mcfunley.com/choose-boring-technology)

### Code Clarity for maintenance.

The Rails Way has us covered here. If I do this right, it will look a lot like every other competent 2-4 hour rails project, which means easy consumption and modification for other Rails developers.

### Performance Considerations

Aside from avoiding n+1 queries, there isn't a compelling story to make from performance optimizations, given the core requirements.

If you'd like to discuss more about caching, maybe we introduce some performance load on various features during the talk.

For instance, what if the internal report where much more computationally intensive? How would we prevent that from eating up our server resources?

#### Performance discussion points
- [ ] Enable strict load to prevent n+1 queries

### Security or Privacy considerations

I think this one has the most compelling story of the lot. Even with the limited features expected in this demo, HIPAA and PIPEDA expecations aren't diminished.

I'll need to ensure the data stored is secure, that access via various roles are well defined and reliable, and that there isn't 'leaking' of PHI due to mishandling data in untargeted work.

I'm not going to pretend I'm an expert in HIPAA, but security is everyone's job. I'll take on some specific challenges here, but please take note that I don't expect to cover every base. That said, I'll be doing my best!

### Deployability and Manageability

Re Manageablity: Again, Rails Way, baby! Rails 8 has been a little... *lumpy* in my previous experiments in it, but I think the bugs and lack of documentation of new features will eventually be ironed out. The good that comes from it aligns with that makes Ruby on Rails so amazing: Convention over Configuration!

In terms of deployability, I think that's a very big domain with a very small role in this application. Were I to host this little demo, I'd benefit from using SQLite and having no SPA. I'd probably quickly throw it up on render.com or digitalocean, and set up some billing alerts while the project developed.

What application changes would I make were this more than a demo, or proof of concept? A Postgres DB would be warranted, I think. I'd also spend a good deal of time weighing Hotwire and React as our frontend solutions. Being well established in Rails, and having already done work in Hotwire, I love it. That said, it's still got rough edges, and React has a huuuge online ecosystem More developers are familiar with React, too.

How about deploying a real project? I'd be intrigued by Kamal, but it seems like the reviews are mixed and I'm not sure if I wanted to hitch my horse to that wagon while it's still so fresh.

Anyways, that's all discussion for another README. What's next?

### Data modelling



# TODO

The data structure deserves its own story, too. Having users with multiple roles, as well as sensitive data, inspires all sorts of thoughts.


#### Medications and Adverse interactions

The Medication model I've written is more of a tool for the demonstration than it is any sensible approach to managing medications on an application. With my setup, it would responsibility of the app owner to keep adverse drug interactions for a medication up-to-date. That would be an absurd thing to do for any organization that isn't trying to sell that exact solution.

If this were a professional project, I'd be paying whatever it costs to use a third-party service to handle these things. In the context of targeted virtual care, however, I can see the medications that are actively prescribed having their own model, but they would be more of a 'product' model that happens to be for a medication.


### Tech design approach to change

I'll mention [Convention over Configuration](https://rubyonrails.org/doctrine#convention-over-configuration) here, again. The article covers a lot of great topics, but another worth mentioning is 'Progress over stability'. This sounds like a disaster waiting to happen to some, but I've come to embrace it. Maybe a better term would be 'cultivate an environment that facilitates progress'?

This conversation is worth discuss at length, especially since some of the best approaches for nuturing growth live outside of the application, and in the development cycle.

## Thoughts for later

- More elaborate user story for the internal user.
- To SPA or not SPA? We can discuss tradeoffs and benefits
- Authentication?
- RBAC?
- Subdomains
- Patient 'Reports'

## Footnotes

[^1]:  The nature of this requirement has me suspect that you were hoping to see an SPA+Backend server setup. That involves a decent amount of rote infrastructural work, none of it particularly exciting. Since the remaining requirements are all acheivable via vanilla rails, I'm going to skip adding any front end server arbitrarily, and focus on the other tasks.
