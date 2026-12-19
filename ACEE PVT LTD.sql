CREATE TABLE "users" (
  "user_id" uuid PRIMARY KEY,
  "acee_id" varchar(40) UNIQUE NOT NULL,
  "full_name" varchar(100) NOT NULL,
  "email" varchar(255),
  "mobile" varchar(20) UNIQUE NOT NULL,
  "account_status" varchar(30) NOT NULL,
  "mobile_verified_at" timestamp,
  "activated_at" timestamp,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "user_addresses" (
  "address_id" uuid PRIMARY KEY,
  "user_id" uuid NOT NULL,
  "property_type" varchar(50),
  "address_line" text,
  "city" varchar(100),
  "state" varchar(100),
  "pincode" varchar(10),
  "latitude" decimal(10,7),
  "longitude" decimal(10,7),
  "is_default" boolean,
  "created_at" timestamp
);

CREATE TABLE "service_categories" (
  "category_id" uuid PRIMARY KEY,
  "parent_category_id" uuid,
  "category_name" varchar(150) NOT NULL,
  "description" text,
  "image_url" text,
  "display_order" integer,
  "status" boolean
);

CREATE TABLE "services" (
  "service_id" uuid PRIMARY KEY,
  "category_id" uuid NOT NULL,
  "service_name" varchar(150) NOT NULL,
  "description" text,
  "request_type" varchar(50),
  "indicative_price" decimal(12,2),
  "status" boolean,
  "created_at" timestamp
);

CREATE TABLE "service_requirement_fields" (
  "field_id" uuid PRIMARY KEY,
  "service_id" uuid NOT NULL,
  "field_name" varchar(100),
  "field_label" varchar(150),
  "field_type" varchar(50),
  "is_required" boolean,
  "options" jsonb,
  "display_order" integer
);

CREATE TABLE "partners" (
  "partner_id" uuid PRIMARY KEY,
  "acee_partner_id" varchar(40) UNIQUE NOT NULL,
  "business_name" varchar(150) NOT NULL,
  "description" text,
  "experience_years" integer,
  "verification_status" varchar(30),
  "is_active" boolean,
  "public_visibility" boolean,
  "created_at" timestamp
);

CREATE TABLE "partner_services" (
  "partner_service_id" uuid PRIMARY KEY,
  "partner_id" uuid NOT NULL,
  "service_id" uuid NOT NULL,
  "approval_status" varchar(30)
);

CREATE TABLE "partner_service_areas" (
  "area_id" uuid PRIMARY KEY,
  "partner_id" uuid NOT NULL,
  "city" varchar(100),
  "state" varchar(100),
  "pincode" varchar(10),
  "coverage_radius" decimal(10,2)
);

CREATE TABLE "service_requests" (
  "request_id" uuid PRIMARY KEY,
  "user_id" uuid NOT NULL,
  "service_id" uuid NOT NULL,
  "address_id" uuid NOT NULL,
  "description" text,
  "urgency" varchar(30),
  "preferred_date" date,
  "budget_min" decimal(12,2),
  "budget_max" decimal(12,2),
  "request_status" varchar(40),
  "created_at" timestamp
);

CREATE TABLE "request_field_answers" (
  "answer_id" uuid PRIMARY KEY,
  "request_id" uuid NOT NULL,
  "field_id" uuid,
  "field_label_snapshot" varchar(150),
  "answer_value" jsonb
);

CREATE TABLE "request_attachments" (
  "attachment_id" uuid PRIMARY KEY,
  "request_id" uuid NOT NULL,
  "file_name" varchar(255),
  "file_type" varchar(50),
  "storage_key" text,
  "uploaded_at" timestamp
);

CREATE TABLE "request_partner_invites" (
  "invite_id" uuid PRIMARY KEY,
  "request_id" uuid NOT NULL,
  "partner_id" uuid NOT NULL,
  "invitation_status" varchar(30),
  "invited_at" timestamp,
  "responded_at" timestamp
);

CREATE TABLE "site_visits" (
  "site_visit_id" uuid PRIMARY KEY,
  "request_id" uuid NOT NULL,
  "partner_id" uuid NOT NULL,
  "scheduled_at" timestamp,
  "visit_status" varchar(30),
  "user_notes" text,
  "created_at" timestamp
);

CREATE TABLE "quotations" (
  "quotation_id" uuid PRIMARY KEY,
  "request_id" uuid NOT NULL,
  "partner_id" uuid NOT NULL,
  "quotation_status" varchar(30),
  "submitted_at" timestamp,
  "created_at" timestamp
);

CREATE TABLE "quotation_revisions" (
  "revision_id" uuid PRIMARY KEY,
  "quotation_id" uuid NOT NULL,
  "revision_number" integer NOT NULL,
  "scope_of_work" text,
  "exclusions" text,
  "estimated_duration_days" integer,
  "subtotal" decimal(12,2),
  "tax_amount" decimal(12,2),
  "discount" decimal(12,2),
  "total_amount" decimal(12,2),
  "terms" text,
  "valid_until" date,
  "created_at" timestamp
);

CREATE TABLE "quotation_items" (
  "item_id" uuid PRIMARY KEY,
  "revision_id" uuid NOT NULL,
  "item_name" varchar(150),
  "description" text,
  "quantity" decimal(12,2),
  "unit" varchar(30),
  "unit_price" decimal(12,2),
  "line_total" decimal(12,2)
);

CREATE TABLE "bookings" (
  "booking_id" uuid PRIMARY KEY,
  "request_id" uuid UNIQUE NOT NULL,
  "accepted_revision_id" uuid UNIQUE NOT NULL,
  "booking_reference" varchar(50) UNIQUE,
  "booking_status" varchar(40),
  "scheduled_start" timestamp,
  "scheduled_end" timestamp,
  "confirmed_at" timestamp,
  "created_at" timestamp
);

CREATE TABLE "booking_status_history" (
  "history_id" uuid PRIMARY KEY,
  "booking_id" uuid NOT NULL,
  "status" varchar(40),
  "user_visible_note" text,
  "updated_at" timestamp
);

CREATE TABLE "projects" (
  "project_id" uuid PRIMARY KEY,
  "booking_id" uuid UNIQUE NOT NULL,
  "project_name" varchar(150),
  "project_status" varchar(40),
  "start_date" date,
  "target_end_date" date,
  "created_at" timestamp
);

CREATE TABLE "project_milestones" (
  "milestone_id" uuid PRIMARY KEY,
  "project_id" uuid NOT NULL,
  "milestone_name" varchar(150),
  "description" text,
  "sequence_number" integer,
  "amount" decimal(12,2),
  "due_date" date,
  "milestone_status" varchar(30),
  "completed_at" timestamp
);

CREATE TABLE "work_orders" (
  "work_order_id" uuid PRIMARY KEY,
  "booking_id" uuid NOT NULL,
  "project_id" uuid,
  "partner_id" uuid NOT NULL,
  "work_order_number" varchar(50) UNIQUE,
  "work_description" text,
  "work_status" varchar(40),
  "scheduled_start" timestamp,
  "scheduled_end" timestamp
);

CREATE TABLE "work_updates" (
  "update_id" uuid PRIMARY KEY,
  "work_order_id" uuid NOT NULL,
  "work_status" varchar(40),
  "description" text,
  "progress_percentage" integer,
  "user_visible" boolean,
  "created_at" timestamp
);

CREATE TABLE "work_update_attachments" (
  "attachment_id" uuid PRIMARY KEY,
  "update_id" uuid NOT NULL,
  "file_name" varchar(255),
  "file_type" varchar(50),
  "storage_key" text,
  "created_at" timestamp
);

CREATE TABLE "payments" (
  "payment_id" uuid PRIMARY KEY,
  "booking_id" uuid NOT NULL,
  "milestone_id" uuid,
  "payment_type" varchar(30),
  "amount_due" decimal(12,2),
  "currency" varchar(3),
  "due_date" timestamp,
  "payment_status" varchar(30),
  "created_at" timestamp
);

CREATE TABLE "payment_transactions" (
  "transaction_id" uuid PRIMARY KEY,
  "payment_id" uuid NOT NULL,
  "gateway_name" varchar(100),
  "gateway_order_reference" varchar(150),
  "gateway_payment_reference" varchar(150),
  "amount" decimal(12,2),
  "transaction_status" varchar(30),
  "created_at" timestamp,
  "completed_at" timestamp
);

CREATE TABLE "refunds" (
  "refund_id" uuid PRIMARY KEY,
  "transaction_id" uuid NOT NULL,
  "refund_amount" decimal(12,2),
  "reason" text,
  "refund_status" varchar(30),
  "requested_at" timestamp,
  "processed_at" timestamp
);

CREATE TABLE "invoices" (
  "invoice_id" uuid PRIMARY KEY,
  "booking_id" uuid NOT NULL,
  "invoice_number" varchar(50) UNIQUE,
  "subtotal" decimal(12,2),
  "tax_amount" decimal(12,2),
  "discount" decimal(12,2),
  "grand_total" decimal(12,2),
  "invoice_status" varchar(30),
  "issued_at" timestamp
);

CREATE TABLE "invoice_items" (
  "invoice_item_id" uuid PRIMARY KEY,
  "invoice_id" uuid NOT NULL,
  "description" varchar(255),
  "quantity" decimal(12,2),
  "unit_price" decimal(12,2),
  "total_price" decimal(12,2)
);

CREATE TABLE "receipts" (
  "receipt_id" uuid PRIMARY KEY,
  "transaction_id" uuid UNIQUE NOT NULL,
  "receipt_number" varchar(50) UNIQUE,
  "storage_key" text,
  "generated_at" timestamp
);

CREATE TABLE "admin_users" (
  "admin_id" uuid PRIMARY KEY,
  "full_name" varchar(100) NOT NULL,
  "email" varchar(255) UNIQUE NOT NULL,
  "mobile" varchar(20) UNIQUE,
  "password_hash" text NOT NULL,
  "account_status" varchar(30),
  "last_login_at" timestamp,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "roles" (
  "role_id" uuid PRIMARY KEY,
  "role_name" varchar(100) UNIQUE NOT NULL,
  "description" text,
  "status" boolean,
  "created_at" timestamp
);

CREATE TABLE "permissions" (
  "permission_id" uuid PRIMARY KEY,
  "permission_name" varchar(100) NOT NULL,
  "permission_code" varchar(100) UNIQUE NOT NULL,
  "module_name" varchar(100),
  "description" text
);

CREATE TABLE "admin_user_roles" (
  "id" uuid PRIMARY KEY,
  "admin_id" uuid NOT NULL,
  "role_id" uuid NOT NULL,
  "assigned_at" timestamp
);

CREATE TABLE "role_permissions" (
  "id" uuid PRIMARY KEY,
  "role_id" uuid NOT NULL,
  "permission_id" uuid NOT NULL
);

CREATE UNIQUE INDEX ON "quotations" ("request_id", "partner_id");

CREATE UNIQUE INDEX ON "quotation_revisions" ("quotation_id", "revision_number");

CREATE UNIQUE INDEX ON "admin_user_roles" ("admin_id", "role_id");

CREATE UNIQUE INDEX ON "role_permissions" ("role_id", "permission_id");

ALTER TABLE "admin_user_roles" ADD FOREIGN KEY ("admin_id") REFERENCES "admin_users" ("admin_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "admin_user_roles" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "role_permissions" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "role_permissions" ADD FOREIGN KEY ("permission_id") REFERENCES "permissions" ("permission_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "user_addresses" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_categories" ADD FOREIGN KEY ("parent_category_id") REFERENCES "service_categories" ("category_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "services" ADD FOREIGN KEY ("category_id") REFERENCES "service_categories" ("category_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_requirement_fields" ADD FOREIGN KEY ("service_id") REFERENCES "services" ("service_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_services" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_services" ADD FOREIGN KEY ("service_id") REFERENCES "services" ("service_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_service_areas" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_requests" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_requests" ADD FOREIGN KEY ("service_id") REFERENCES "services" ("service_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_requests" ADD FOREIGN KEY ("address_id") REFERENCES "user_addresses" ("address_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "request_field_answers" ADD FOREIGN KEY ("request_id") REFERENCES "service_requests" ("request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "request_field_answers" ADD FOREIGN KEY ("field_id") REFERENCES "service_requirement_fields" ("field_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "request_attachments" ADD FOREIGN KEY ("request_id") REFERENCES "service_requests" ("request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "request_partner_invites" ADD FOREIGN KEY ("request_id") REFERENCES "service_requests" ("request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "request_partner_invites" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "site_visits" ADD FOREIGN KEY ("request_id") REFERENCES "service_requests" ("request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "site_visits" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "quotations" ADD FOREIGN KEY ("request_id") REFERENCES "service_requests" ("request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "quotations" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "quotation_revisions" ADD FOREIGN KEY ("quotation_id") REFERENCES "quotations" ("quotation_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "quotation_items" ADD FOREIGN KEY ("revision_id") REFERENCES "quotation_revisions" ("revision_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "bookings" ADD FOREIGN KEY ("request_id") REFERENCES "service_requests" ("request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "bookings" ADD FOREIGN KEY ("accepted_revision_id") REFERENCES "quotation_revisions" ("revision_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "booking_status_history" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "projects" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "project_milestones" ADD FOREIGN KEY ("project_id") REFERENCES "projects" ("project_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "work_orders" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "work_orders" ADD FOREIGN KEY ("project_id") REFERENCES "projects" ("project_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "work_orders" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "work_updates" ADD FOREIGN KEY ("work_order_id") REFERENCES "work_orders" ("work_order_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "work_update_attachments" ADD FOREIGN KEY ("update_id") REFERENCES "work_updates" ("update_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("milestone_id") REFERENCES "project_milestones" ("milestone_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_transactions" ADD FOREIGN KEY ("payment_id") REFERENCES "payments" ("payment_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "refunds" ADD FOREIGN KEY ("transaction_id") REFERENCES "payment_transactions" ("transaction_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "invoices" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "invoice_items" ADD FOREIGN KEY ("invoice_id") REFERENCES "invoices" ("invoice_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "receipts" ADD FOREIGN KEY ("transaction_id") REFERENCES "payment_transactions" ("transaction_id") DEFERRABLE INITIALLY IMMEDIATE;
