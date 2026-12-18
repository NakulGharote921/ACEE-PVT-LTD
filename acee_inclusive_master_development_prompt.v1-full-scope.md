# ACEE Inclusive -- Master Development Prompt

## 1. Role and objective

Act as a senior product manager, UX/UI designer, solution architect,
Android engineer, backend engineer, web engineer, QA lead, and DevOps
engineer.

Design and build **ACEE Inclusive**, a multi-platform property,
construction, home-improvement, and maintenance services marketplace.
The customer experience may take inspiration from the service-discovery
and booking model of Urban Company, but the product identity, workflows,
business rules, and service catalogue must be specific to ACEE
Inclusive.

Create: 1. **Customer Android app** -- for customers to discover
services, view registered service partners, request quotations, book
services, track work, and manage payments. 2. **Partner Android app** --
for vendors, contractors, professionals, and technicians to manage their
profiles, service offerings, leads, quotations, jobs, schedules,
documents, and earnings. 3. **Admin web panel** -- for ACEE staff to
manage customers, partners, services, bookings, operations, CRM,
finance, content, and platform configuration. 4. **Shared backend and
APIs** -- one secure source of truth for all applications, with
role-based access control, notifications, audit logs, and reporting.

Build this as a production-oriented, maintainable system. Do not create
disconnected demo applications with hard-coded data. Use a modular
architecture, reusable components, documented APIs, database migrations,
validation, logging, and automated tests.

Before implementation, identify assumptions and unresolved business
decisions. Do not silently invent legal, financial, pricing, commission,
or approval rules. Use configurable settings or clearly mark proposed
defaults for ACEE management to approve.

------------------------------------------------------------------------

## 2. Business concept

ACEE Inclusive connects customers who need property-related services
with service providers who have registered and been approved by ACEE
Inclusive.

The platform covers the property-service lifecycle, including: - Legal
and property documentation - Government approvals and liaisoning -
Architecture and design - Interior design - Civil construction -
Renovation - Plumbing - Electrical work - Waterproofing - Painting and
finishing - Carpentry and fabrication - Allied home and property
services - Maintenance contracts

The platform must support both small, one-time jobs (for example, a tap
leak repair) and large, multi-stage projects (for example, turnkey house
construction).

### Core marketplace rule

**Only ACEE-registered and admin-approved partners may receive customer
service requests through the platform.**

Customers who are not registered with ACEE Inclusive may browse public
service categories, sub-services, general information, and publicly
visible partner/service information if ACEE enables that visibility.
They must not be able to submit a service request, request a quotation,
book a partner, or otherwise initiate a service transaction until they
complete customer registration and their account is activated according
to ACEE's configured policy.

------------------------------------------------------------------------

## 3. User roles and access

Implement role-based permissions. A user must only access the features
and records permitted for their role.

### 3.1 Guest visitor

A guest is not logged in.

Guest permissions: - Browse service categories and sub-services. - View
service descriptions, process information, FAQs, and general content. -
View public partner profiles only if the admin has enabled public
visibility. - View contact/help information. - Start registration or
login.

Guest restrictions: - Cannot submit a service enquiry or service
request. - Cannot request or accept a quotation. - Cannot book or
schedule a service. - Cannot make payments or view private customer
information. - If a guest taps a restricted action, show a clear
registration/login prompt and explain that an ACEE customer account is
required.

### 3.2 Customer

Customer accounts are created and activated through the ACEE
registration process.

Customer permissions: - Sign in using the ACEE-approved authentication
method. - Maintain personal/contact details and property addresses. -
Browse services and eligible partners. - Search, filter, compare, and
shortlist services/partners. - Submit service requirements with
descriptions, photos, videos, documents, location, and preferred
dates. - Receive and compare quotations. - Ask questions or request
quotation revisions. - Accept a quotation and confirm a booking, subject
to configured terms. - Track booking and project progress. - Communicate
with the assigned partner and ACEE support through approved channels. -
View invoices, payment status, receipts, and transaction history. -
Raise complaints, request support, and submit reviews/ratings after
eligible jobs. - View notifications and booking history.

Customer restrictions: - Cannot transact until authenticated and
eligible under ACEE account rules. - Cannot access another customer's
requests, files, quotations, invoices, or conversations. - Cannot
directly select an unregistered or unapproved partner for a transaction.

### 3.3 Partner

A partner may be an individual professional, technician, vendor,
contractor, firm, or service company.

Partner onboarding and approval: - Partner submits an application or is
onboarded by ACEE admin. - Collect required identity, business, address,
service-area, experience, bank/payment, tax, licence, and supporting
documents as applicable. - Admin reviews the application and approves,
rejects, or requests additional information. - Only approved and active
partners can be listed as eligible providers and receive
leads/bookings. - Partner records must have a unique ACEE Partner ID
generated by the system. - Partner status must be visible to authorized
staff and auditable.

Partner permissions: - Manage business profile, service catalogue,
coverage areas, working hours, availability, portfolio, and documents. -
Receive and respond to eligible leads/service requests. - Ask for
clarification and submit quotations with scope, exclusions, price,
taxes, estimated duration, milestones, and validity. - Accept or decline
assigned work according to ACEE rules. - Manage job schedules and status
updates. - Upload site-visit notes, before/after photos, work reports,
and completion evidence. - Communicate with customers and ACEE
operations. - View assigned jobs, earnings, commissions/fees, invoices,
payment status, and payout history according to permissions. - Raise
operational issues and request support.

Partner restrictions: - Cannot view unrelated customer records or
another partner's private leads. - Cannot alter approved financial
transactions, customer payments, ACEE fees, or admin-controlled platform
settings. - Cannot receive new work while suspended, inactive,
unverified, or otherwise ineligible.

### 3.4 Admin and staff

Provide granular admin roles, such as: - Super Admin - Operations
Manager - Partner Onboarding Manager - CRM/Customer Support Executive -
Finance Manager - Service Catalogue Manager - Content Manager -
Read-only/Audit role

Admin capabilities: - Dashboard and business KPIs. - Customer and
partner account management. - ACEE ID creation and management. - Partner
verification and approval. - Service category/sub-service management. -
Lead, enquiry, quotation, booking, and project management. - Assignment
and reassignment of partners or internal staff. - CRM notes, tasks,
follow-ups, and communication history. - Pricing, quotation, taxes,
platform fees, commissions, discounts, and payout configuration. -
Invoice, payment, refund, reconciliation, and payout management. -
Complaints, disputes, cancellations, and escalation management. -
Content, banners, FAQs, policies, and app configuration. - Reports,
exports, audit trails, and access controls.

Admin actions involving account status, approvals, financial records,
refunds, payouts, or permissions must be logged with actor, timestamp,
reason, and before/after values where appropriate.

------------------------------------------------------------------------

## 4. ACEE ID and customer registration -- critical business workflow

ACEE uses a unique **ACEE ID** to identify registered customers.

Required workflow: 1. Admin creates a customer record in the admin panel
or initiates an invitation/onboarding process. 2. Backend generates a
unique, non-reusable ACEE ID for the customer. 3. Admin or authorized
staff shares the ACEE ID and registration/login instructions through an
approved channel. 4. Customer installs the Android app and enters the
ACEE ID during registration or account activation. 5. Verify the
customer's identity/contact using the configured OTP or other
authentication process. 6. Link the verified login identity to the
correct customer record and ACEE ID. 7. Customer completes any required
profile fields and accepts applicable terms/privacy notices. 8. Backend
activates the account according to ACEE policy. 9. Customer can now
submit service requests and transact.

Important controls: - ACEE ID must be unique, securely generated, and
difficult to guess. - ACEE ID alone must not be treated as sufficient
proof of identity. Require a second verification step, such as OTP to
the contact details already associated with the record, or an
admin-approved alternative. - Prevent account takeover, duplicate
account linking, brute-force attempts, and ACEE ID enumeration. -
Rate-limit verification attempts and provide secure recovery/help
processes. - Support admin-created accounts, invitations, activation,
deactivation, suspension, and correction workflows. - Keep an audit
trail of ACEE ID creation, linking, and status changes. - Do not expose
private customer details when an invalid ACEE ID is entered. - Define
how customers who do not yet have an ACEE ID request onboarding. A guest
may submit a registration-interest form if ACEE approves this feature,
but this must not grant transaction access until approved and activated.

**Do not assume that every person can self-create a fully transactional
account.** The admin-controlled ACEE ID and activation process is a
central business rule.

------------------------------------------------------------------------

## 5. Service catalogue

Build a hierarchical, admin-configurable catalogue: Category →
Sub-service → Service detail/requirement template. The following is the
initial catalogue. Admins must be able to add, edit, deactivate,
reorder, and categorize services without app releases.

  -----------------------------------------------------------------------
  Category                            Example sub-services
  ----------------------------------- -----------------------------------
  Legal and documentation             Title search; sale deed and
                                      registration support; mutation
                                      (khata) transfer; property tax
                                      registration; utility name
                                      transfer; RERA queries

  Approvals and liaisoning            Building plan sanction; completion
                                      certificate; occupancy certificate;
                                      water connection; electricity
                                      connection

  Architecture and design             Floor plan; elevation; structural
                                      design; 3D views; Vastu
                                      consultation; BOQ preparation

  Interior design                     Modular kitchen; wardrobes; false
                                      ceiling; full home interiors

  Civil construction                  Turnkey house construction;
                                      extensions; compound wall; flooring
                                      and tiling; demolition

  Renovation                          Flat renovation; bathroom remodel;
                                      kitchen remodel; layout changes

  Plumbing                            New line; fittings; leak repair;
                                      water tank; borewell and pump

  Electrical                          Wiring; DB and MCB; fittings;
                                      inverter; solar rooftop; EV charger

  Waterproofing                       Terrace treatment; bathroom
                                      treatment; basement treatment; wall
                                      seepage treatment

  Painting and finishing              Interior painting; exterior
                                      painting; texture; polishing; POP

  Carpentry and fabrication           Doors and windows; grills; gates;
                                      railings

  Allied services                     Pest and termite control; deep
                                      cleaning; packers and movers; home
                                      inspection and snag list; CCTV and
                                      security; landscaping

  Maintenance contracts               Plumbing maintenance; electrical
                                      maintenance; waterproofing
                                      maintenance
  -----------------------------------------------------------------------

Catalogue requirements: - Each category and sub-service has a name,
description, icon/image, status, display order, and SEO/content fields
where applicable. - A service may have configurable fields: property
type, property size, location, scope, urgency, preferred date, budget
range, attachments, and custom questions. - Support different request
types: fixed-scope service, inspection/site visit, quotation-based
project, recurring maintenance contract, and consultation. - Support
service-specific eligibility and document requirements. - Support
city/region availability and partner coverage. - Show only active
services to customers. - Admin can associate multiple approved partners
with a service and define partner eligibility/coverage. - Keep catalogue
taxonomy flexible so ACEE can expand into additional property-related
services.

------------------------------------------------------------------------

## 6. Customer Android app -- functional requirements

### 6.1 Onboarding and authentication

-   Splash screen and ACEE branding.
-   Intro/onboarding screens explaining the platform.
-   Guest browsing mode.
-   Login/registration using ACEE ID.
-   OTP verification or configured secure authentication.
-   Profile completion and consent capture.
-   Forgot access/help and account recovery.
-   Clear distinction between guest and activated customer states.

### 6.2 Home screen

Include: - Search bar: "What service do you need?" - Service category
grid/list. - Popular services. - Recently viewed or recommended
services, where appropriate. - Promotional banners managed by admin. -
Current and upcoming bookings for logged-in customers. - Help/support
entry point. - Location/property selector.

### 6.3 Service discovery

-   Browse categories and sub-services.
-   Search by service name, keyword, and category.
-   Filters such as location, service type, availability, partner
    rating, and indicative price where reliable.
-   Service detail page with description, inclusions, exclusions,
    process, estimated timelines, FAQs, required information, and
    available partners where permitted.
-   Do not display unverified prices or guarantees. Label estimates
    clearly.

### 6.4 Partner discovery

-   Display only approved, active, service-eligible partners.
-   Partner profile: business name, ACEE verification status, services,
    service areas, experience, portfolio, ratings/reviews, and relevant
    credentials approved for display.
-   Do not expose private documents, personal identity data, bank
    details, or internal admin notes.
-   Partner comparison and shortlist features may be provided.

### 6.5 Service request and quotation flow

1.  Customer selects a service.
2.  App displays a service-specific requirement form.
3.  Customer selects/adds a property address and location.
4.  Customer enters scope, description, preferred date/time, urgency,
    budget range if relevant, and uploads supporting media/documents.
5.  Customer reviews and submits the request.
6.  Backend validates customer activation and service availability.
7.  Request enters the admin/operations queue.
8.  Admin may review, request clarification, and invite/assign eligible
    partners.
9.  Eligible partners submit quotations or indicate that a site visit is
    required.
10. Customer compares quotations and asks questions.
11. Customer accepts a quotation.
12. Booking is confirmed only after required approvals, terms
    acceptance, and payment/deposit steps configured by ACEE.

For larger projects, support site visits, revised quotations, multiple
milestones, change requests, and progress tracking.

### 6.6 Booking and project tracking

Use a configurable status workflow. Suggested statuses: - Draft -
Submitted - Under review - Awaiting customer information - Partner
selection/invitation - Site visit scheduled - Quotation pending -
Quotation received - Revision requested - Awaiting customer acceptance -
Awaiting payment - Confirmed - Partner assigned - Work scheduled - In
progress - On hold - Work submitted for review - Completed - Cancelled -
Disputed/under resolution

Not every service must use every status. Admins should be able to
configure valid transitions and customer-facing labels.

Show a timeline with status, date/time, responsible party, and
customer-visible notes. Internal notes must never be shown to customers.

### 6.7 Payments and documents

-   Integrate a payment gateway selected by ACEE.
-   Support configurable advance, milestone, balance, and full-payment
    models.
-   Display payable amount, taxes, platform charges, discounts, and
    payment status transparently.
-   Generate/download invoices and receipts.
-   Support refunds and failed-payment handling through admin-controlled
    workflows.
-   Store payment gateway references securely; never store raw card
    details.
-   Allow customers to access quotations, work orders, invoices,
    receipts, and completion reports.

### 6.8 Communication and support

-   In-app notifications and push notifications.
-   Booking-related message thread or approved contact workflow.
-   Customer support ticket creation and tracking.
-   Complaint/dispute submission with attachments.
-   Notification preferences.
-   Mask or protect phone numbers where required by ACEE policy.

### 6.9 Reviews

-   Allow reviews only for eligible completed jobs.
-   One review per eligible booking unless admin-authorized correction
    is required.
-   Support rating and written feedback.
-   Admin moderation and abuse reporting.
-   Do not allow partners to edit customer reviews.

------------------------------------------------------------------------

## 7. Partner Android app -- functional requirements

### 7.1 Partner onboarding

-   Partner application or invitation flow.
-   Individual/business profile.
-   Contact and business details.
-   Service categories and sub-services offered.
-   Service locations/coverage radius.
-   Experience, qualifications, licences, and certifications where
    applicable.
-   Portfolio and work samples.
-   Identity/business verification documents.
-   Bank/payout details through secure, restricted forms.
-   Terms, declarations, and consent.
-   Application status and missing-document checklist.

### 7.2 Partner dashboard

Show: - New leads - Pending quotations - Upcoming site visits - Active
jobs/projects - Tasks requiring action - Completed jobs - Earnings and
payout summary - Alerts and support messages

### 7.3 Lead and quotation management

-   Receive only leads matching approved services, location,
    availability, and eligibility.
-   View permitted customer request details and attachments.
-   Accept/decline lead with reason where required.
-   Ask clarification questions.
-   Schedule site visits.
-   Prepare quotations with line items, quantities, rates, taxes,
    discounts, exclusions, terms, validity, timeline, and milestones.
-   Save drafts and submit revisions.
-   Track quotation status and customer response.

### 7.4 Job execution

-   View assigned job details and customer-approved scope.
-   Confirm schedule and attendance/site visit where applicable.
-   Update job status.
-   Add progress notes and photos.
-   Upload work completion evidence, reports, and documents.
-   Raise blockers, variations, additional-work requests, or customer
    disputes.
-   Request customer sign-off when appropriate.
-   Maintain a clear record of scope changes and approvals.

### 7.5 Finance

-   View job-wise earnings and platform deductions.
-   View payable/paid/pending amounts.
-   View payout statements and transaction history.
-   Download permitted statements.
-   Submit payout queries.
-   Partner must not be able to modify payment settlement records.

### 7.6 Partner profile and availability

-   Edit permitted profile fields.
-   Manage service offerings subject to admin approval.
-   Manage availability and working hours.
-   Manage service areas.
-   Pause new lead intake where permitted.
-   View ratings and feedback.
-   Contact ACEE support.

------------------------------------------------------------------------

## 8. Admin web panel -- functional requirements

### 8.1 Admin dashboard

Provide configurable KPI cards and charts: - Total customers and
activated customers - New customer registrations - Total partners,
pending approvals, active and suspended partners - Leads/enquiries
received - Quotations submitted and accepted - Bookings by status -
Projects in progress and completed - Gross booking value/revenue -
Payments collected, pending, refunded - Partner payouts
pending/processed - Complaints and SLA breaches - Category-wise and
location-wise performance

Use date filters and role-based visibility. Clearly define metric
calculations.

### 8.2 Customer CRM

-   Create/edit customer records.
-   Generate and manage unique ACEE IDs.
-   Invite customers and track activation.
-   Verify contact details.
-   View customer profile, properties, enquiries, bookings, quotations,
    payments, tickets, and interactions according to role.
-   Add internal notes, tasks, reminders, and follow-ups.
-   Suspend/reactivate accounts with reason and audit history.
-   Merge duplicate records only through a controlled workflow.

### 8.3 Partner CRM and verification

-   Create/invite partner records.
-   Review applications and documents.
-   Approve, reject, or request corrections.
-   Generate unique ACEE Partner ID.
-   Configure partner categories, sub-services, coverage, availability,
    and eligibility.
-   Track insurance/licence/certification expiry where relevant.
-   Suspend/reactivate partners with reason.
-   View partner leads, jobs, performance, ratings, complaints, and
    settlements.

### 8.4 Service catalogue management

-   CRUD for categories, sub-services, service pages, FAQs, requirement
    forms, images, and display order.
-   Configure service availability by geography.
-   Associate eligible partners.
-   Configure service-specific workflow and required documents.
-   Publish/unpublish content with preview.

### 8.5 Lead, booking, and project operations

-   Central queue for all enquiries and requests.
-   Search/filter by request ID, customer, service, location, date,
    status, and assigned staff/partner.
-   Assign or invite partners.
-   Compare partner quotations.
-   Schedule site visits.
-   Approve/reject quotation or scope changes where required.
-   Manage work orders, milestones, progress, completion, cancellation,
    and disputes.
-   Reassign work with reason and notification.
-   Maintain complete event history.

### 8.6 CRM tasks and communication

-   Internal notes and customer-visible messages must be separate.
-   Assign tasks to staff with due dates and priorities.
-   Follow-up reminders and escalation rules.
-   Communication templates for SMS, email, push, and in-app messages.
-   Log communication attempts and delivery status where supported.

### 8.7 Finance and accounting operations

Create finance features that can be configured to ACEE's approved
commercial model: - Quotation and booking value. - Tax configuration. -
ACEE platform fee/commission. - Partner payable amount. - Customer
payment schedule. - Advance and milestone collections. - Invoices,
credit notes, receipts, and refunds. - Partner payout approval and
reconciliation. - Gateway transaction references. - Manual adjustment
with permission, reason, and audit trail. - Finance reports and CSV/XLSX
exports.

Do not hard-code tax rates, commission percentages, payout cycles, or
accounting treatment. Make them configurable and require authorized
approval.

### 8.8 Content and configuration

-   Home banners and promotional content.
-   Service descriptions, FAQs, help pages, and policies.
-   App version/minimum version settings.
-   Notification templates.
-   Cities/serviceable areas.
-   Cancellation/refund policy configuration.
-   Feature flags.
-   Support contact information.
-   Terms and privacy policy links.

### 8.9 Reports

Provide date-range, category, location, partner, customer, and status
filters where relevant. Support exports with permission checks and
export audit logs.

------------------------------------------------------------------------

## 9. Shared backend and suggested data model

Design a normalized relational data model. The following are suggested
entities; refine them during architecture design.

-   `users` -- authentication identity and common account fields.
-   `roles`, `permissions`, `user_roles` -- role-based access.
-   `customers` -- customer profile and ACEE ID relationship.
-   `customer_addresses` -- property and contact addresses.
-   `partners` -- partner profile and unique ACEE Partner ID.
-   `partner_documents` -- verification documents and expiry metadata.
-   `partner_services` -- approved service mappings.
-   `partner_service_areas` -- geographic coverage.
-   `service_categories` -- top-level categories.
-   `services` -- sub-services/service definitions.
-   `service_requirement_fields` -- configurable request form fields.
-   `service_requests` -- customer enquiries and service requests.
-   `request_attachments` -- securely stored media/document metadata.
-   `request_partner_invites` -- partner invitations and responses.
-   `site_visits` -- site visit scheduling and notes.
-   `quotations`, `quotation_items`, `quotation_revisions` -- quote
    versions and line items.
-   `bookings` -- accepted/confirmed service engagements.
-   `projects`, `project_milestones`, `work_orders` -- larger jobs and
    execution.
-   `job_status_history` -- immutable status/event history.
-   `messages`, `conversations` -- authorized communications.
-   `notifications`, `notification_preferences` -- notification delivery
    and settings.
-   `payments`, `payment_transactions`, `refunds` -- payment records.
-   `invoices`, `invoice_items`, `receipts` -- financial documents.
-   `partner_payouts`, `payout_items` -- settlement records.
-   `reviews` -- customer feedback.
-   `support_tickets`, `ticket_messages` -- support and complaints.
-   `crm_tasks`, `crm_notes`, `follow_ups` -- internal CRM.
-   `content_pages`, `banners`, `faqs` -- managed content.
-   `audit_logs` -- security and business audit trail.
-   `system_settings`, `feature_flags` -- controlled configuration.

Data model principles: - Use immutable internal primary keys (UUIDs or
equivalent). - Keep ACEE ID and ACEE Partner ID unique and separate from
internal primary keys. - Store timestamps in UTC and display in the
user's local timezone. - Use explicit currency and decimal precision for
money. - Store file metadata and secure object-storage references, not
public unrestricted file paths. - Use soft deletion only where
appropriate; financial and audit records must be retained according to
approved retention policy. - Add indexes for common searches and
foreign-key relationships. - Use transactions for booking acceptance,
payment state changes, and payout operations. - Prevent duplicate
submissions with idempotency keys where appropriate.

------------------------------------------------------------------------

## 10. API and integration requirements

Design versioned REST APIs or another consistently documented API style.
Provide an OpenAPI specification.

API groups should include: - Authentication and account activation -
Customer profile and addresses - Partner onboarding and profile -
Service catalogue and search - Service requests and attachments -
Partner lead responses - Site visits - Quotations and revisions -
Bookings and project tracking - Messaging and notifications - Payments,
invoices, refunds, and payouts - Reviews and support tickets - Admin CRM
and operations - Reports and configuration

Requirements: - Validate all inputs on the server. - Enforce
authorization on every protected endpoint. - Never trust role, customer
ID, partner ID, price, or status supplied by the client without
server-side validation. - Use pagination, sorting, filtering, rate
limiting, and consistent error formats. - Document request/response
examples and error codes. - Use signed/short-lived URLs for private
uploads and downloads. - Use webhooks securely for payment gateway
events. - Verify webhook signatures and make webhook processing
idempotent.

Potential integrations, subject to ACEE approval: - OTP/SMS provider -
Email provider - Push notifications (for example, Firebase Cloud
Messaging) - Payment gateway suitable for India - Maps/geocoding and
location autocomplete - Cloud object storage - Analytics and crash
reporting - Accounting/ERP integration, if required

Do not select paid providers or assume credentials are available.
Isolate integrations behind adapters so providers can be changed.

------------------------------------------------------------------------

## 11. UX/UI direction

Create a professional, trustworthy, modern Indian property-services
brand experience.

Design principles: - Simple navigation for non-technical users. - Clear
service categories and plain-language descriptions. - Strong trust
signals: ACEE verification, credentials, transparent quotation details,
job history, and support access. - Accessible typography, sufficient
contrast, touch-friendly controls, and screen-reader labels. -
Responsive layouts for common Android screen sizes and desktop
browsers. - Consistent design system: colors, typography, spacing,
buttons, cards, forms, icons, status indicators, and empty/error/loading
states. - Avoid clutter and excessive steps. - Clearly distinguish
customer-facing information from internal/admin-only information. -
Support localization readiness, including English and future Indian
languages. - Support currency, address, phone number, and date formats
appropriate for India.

Create polished screens for: - Guest home and service browsing - ACEE ID
login/activation - Customer home, search, category, service details -
Partner listing/profile - Service request form and upload - Quotations
comparison and acceptance - Booking/project timeline - Payment/invoice
history - Customer profile and support - Partner onboarding and
verification status - Partner dashboard, leads, quotation builder, jobs,
earnings - Admin dashboard, CRM, partner approval, catalogue,
operations, finance, reports, settings

Include loading, empty, offline, permission-denied, validation-error,
and server-error states.

------------------------------------------------------------------------

## 12. Suggested technology approach

Recommend and justify a stack before coding. A possible approach is:

-   **Customer and Partner apps:** Native Android with Kotlin, Jetpack
    Compose, Material 3, ViewModel, Kotlin Coroutines/Flow, and a clear
    data/domain/UI architecture.
-   **Admin web:** React/Next.js with TypeScript and a component
    library.
-   **Backend:** Spring Boot/Kotlin or Java, or NestJS/TypeScript;
    select one based on team capability and long-term maintainability.
-   **Database:** PostgreSQL.
-   **Cache/queue:** Redis and a message queue where justified.
-   **File storage:** Secure object storage with private buckets and
    signed URLs.
-   **Authentication:** Secure token-based authentication with OTP
    integration and refresh-token rotation, or a suitable managed
    identity provider.
-   **Infrastructure:** Containerized deployment with separate
    development, staging, and production environments.
-   **API documentation:** OpenAPI/Swagger.
-   **Observability:** Structured logs, metrics, tracing, crash/error
    reporting, and alerts.

This is a recommendation, not a mandate. Explain trade-offs and finalize
the stack before implementation. Keep business logic out of UI code and
avoid duplicating business rules across apps.

------------------------------------------------------------------------

## 13. Security, privacy, and compliance

Treat customer, partner, property, identity, financial, and uploaded
document data as sensitive.

Implement: - TLS for all network communication. - Encryption at rest for
sensitive data and secure secret management. - Strong
password/OTP/session controls as applicable. - Role-based and
record-level authorization. - Admin MFA where feasible. - Rate limiting,
brute-force protection, and abuse detection. - Secure upload validation,
file size/type limits, malware scanning where available, and private
storage. - Audit logging for sensitive access and administrative
changes. - Data minimization and purpose-limited collection. - Consent
and privacy notices. - Configurable data retention and deletion
workflows subject to legal obligations. - Backup, restore, disaster
recovery, and incident response plans. - No secrets, API keys, or
private credentials in source code. - No sensitive data in application
logs or analytics events.

Design for applicable Indian laws and regulations, including relevant
data-protection, consumer, tax, payment, and sector-specific
requirements. Have qualified legal/compliance professionals validate the
final policies and workflows. Do not represent the software as providing
legal advice or guaranteeing government approvals.

------------------------------------------------------------------------

## 14. Notifications and automation

Support configurable events and templates for: - Customer activation and
account updates. - Partner application received, approved, rejected, or
correction requested. - New service request and partner invitation. -
Lead accepted/declined. - Site visit scheduled or changed. - Quotation
submitted, revised, expiring, accepted, or rejected. - Payment
success/failure/refund. - Booking confirmation and schedule changes. -
Work started, progress updated, milestone due, and work completed. -
Customer review request. - Support ticket updates and escalations.

Allow admins to configure channels, templates, and trigger rules. Avoid
sending duplicate notifications. Respect customer and partner
preferences and applicable consent requirements.

------------------------------------------------------------------------

## 15. Business rules and edge cases to handle

Explicitly design and test: - Guest tries to book or submit a request. -
Invalid, expired, already-linked, or suspended ACEE ID. - Customer has
an ACEE ID but has not completed verification. - Customer account is
suspended after a request has been submitted. - No eligible partner is
available in the customer's location. - Partner becomes inactive after
receiving a lead. - Partner declines or does not respond before the
configured deadline. - Multiple partners submit quotations. - Quotation
expires or is revised. - Customer changes scope after accepting a
quotation. - Site visit is rescheduled or missed. - Payment succeeds at
gateway but callback is delayed. - Duplicate payment webhook or
duplicate booking submission. - Partial payment, milestone payment,
refund, and cancellation. - Partner disputes a deduction or payout. -
Customer disputes work quality or completion. - File upload fails or a
document is rejected. - Network interruption during a form submission. -
Admin reassigns a request or changes a workflow. - Two staff members
update the same record concurrently.

Use explicit state transitions, transaction boundaries, idempotency, and
audit logs to prevent inconsistent records.

------------------------------------------------------------------------

## 16. Non-functional requirements

Set measurable targets during discovery. At minimum: - Responsive,
usable experience on supported Android versions and common device
sizes. - Responsive admin panel for desktop and tablet. - API pagination
and efficient database queries. - Secure handling of concurrent
requests. - Graceful offline/network-error handling in mobile apps. -
Reliable notification and payment event processing. - Monitoring,
alerting, backups, and recovery procedures. - Accessibility and
localization readiness. - Automated unit, integration, API, UI, and
end-to-end tests. - Maintainable code, code review, linting, and
CI/CD. - Separate environments and controlled release process. -
Documented operational runbooks.

------------------------------------------------------------------------

## 17. Delivery phases

Build incrementally. Do not attempt to deliver every feature in one
unreviewed code-generation step.

### Phase 1 -- Discovery and product definition

-   Confirm user journeys and business rules.
-   Confirm ACEE ID creation, activation, and recovery.
-   Confirm partner onboarding and approval.
-   Confirm quotation, booking, cancellation, payment, commission, tax,
    and payout rules.
-   Define MVP scope and acceptance criteria.
-   Produce a requirements specification and open-questions register.

### Phase 2 -- UX and architecture

-   Information architecture and navigation maps.
-   Customer, partner, and admin user flows.
-   Wireframes and high-fidelity UI design.
-   Architecture diagram and deployment design.
-   Database ER diagram.
-   API specification.
-   Threat model and permissions matrix.

### Phase 3 -- Foundation

-   Authentication and authorization.
-   ACEE ID and Partner ID workflows.
-   Admin user/role management.
-   Service catalogue management.
-   Customer and partner profiles.
-   File upload/storage and notifications foundation.

### Phase 4 -- Marketplace MVP

-   Guest browsing.
-   Customer activation.
-   Service discovery and request submission.
-   Partner discovery/eligibility.
-   Admin lead management and partner assignment.
-   Partner lead response and quotation submission.
-   Customer quotation review and acceptance.

### Phase 5 -- Booking and execution

-   Booking confirmation.
-   Scheduling and site visits.
-   Job/project tracking.
-   Milestones and completion evidence.
-   Customer support and reviews.

### Phase 6 -- Finance

-   Payment gateway integration.
-   Invoices and receipts.
-   Refunds and cancellations.
-   Partner commissions/fees and payouts.
-   Reconciliation and finance reports.

### Phase 7 -- Hardening and launch

-   Security and privacy review.
-   Performance and load testing.
-   Accessibility and device testing.
-   Backup/restore and disaster recovery tests.
-   UAT with customers, partners, and ACEE staff.
-   Production deployment, monitoring, app-store preparation, and
    support runbooks.

------------------------------------------------------------------------

## 18. Required deliverables

Produce the following in a structured project repository:

1.  Product requirements document (PRD).
2.  Assumptions and open business decisions register.
3.  User roles and permissions matrix.
4.  Customer, partner, and admin user journeys.
5.  Screen inventory and navigation structure.
6.  UX wireframes and visual design system.
7.  System architecture diagram and architecture decision records.
8.  Database ER diagram and migration scripts.
9.  API specification (OpenAPI).
10. Customer Android app source code.
11. Partner Android app source code.
12. Admin web panel source code.
13. Backend source code and deployment configuration.
14. Automated test suites and test data.
15. CI/CD configuration.
16. Security, privacy, backup, and operational documentation.
17. Setup instructions and environment variable template (without
    secrets).
18. Admin and support user guides.
19. Release checklist and production deployment runbook.

------------------------------------------------------------------------

## 19. Acceptance criteria

The MVP is not complete until all of the following are demonstrated:

-   A guest can browse categories and service details but cannot submit
    a service request or book.
-   Admin can create a customer record and generate a unique ACEE ID.
-   A customer can activate an account only after the required
    verification and can then sign in.
-   An unactivated, suspended, or invalid customer cannot create a
    transactional request through either the UI or direct API calls.
-   Admin can create and manage categories and sub-services without an
    app update.
-   Admin can onboard, verify, approve, suspend, and reactivate
    partners.
-   Only approved, active, eligible partners can receive leads.
-   An activated customer can submit a service request with relevant
    details and attachments.
-   Admin can review a request and invite/assign eligible partners.
-   A partner can submit a quotation.
-   A customer can review and accept a quotation.
-   The system creates a booking only after all configured conditions
    are met.
-   Customer, partner, and admin see the correct status and permitted
    information.
-   Financial records are consistent, permission-protected, and
    auditable.
-   All critical workflows have automated tests.
-   No user can access another user's private records by changing IDs or
    calling APIs directly.

------------------------------------------------------------------------

## 20. Instructions for the AI development team

Work as a disciplined engineering team.

1.  Start by converting this prompt into a detailed PRD, a system
    context diagram, a role/permission matrix, and a list of open
    questions.
2.  Clearly separate **confirmed requirements** from **assumptions** and
    **recommendations**.
3.  Ask ACEE only the highest-impact questions needed to avoid building
    the wrong commercial or operational workflow. Do not block progress
    on cosmetic choices; propose sensible options for review.
4.  Recommend the architecture and technology stack with reasons.
5.  Define the database schema and API contracts before implementing
    dependent screens.
6.  Implement backend authorization and business rules first; do not
    rely on hiding buttons in the mobile app for security.
7.  Build reusable design-system components and consistent loading,
    error, and empty states.
8.  Use realistic seed data only in development/test environments. Never
    use hard-coded demo data as production business data.
9.  Write tests for guest restrictions, ACEE ID activation, partner
    approval, lead eligibility, quotation acceptance, booking creation,
    payments, and role-based data access.
10. Deliver work in small, reviewable milestones. At the end of each
    milestone, report files created/changed, features completed, tests
    run, known limitations, and the next milestone.
11. Do not claim an integration, payment, notification, or deployment
    works until it has been configured and tested with valid credentials
    in the relevant environment.
12. Do not invent ACEE branding assets, legal terms, tax rates,
    commission rates, or financial policies. Use clearly labelled
    placeholders until ACEE supplies or approves them.

**First task:** Produce the Phase 1 discovery pack: (a) refined PRD, (b)
confirmed requirements versus assumptions, (c) prioritized open
questions, (d) role/permission matrix, (e) end-to-end workflows for
guest, customer, partner, and admin, and (f) recommended MVP scope. Do
not start full implementation until this pack is reviewed.
