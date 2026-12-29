# UniConnect — Salesforce Student Support Management System

## Overview

UniConnect is a Salesforce-based Student Support Management System designed to help a university manage student support requests, automate departmental assignments, monitor urgent cases and track request resolution.

The application was developed as a Salesforce portfolio project to demonstrate Salesforce administration, declarative automation, Apex development, SOQL, security configuration and Lightning Web Components.

## Project Objectives

The main objectives are to:

- Centralise student support requests.
- Automatically assign requests to the appropriate departments.
- Notify relevant users when request statuses change.
- Identify and escalate critical and overdue requests.
- Provide staff with an interactive support monitoring dashboard.
- Allow staff to manage requests directly from the dashboard.

## Technology Stack

| Technology | Purpose |
|---|---|
| Salesforce Platform | Application platform |
| Salesforce Custom Objects | Data modelling |
| Salesforce Flow Builder | Business process automation |
| Apex | Server-side business logic |
| SOQL | Salesforce data queries |
| Lightning Web Components | User interface |
| Salesforce Lightning App Builder | Dashboard deployment |
| Salesforce CLI | Source deployment |
| Visual Studio Code | Development environment |
| Git and GitHub | Version control and source management |

## Application Features

### 1. Student Management

Custom student records capture student information, including:

- Student number
- First and last name
- Email address
- Programme and faculty information
- Enrolment information

Student numbers are configured as unique identifiers.

### 2. Department Management

Department records represent the university's support departments.

Department information includes department codes, contact information, management information and active status.

### 3. Support Request Management

Support requests capture student issues and their progress.

Supported request types include:

- Academic
- Financial
- Technical
- Registration
- General

Requests can have the following priorities:

- Low
- Medium
- High
- Critical

Request statuses include New, In Progress, Waiting for Student, Resolved and Closed.

### 4. Business Process Automation

Five Salesforce Flows were developed:

**Automatic Department Assignment**
- Assigns support requests to departments based on request type.
- Checks department availability and active status.

**Student Status Notifications**
- Sends notifications when relevant support request status changes occur.

**Critical Request Escalation**
- Identifies critical requests that require escalation.
- Checks department information before sending notifications.

**Overdue Request Monitoring**
- Monitors outstanding support requests.
- Applies different overdue thresholds to critical and other requests.

**Student Request Closure Automation**
- Automatically populates the resolution date when a request is marked as resolved.

### 5. Apex Development

The Apex service layer implements reusable business logic for retrieving and analysing support requests.

The service includes functionality for:

- Retrieving requests belonging to a student.
- Retrieving urgent and overdue requests.
- Calculating student request statistics.
- Retrieving individual support request details.
- Updating support request statuses and resolution notes.

An Apex controller exposes the relevant service methods to Lightning Web Components.

### 6. Lightning Web Components

**Student Support Dashboard**

An interactive dashboard that provides:

- Urgent support request monitoring.
- Priority-based filtering.
- Student record selection.
- Student request statistics.
- Manual dashboard refresh.

**Support Request Modal**

A Salesforce Lightning Modal that allows staff to:

- View individual support request details.
- Change request status.
- Add resolution notes.
- Save changes back to Salesforce.

After a successful update, the dashboard refreshes to display the latest information.

## Data Model

The application uses three primary custom objects:

| Object | Responsibility |
|---|---|
| Student__c | Stores student information |
| Department__c | Stores university department information |
| Support_Request__c | Stores student support requests |

Support requests are associated with students and departments through lookup relationships.

## Security and Data Integrity

Security and data integrity were considered throughout the implementation.

The project includes:

- Object-level and field-level permissions through permission sets.
- Organisation-wide defaults configured for the custom objects.
- Validation rules for important data requirements.
- Sharing enforcement in the Apex controller.
- User-mode SOQL queries.
- User-mode database updates.

The application uses Salesforce security controls rather than relying exclusively on client-side validation.

## Project Architecture

The application follows a layered approach:

1. **Data layer:** Salesforce custom objects and fields.
2. **Automation layer:** Salesforce Flows.
3. **Business logic layer:** Apex service classes.
4. **Controller layer:** Apex methods exposed to Lightning Web Components.
5. **Presentation layer:** Lightning Web Components.
6. **Application layer:** Salesforce Lightning App Builder.

The dashboard communicates with Apex controllers, which delegate business logic to the service layer.

## Development and Testing

Development was performed using Visual Studio Code, Salesforce CLI and a Salesforce Developer Edition environment.

Testing included:

- Validation rule testing.
- Department assignment testing.
- Flow automation testing.
- Apex service testing.
- LWC deployment and dashboard testing.
- Priority filtering.
- Student statistics retrieval.
- Modal-based support request updates.

Additional test coverage and final security verification remain part of the portfolio-readiness process.

## Project Status

**Initial application build completed.**

The core data model, security configuration, automation suite, Apex service layer and interactive dashboard have been implemented.

Further improvements may include additional reporting, expanded test coverage, UI refinements and enhanced documentation.

## Disclaimer

UniConnect is an educational portfolio project. It is not an official university application and does not represent an actual university's student records or operational systems.

All demonstration data should be synthetic.

## Author

**Monty Mhango**

Salesforce Developer Portfolio Project

[LinkedIn](https://linkedin.com/in/monty-mhango)
