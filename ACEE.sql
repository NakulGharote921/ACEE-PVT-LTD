CREATE TABLE "users" (
  "user_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "full_name" varchar(150) NOT NULL,
  "email" varchar(255) UNIQUE,
  "mobile" varchar(20) UNIQUE,
  "password_hash" text,
  "account_status" varchar(30) NOT NULL,
  "email_verified_at" timestamptz,
  "mobile_verified_at" timestamptz,
  "last_login_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "roles" (
  "role_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "role_code" varchar(60) UNIQUE NOT NULL,
  "role_name" varchar(100) NOT NULL,
  "role_scope" varchar(30) NOT NULL,
  "description" text,
  "is_system_role" boolean NOT NULL DEFAULT false,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "permissions" (
  "permission_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "permission_code" varchar(100) UNIQUE NOT NULL,
  "module_name" varchar(80) NOT NULL,
  "action_name" varchar(60) NOT NULL,
  "description" text,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "user_roles" (
  "user_role_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "role_id" uuid NOT NULL,
  "assigned_by_user_id" uuid,
  "assigned_at" timestamptz NOT NULL DEFAULT (now()),
  "valid_until" timestamptz
);

CREATE TABLE "role_permissions" (
  "role_permission_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "role_id" uuid NOT NULL,
  "permission_id" uuid NOT NULL,
  "granted_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "customers" (
  "customer_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "user_id" uuid UNIQUE NOT NULL,
  "acee_id" varchar(40) UNIQUE,
  "customer_status" varchar(30) NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "customer_addresses" (
  "customer_address_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "customer_id" uuid NOT NULL,
  "address_label" varchar(80),
  "address_type" varchar(30) NOT NULL,
  "address_line_1" varchar(255) NOT NULL,
  "address_line_2" varchar(255),
  "locality" varchar(120),
  "city" varchar(100) NOT NULL,
  "district" varchar(100),
  "state" varchar(100) NOT NULL,
  "postal_code" varchar(15) NOT NULL,
  "country_code" char(2) NOT NULL DEFAULT 'IN',
  "latitude" numeric(10,7),
  "longitude" numeric(10,7),
  "is_default" boolean NOT NULL DEFAULT false,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "partners" (
  "partner_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "user_id" uuid UNIQUE NOT NULL,
  "acee_partner_id" varchar(40) UNIQUE,
  "legal_name" varchar(180) NOT NULL,
  "display_name" varchar(150),
  "partner_type" varchar(40) NOT NULL,
  "gstin" varchar(20) UNIQUE,
  "pan_number" varchar(10) UNIQUE,
  "onboarding_status" varchar(30) NOT NULL,
  "account_status" varchar(30) NOT NULL,
  "approved_by_user_id" uuid,
  "approved_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "partner_documents" (
  "partner_document_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "partner_id" uuid NOT NULL,
  "document_type" varchar(60) NOT NULL,
  "document_number" varchar(100),
  "storage_provider" varchar(40) NOT NULL,
  "storage_bucket" varchar(120) NOT NULL,
  "storage_object_key" varchar(500) NOT NULL,
  "original_file_name" varchar(255),
  "mime_type" varchar(120),
  "file_size_bytes" bigint,
  "checksum_sha256" varchar(64),
  "verification_status" varchar(30) NOT NULL,
  "issued_on" date,
  "expires_on" date,
  "verified_by_user_id" uuid,
  "verified_at" timestamptz,
  "rejection_reason" text,
  "uploaded_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "partner_services" (
  "partner_service_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "partner_id" uuid NOT NULL,
  "service_id" uuid NOT NULL,
  "approval_status" varchar(30) NOT NULL,
  "approved_by_user_id" uuid,
  "approved_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "partner_service_areas" (
  "partner_service_area_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "partner_id" uuid NOT NULL,
  "country_code" char(2) NOT NULL DEFAULT 'IN',
  "state" varchar(100) NOT NULL,
  "district" varchar(100),
  "city" varchar(100),
  "postal_code" varchar(15),
  "area_name" varchar(150),
  "is_active" boolean NOT NULL DEFAULT true,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "service_categories" (
  "service_category_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "parent_category_id" uuid,
  "category_code" varchar(60) UNIQUE NOT NULL,
  "category_name" varchar(120) NOT NULL,
  "description" text,
  "image_object_key" varchar(500),
  "display_order" integer NOT NULL DEFAULT 0,
  "is_active" boolean NOT NULL DEFAULT true,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "services" (
  "service_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "service_category_id" uuid NOT NULL,
  "service_code" varchar(60) UNIQUE NOT NULL,
  "service_name" varchar(150) NOT NULL,
  "description" text,
  "default_unit" varchar(40),
  "is_active" boolean NOT NULL DEFAULT true,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "service_requirement_fields" (
  "requirement_field_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "service_id" uuid NOT NULL,
  "field_key" varchar(80) NOT NULL,
  "field_label" varchar(150) NOT NULL,
  "field_type" varchar(30) NOT NULL,
  "is_required" boolean NOT NULL DEFAULT false,
  "options_json" jsonb,
  "validation_json" jsonb,
  "display_order" integer NOT NULL DEFAULT 0,
  "is_active" boolean NOT NULL DEFAULT true
);

CREATE TABLE "service_requests" (
  "service_request_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "request_number" varchar(40) UNIQUE NOT NULL,
  "customer_id" uuid NOT NULL,
  "service_id" uuid NOT NULL,
  "customer_address_id" uuid NOT NULL,
  "request_description" text,
  "request_status" varchar(30) NOT NULL,
  "priority" varchar(20) NOT NULL DEFAULT 'NORMAL',
  "request_source" varchar(30) NOT NULL,
  "preferred_visit_at" timestamptz,
  "created_by_user_id" uuid NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "service_request_field_values" (
  "request_field_value_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "service_request_id" uuid NOT NULL,
  "requirement_field_id" uuid NOT NULL,
  "value_json" jsonb NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "request_attachments" (
  "request_attachment_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "service_request_id" uuid NOT NULL,
  "uploaded_by_user_id" uuid NOT NULL,
  "file_category" varchar(40) NOT NULL,
  "storage_provider" varchar(40) NOT NULL,
  "storage_bucket" varchar(120) NOT NULL,
  "storage_object_key" varchar(500) NOT NULL,
  "original_file_name" varchar(255),
  "mime_type" varchar(120),
  "file_size_bytes" bigint,
  "checksum_sha256" varchar(64),
  "uploaded_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "request_partner_invites" (
  "request_partner_invite_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "service_request_id" uuid NOT NULL,
  "partner_id" uuid NOT NULL,
  "invited_by_user_id" uuid NOT NULL,
  "invite_status" varchar(30) NOT NULL,
  "invited_at" timestamptz NOT NULL DEFAULT (now()),
  "responded_at" timestamptz,
  "response_note" text
);

CREATE TABLE "site_visits" (
  "site_visit_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "service_request_id" uuid NOT NULL,
  "partner_id" uuid NOT NULL,
  "scheduled_by_user_id" uuid NOT NULL,
  "scheduled_at" timestamptz NOT NULL,
  "visit_status" varchar(30) NOT NULL,
  "actual_visit_at" timestamptz,
  "visit_notes" text,
  "customer_feedback" text,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "quotations" (
  "quotation_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "quotation_number" varchar(40) UNIQUE NOT NULL,
  "service_request_id" uuid NOT NULL,
  "partner_id" uuid NOT NULL,
  "quotation_status" varchar(30) NOT NULL,
  "created_by_user_id" uuid NOT NULL,
  "submitted_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "quotation_revisions" (
  "quotation_revision_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "quotation_id" uuid NOT NULL,
  "revision_number" integer NOT NULL,
  "revision_status" varchar(30) NOT NULL,
  "currency_code" char(3) NOT NULL,
  "subtotal_amount" numeric(14,2) NOT NULL,
  "discount_amount" numeric(14,2) NOT NULL DEFAULT 0,
  "tax_amount" numeric(14,2) NOT NULL DEFAULT 0,
  "total_amount" numeric(14,2) NOT NULL,
  "valid_until" timestamptz,
  "terms_and_conditions" text,
  "created_by_user_id" uuid NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "quotation_items" (
  "quotation_item_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "quotation_revision_id" uuid NOT NULL,
  "item_description" varchar(255) NOT NULL,
  "quantity" numeric(12,3) NOT NULL,
  "unit" varchar(40),
  "unit_price" numeric(14,2) NOT NULL,
  "tax_rate_percent" numeric(5,2) NOT NULL DEFAULT 0,
  "line_total" numeric(14,2) NOT NULL,
  "display_order" integer NOT NULL DEFAULT 0
);

CREATE TABLE "bookings" (
  "booking_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "booking_number" varchar(40) UNIQUE NOT NULL,
  "service_request_id" uuid UNIQUE NOT NULL,
  "quotation_revision_id" uuid UNIQUE NOT NULL,
  "booking_status" varchar(30) NOT NULL,
  "confirmed_at" timestamptz,
  "scheduled_start_at" timestamptz,
  "scheduled_end_at" timestamptz,
  "created_by_user_id" uuid NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "projects" (
  "project_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "project_number" varchar(40) UNIQUE NOT NULL,
  "booking_id" uuid UNIQUE NOT NULL,
  "project_name" varchar(180) NOT NULL,
  "project_status" varchar(30) NOT NULL,
  "planned_start_at" timestamptz,
  "planned_end_at" timestamptz,
  "actual_start_at" timestamptz,
  "actual_end_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "project_milestones" (
  "project_milestone_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "project_id" uuid NOT NULL,
  "milestone_name" varchar(150) NOT NULL,
  "description" text,
  "milestone_status" varchar(30) NOT NULL,
  "planned_due_at" timestamptz,
  "completed_at" timestamptz,
  "display_order" integer NOT NULL DEFAULT 0,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "work_orders" (
  "work_order_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "work_order_number" varchar(40) UNIQUE NOT NULL,
  "project_id" uuid NOT NULL,
  "partner_id" uuid NOT NULL,
  "work_description" text NOT NULL,
  "work_order_status" varchar(30) NOT NULL,
  "assigned_at" timestamptz,
  "started_at" timestamptz,
  "completed_at" timestamptz,
  "created_by_user_id" uuid NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "job_status_history" (
  "job_status_history_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "project_id" uuid,
  "work_order_id" uuid,
  "previous_status" varchar(30),
  "new_status" varchar(30) NOT NULL,
  "changed_by_user_id" uuid,
  "change_note" text,
  "changed_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "conversations" (
  "conversation_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "created_by_user_id" uuid NOT NULL,
  "service_request_id" uuid,
  "booking_id" uuid,
  "support_ticket_id" uuid,
  "subject" varchar(180),
  "conversation_status" varchar(30) NOT NULL DEFAULT 'OPEN',
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "conversation_participants" (
  "conversation_participant_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "conversation_id" uuid NOT NULL,
  "user_id" uuid NOT NULL,
  "participant_role" varchar(30) NOT NULL,
  "joined_at" timestamptz NOT NULL DEFAULT (now()),
  "last_read_at" timestamptz,
  "is_active" boolean NOT NULL DEFAULT true
);

CREATE TABLE "messages" (
  "message_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "conversation_id" uuid NOT NULL,
  "sender_user_id" uuid NOT NULL,
  "message_type" varchar(30) NOT NULL DEFAULT 'TEXT',
  "message_body" text,
  "attachment_object_key" varchar(500),
  "sent_at" timestamptz NOT NULL DEFAULT (now()),
  "edited_at" timestamptz,
  "deleted_at" timestamptz
);

CREATE TABLE "notifications" (
  "notification_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "notification_type" varchar(60) NOT NULL,
  "title" varchar(180) NOT NULL,
  "body" text,
  "payload_json" jsonb,
  "delivery_status" varchar(30) NOT NULL,
  "read_at" timestamptz,
  "delivered_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "notification_preferences" (
  "notification_preference_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "user_id" uuid NOT NULL,
  "event_key" varchar(80) NOT NULL,
  "channel" varchar(20) NOT NULL,
  "is_enabled" boolean NOT NULL DEFAULT true,
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "invoices" (
  "invoice_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "invoice_number" varchar(40) UNIQUE NOT NULL,
  "booking_id" uuid NOT NULL,
  "invoice_status" varchar(30) NOT NULL,
  "currency_code" char(3) NOT NULL,
  "subtotal_amount" numeric(14,2) NOT NULL,
  "discount_amount" numeric(14,2) NOT NULL DEFAULT 0,
  "tax_amount" numeric(14,2) NOT NULL DEFAULT 0,
  "total_amount" numeric(14,2) NOT NULL,
  "issued_at" timestamptz,
  "due_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "invoice_items" (
  "invoice_item_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "invoice_id" uuid NOT NULL,
  "item_description" varchar(255) NOT NULL,
  "quantity" numeric(12,3) NOT NULL,
  "unit" varchar(40),
  "unit_price" numeric(14,2) NOT NULL,
  "tax_rate_percent" numeric(5,2) NOT NULL DEFAULT 0,
  "line_total" numeric(14,2) NOT NULL,
  "display_order" integer NOT NULL DEFAULT 0
);

CREATE TABLE "payments" (
  "payment_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "payment_number" varchar(40) UNIQUE NOT NULL,
  "invoice_id" uuid NOT NULL,
  "payer_user_id" uuid NOT NULL,
  "amount" numeric(14,2) NOT NULL,
  "currency_code" char(3) NOT NULL,
  "payment_status" varchar(30) NOT NULL,
  "payment_method" varchar(30),
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "payment_transactions" (
  "payment_transaction_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "payment_id" uuid NOT NULL,
  "gateway_name" varchar(60) NOT NULL,
  "gateway_order_id" varchar(120),
  "gateway_transaction_id" varchar(120),
  "gateway_event_id" varchar(150) UNIQUE,
  "transaction_type" varchar(20) NOT NULL,
  "transaction_status" varchar(30) NOT NULL,
  "amount" numeric(14,2) NOT NULL,
  "currency_code" char(3) NOT NULL,
  "idempotency_key" varchar(120) UNIQUE NOT NULL,
  "request_payload_json" jsonb,
  "response_payload_json" jsonb,
  "processed_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "refunds" (
  "refund_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "payment_id" uuid NOT NULL,
  "original_payment_transaction_id" uuid NOT NULL,
  "refund_payment_transaction_id" uuid UNIQUE,
  "refund_number" varchar(40) UNIQUE NOT NULL,
  "amount" numeric(14,2) NOT NULL,
  "currency_code" char(3) NOT NULL,
  "refund_status" varchar(30) NOT NULL,
  "reason" text,
  "requested_by_user_id" uuid NOT NULL,
  "processed_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "receipts" (
  "receipt_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "payment_transaction_id" uuid UNIQUE NOT NULL,
  "receipt_number" varchar(40) UNIQUE NOT NULL,
  "storage_object_key" varchar(500),
  "issued_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "partner_payouts" (
  "partner_payout_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "partner_id" uuid NOT NULL,
  "payout_number" varchar(40) UNIQUE NOT NULL,
  "period_start" date,
  "period_end" date,
  "total_gross_amount" numeric(14,2) NOT NULL,
  "total_commission_amount" numeric(14,2) NOT NULL,
  "total_payable_amount" numeric(14,2) NOT NULL,
  "currency_code" char(3) NOT NULL,
  "payout_status" varchar(30) NOT NULL,
  "bank_reference" varchar(120),
  "approved_by_user_id" uuid,
  "approved_at" timestamptz,
  "paid_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "payout_items" (
  "payout_item_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "partner_payout_id" uuid NOT NULL,
  "booking_id" uuid NOT NULL,
  "gross_amount" numeric(14,2) NOT NULL,
  "commission_amount" numeric(14,2) NOT NULL,
  "adjustment_amount" numeric(14,2) NOT NULL DEFAULT 0,
  "payable_amount" numeric(14,2) NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "reviews" (
  "review_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "booking_id" uuid NOT NULL,
  "customer_id" uuid NOT NULL,
  "rating" smallint NOT NULL,
  "review_title" varchar(150),
  "review_text" text,
  "moderation_status" varchar(30) NOT NULL DEFAULT 'PENDING',
  "moderated_by_user_id" uuid,
  "moderated_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "support_tickets" (
  "support_ticket_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "ticket_number" varchar(40) UNIQUE NOT NULL,
  "customer_id" uuid NOT NULL,
  "service_request_id" uuid,
  "booking_id" uuid,
  "subject" varchar(180) NOT NULL,
  "category" varchar(60) NOT NULL,
  "priority" varchar(20) NOT NULL DEFAULT 'NORMAL',
  "ticket_status" varchar(30) NOT NULL,
  "assigned_to_user_id" uuid,
  "opened_at" timestamptz NOT NULL DEFAULT (now()),
  "resolved_at" timestamptz,
  "closed_at" timestamptz
);

CREATE TABLE "ticket_messages" (
  "ticket_message_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "support_ticket_id" uuid NOT NULL,
  "sender_user_id" uuid NOT NULL,
  "message_body" text NOT NULL,
  "attachment_object_key" varchar(500),
  "is_internal_note" boolean NOT NULL DEFAULT false,
  "sent_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "crm_tasks" (
  "crm_task_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "task_title" varchar(180) NOT NULL,
  "task_description" text,
  "task_type" varchar(50) NOT NULL,
  "task_status" varchar(30) NOT NULL,
  "priority" varchar(20) NOT NULL DEFAULT 'NORMAL',
  "assigned_to_user_id" uuid,
  "created_by_user_id" uuid NOT NULL,
  "related_customer_id" uuid,
  "related_partner_id" uuid,
  "related_service_request_id" uuid,
  "related_booking_id" uuid,
  "due_at" timestamptz,
  "completed_at" timestamptz,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "crm_notes" (
  "crm_note_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "crm_task_id" uuid NOT NULL,
  "author_user_id" uuid NOT NULL,
  "note_body" text NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "follow_ups" (
  "follow_up_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "crm_task_id" uuid NOT NULL,
  "scheduled_at" timestamptz NOT NULL,
  "follow_up_status" varchar(30) NOT NULL,
  "outcome" text,
  "completed_at" timestamptz,
  "created_by_user_id" uuid NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "content_pages" (
  "content_page_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "page_slug" varchar(160) UNIQUE NOT NULL,
  "page_title" varchar(180) NOT NULL,
  "page_body" text NOT NULL,
  "page_status" varchar(30) NOT NULL,
  "published_at" timestamptz,
  "created_by_user_id" uuid NOT NULL,
  "updated_by_user_id" uuid,
  "created_at" timestamptz NOT NULL DEFAULT (now()),
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "banners" (
  "banner_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "banner_title" varchar(150) NOT NULL,
  "image_object_key" varchar(500) NOT NULL,
  "target_url" varchar(500),
  "display_location" varchar(60) NOT NULL,
  "display_order" integer NOT NULL DEFAULT 0,
  "starts_at" timestamptz,
  "ends_at" timestamptz,
  "is_active" boolean NOT NULL DEFAULT true,
  "created_by_user_id" uuid NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "faqs" (
  "faq_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "question" varchar(500) NOT NULL,
  "answer" text NOT NULL,
  "category" varchar(100),
  "display_order" integer NOT NULL DEFAULT 0,
  "is_published" boolean NOT NULL DEFAULT false,
  "created_by_user_id" uuid NOT NULL,
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "audit_logs" (
  "audit_log_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "actor_user_id" uuid,
  "action_code" varchar(100) NOT NULL,
  "entity_type" varchar(80) NOT NULL,
  "entity_id" uuid,
  "before_json" jsonb,
  "after_json" jsonb,
  "request_id" varchar(100),
  "ip_address" inet,
  "user_agent" text,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "system_settings" (
  "system_setting_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "setting_key" varchar(120) UNIQUE NOT NULL,
  "setting_value_json" jsonb NOT NULL,
  "description" text,
  "updated_by_user_id" uuid,
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "feature_flags" (
  "feature_flag_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "flag_key" varchar(120) UNIQUE NOT NULL,
  "description" text,
  "is_enabled" boolean NOT NULL DEFAULT false,
  "rollout_percentage" numeric(5,2) NOT NULL DEFAULT 0,
  "config_json" jsonb,
  "starts_at" timestamptz,
  "ends_at" timestamptz,
  "updated_by_user_id" uuid,
  "updated_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE TABLE "idempotency_keys" (
  "idempotency_record_id" uuid PRIMARY KEY NOT NULL DEFAULT (gen_random_uuid()),
  "scope_name" varchar(100) NOT NULL,
  "idempotency_key" varchar(120) NOT NULL,
  "user_id" uuid,
  "request_hash" varchar(64) NOT NULL,
  "response_status" integer,
  "response_body_json" jsonb,
  "expires_at" timestamptz NOT NULL,
  "created_at" timestamptz NOT NULL DEFAULT (now())
);

CREATE INDEX ON "users" ("account_status");

CREATE UNIQUE INDEX ON "user_roles" ("user_id", "role_id");

CREATE INDEX ON "user_roles" ("role_id");

CREATE INDEX ON "user_roles" ("assigned_by_user_id");

CREATE UNIQUE INDEX ON "role_permissions" ("role_id", "permission_id");

CREATE INDEX ON "role_permissions" ("permission_id");

CREATE INDEX ON "customer_addresses" ("customer_id");

CREATE INDEX ON "customer_addresses" ("customer_id", "address_type");

CREATE INDEX ON "customer_addresses" ("postal_code");

CREATE UNIQUE INDEX ON "customer_addresses" ("customer_address_id", "customer_id");

CREATE INDEX ON "partners" ("onboarding_status");

CREATE INDEX ON "partners" ("account_status");

CREATE INDEX ON "partners" ("approved_by_user_id");

CREATE INDEX ON "partner_documents" ("partner_id");

CREATE INDEX ON "partner_documents" ("partner_id", "document_type");

CREATE INDEX ON "partner_documents" ("expires_on");

CREATE INDEX ON "partner_documents" ("verification_status");

CREATE INDEX ON "partner_documents" ("verified_by_user_id");

CREATE UNIQUE INDEX ON "partner_services" ("partner_id", "service_id");

CREATE INDEX ON "partner_services" ("service_id", "approval_status");

CREATE INDEX ON "partner_services" ("approved_by_user_id");

CREATE INDEX ON "partner_service_areas" ("partner_id", "postal_code");

CREATE INDEX ON "partner_service_areas" ("state", "city", "postal_code");

CREATE INDEX ON "partner_service_areas" ("partner_id", "is_active");

CREATE INDEX ON "service_categories" ("parent_category_id");

CREATE INDEX ON "service_categories" ("is_active", "display_order");

CREATE INDEX ON "services" ("service_category_id");

CREATE INDEX ON "services" ("is_active");

CREATE UNIQUE INDEX ON "service_requirement_fields" ("service_id", "field_key");

CREATE INDEX ON "service_requirement_fields" ("service_id", "is_active", "display_order");

CREATE INDEX ON "service_requests" ("customer_id", "created_at");

CREATE INDEX ON "service_requests" ("service_id", "request_status");

CREATE INDEX ON "service_requests" ("customer_address_id");

CREATE INDEX ON "service_requests" ("request_status", "created_at");

CREATE INDEX ON "service_requests" ("created_by_user_id");

CREATE UNIQUE INDEX ON "service_request_field_values" ("service_request_id", "requirement_field_id");

CREATE INDEX ON "service_request_field_values" ("requirement_field_id");

CREATE INDEX ON "request_attachments" ("service_request_id");

CREATE INDEX ON "request_attachments" ("uploaded_by_user_id");

CREATE UNIQUE INDEX ON "request_partner_invites" ("service_request_id", "partner_id");

CREATE INDEX ON "request_partner_invites" ("partner_id", "invite_status", "invited_at");

CREATE INDEX ON "request_partner_invites" ("invited_by_user_id");

CREATE INDEX ON "site_visits" ("service_request_id", "scheduled_at");

CREATE INDEX ON "site_visits" ("partner_id", "scheduled_at");

CREATE INDEX ON "site_visits" ("visit_status", "scheduled_at");

CREATE UNIQUE INDEX ON "quotations" ("service_request_id", "partner_id");

CREATE INDEX ON "quotations" ("partner_id", "quotation_status");

CREATE INDEX ON "quotations" ("service_request_id", "quotation_status");

CREATE INDEX ON "quotations" ("created_by_user_id");

CREATE UNIQUE INDEX ON "quotation_revisions" ("quotation_id", "revision_number");

CREATE INDEX ON "quotation_revisions" ("revision_status");

CREATE INDEX ON "quotation_revisions" ("created_by_user_id");

CREATE INDEX ON "quotation_items" ("quotation_revision_id");

CREATE INDEX ON "bookings" ("booking_status", "scheduled_start_at");

CREATE INDEX ON "bookings" ("created_by_user_id");

CREATE INDEX ON "bookings" ("service_request_id");

CREATE INDEX ON "projects" ("project_status");

CREATE INDEX ON "project_milestones" ("project_id", "display_order");

CREATE INDEX ON "project_milestones" ("project_id", "milestone_status");

CREATE INDEX ON "work_orders" ("project_id");

CREATE INDEX ON "work_orders" ("partner_id", "work_order_status");

CREATE INDEX ON "work_orders" ("created_by_user_id");

CREATE INDEX ON "job_status_history" ("project_id", "changed_at");

CREATE INDEX ON "job_status_history" ("work_order_id", "changed_at");

CREATE INDEX ON "job_status_history" ("changed_by_user_id", "changed_at");

CREATE INDEX ON "conversations" ("service_request_id");

CREATE INDEX ON "conversations" ("booking_id");

CREATE INDEX ON "conversations" ("support_ticket_id");

CREATE INDEX ON "conversations" ("created_by_user_id");

CREATE UNIQUE INDEX ON "conversation_participants" ("conversation_id", "user_id");

CREATE INDEX ON "conversation_participants" ("user_id", "is_active");

CREATE INDEX ON "messages" ("conversation_id", "sent_at");

CREATE INDEX ON "messages" ("sender_user_id", "sent_at");

CREATE INDEX ON "notifications" ("user_id", "created_at");

CREATE INDEX ON "notifications" ("user_id", "delivery_status");

CREATE UNIQUE INDEX ON "notification_preferences" ("user_id", "event_key", "channel");

CREATE INDEX ON "invoices" ("booking_id");

CREATE INDEX ON "invoices" ("invoice_status", "due_at");

CREATE INDEX ON "invoice_items" ("invoice_id");

CREATE INDEX ON "payments" ("invoice_id", "created_at");

CREATE INDEX ON "payments" ("payer_user_id", "created_at");

CREATE INDEX ON "payments" ("payment_status");

CREATE INDEX ON "payment_transactions" ("payment_id", "created_at");

CREATE INDEX ON "payment_transactions" ("gateway_name", "gateway_transaction_id");

CREATE INDEX ON "payment_transactions" ("transaction_status", "created_at");

CREATE INDEX ON "refunds" ("payment_id", "created_at");

CREATE INDEX ON "refunds" ("refund_status");

CREATE INDEX ON "partner_payouts" ("partner_id", "created_at");

CREATE INDEX ON "partner_payouts" ("payout_status");

CREATE INDEX ON "partner_payouts" ("approved_by_user_id");

CREATE UNIQUE INDEX ON "payout_items" ("partner_payout_id", "booking_id");

CREATE INDEX ON "payout_items" ("booking_id");

CREATE UNIQUE INDEX ON "reviews" ("booking_id", "customer_id");

CREATE INDEX ON "reviews" ("moderation_status", "created_at");

CREATE INDEX ON "reviews" ("moderated_by_user_id");

CREATE INDEX ON "support_tickets" ("customer_id", "opened_at");

CREATE INDEX ON "support_tickets" ("assigned_to_user_id", "ticket_status");

CREATE INDEX ON "support_tickets" ("ticket_status", "priority");

CREATE INDEX ON "support_tickets" ("service_request_id");

CREATE INDEX ON "support_tickets" ("booking_id");

CREATE INDEX ON "ticket_messages" ("support_ticket_id", "sent_at");

CREATE INDEX ON "ticket_messages" ("sender_user_id", "sent_at");

CREATE INDEX ON "crm_tasks" ("assigned_to_user_id", "task_status", "due_at");

CREATE INDEX ON "crm_tasks" ("related_customer_id");

CREATE INDEX ON "crm_tasks" ("related_partner_id");

CREATE INDEX ON "crm_tasks" ("related_service_request_id");

CREATE INDEX ON "crm_tasks" ("related_booking_id");

CREATE INDEX ON "crm_notes" ("crm_task_id", "created_at");

CREATE INDEX ON "follow_ups" ("crm_task_id", "scheduled_at");

CREATE INDEX ON "follow_ups" ("follow_up_status", "scheduled_at");

CREATE INDEX ON "content_pages" ("page_status", "published_at");

CREATE INDEX ON "content_pages" ("created_by_user_id");

CREATE INDEX ON "content_pages" ("updated_by_user_id");

CREATE INDEX ON "banners" ("display_location", "is_active", "display_order");

CREATE INDEX ON "banners" ("starts_at", "ends_at");

CREATE INDEX ON "banners" ("created_by_user_id");

CREATE INDEX ON "faqs" ("is_published", "display_order");

CREATE INDEX ON "faqs" ("category");

CREATE INDEX ON "faqs" ("created_by_user_id");

CREATE INDEX ON "audit_logs" ("actor_user_id", "created_at");

CREATE INDEX ON "audit_logs" ("entity_type", "entity_id", "created_at");

CREATE INDEX ON "audit_logs" ("action_code", "created_at");

CREATE INDEX ON "system_settings" ("updated_by_user_id");

CREATE INDEX ON "feature_flags" ("is_enabled", "starts_at", "ends_at");

CREATE INDEX ON "feature_flags" ("updated_by_user_id");

CREATE UNIQUE INDEX ON "idempotency_keys" ("scope_name", "idempotency_key");

CREATE INDEX ON "idempotency_keys" ("user_id", "created_at");

CREATE INDEX ON "idempotency_keys" ("expires_at");

COMMENT ON COLUMN "users"."account_status" IS 'PENDING, ACTIVE, LOCKED, SUSPENDED, CLOSED';

COMMENT ON COLUMN "roles"."role_scope" IS 'PLATFORM, CUSTOMER, PARTNER';

COMMENT ON COLUMN "customers"."acee_id" IS 'Unique external ACEE customer identifier; not the primary key';

COMMENT ON COLUMN "customers"."customer_status" IS 'ACTIVE, INACTIVE, BLOCKED';

COMMENT ON COLUMN "customer_addresses"."address_type" IS 'PROPERTY, BILLING, COMMUNICATION, OTHER';

COMMENT ON COLUMN "partners"."acee_partner_id" IS 'Unique external ACEE Partner identifier; not the primary key';

COMMENT ON COLUMN "partners"."partner_type" IS 'INDIVIDUAL, COMPANY, FIRM';

COMMENT ON COLUMN "partners"."onboarding_status" IS 'DRAFT, SUBMITTED, UNDER_REVIEW, APPROVED, REJECTED';

COMMENT ON COLUMN "partners"."account_status" IS 'ACTIVE, INACTIVE, SUSPENDED';

COMMENT ON COLUMN "partner_documents"."storage_object_key" IS 'Private object-storage key; do not store a public unrestricted URL';

COMMENT ON COLUMN "partner_documents"."verification_status" IS 'PENDING, VERIFIED, REJECTED, EXPIRED';

COMMENT ON COLUMN "partner_services"."approval_status" IS 'PENDING, APPROVED, REJECTED, SUSPENDED';

COMMENT ON COLUMN "service_requirement_fields"."field_type" IS 'TEXT, NUMBER, DATE, SELECT, MULTI_SELECT, BOOLEAN, FILE';

COMMENT ON COLUMN "service_requests"."request_status" IS 'DRAFT, SUBMITTED, MATCHING, QUOTATION_PENDING, BOOKED, CANCELLED, CLOSED';

COMMENT ON COLUMN "service_requests"."request_source" IS 'ANDROID_APP, WEB, ADMIN, CALL';

COMMENT ON COLUMN "request_attachments"."file_category" IS 'PHOTO, VIDEO, DOCUMENT, OTHER';

COMMENT ON COLUMN "request_partner_invites"."invite_status" IS 'INVITED, ACCEPTED, DECLINED, EXPIRED, WITHDRAWN';

COMMENT ON COLUMN "site_visits"."visit_status" IS 'SCHEDULED, CONFIRMED, COMPLETED, CANCELLED, MISSED';

COMMENT ON COLUMN "quotations"."quotation_status" IS 'DRAFT, SUBMITTED, ACCEPTED, REJECTED, WITHDRAWN, EXPIRED';

COMMENT ON COLUMN "quotation_revisions"."revision_status" IS 'DRAFT, SUBMITTED, ACCEPTED, REJECTED, SUPERSEDED';

COMMENT ON COLUMN "quotation_revisions"."currency_code" IS 'ISO-4217, for example INR';

COMMENT ON COLUMN "bookings"."booking_status" IS 'PENDING_CONFIRMATION, CONFIRMED, IN_PROGRESS, COMPLETED, CANCELLED';

COMMENT ON COLUMN "projects"."project_status" IS 'PLANNED, ACTIVE, ON_HOLD, COMPLETED, CANCELLED';

COMMENT ON COLUMN "project_milestones"."milestone_status" IS 'PENDING, IN_PROGRESS, COMPLETED, DELAYED, SKIPPED';

COMMENT ON COLUMN "work_orders"."work_order_status" IS 'DRAFT, ISSUED, ACCEPTED, IN_PROGRESS, COMPLETED, CANCELLED';

COMMENT ON TABLE "job_status_history" IS 'Exactly one of project_id or work_order_id must be non-null. Enforce with a CHECK constraint.';

COMMENT ON TABLE "conversations" IS 'At most one context FK should be set. Enforce with a CHECK constraint; all three may be null for a general conversation.';

COMMENT ON COLUMN "conversation_participants"."participant_role" IS 'CUSTOMER, PARTNER, STAFF';

COMMENT ON COLUMN "messages"."message_type" IS 'TEXT, IMAGE, DOCUMENT, SYSTEM';

COMMENT ON COLUMN "notifications"."delivery_status" IS 'QUEUED, SENT, DELIVERED, FAILED, READ';

COMMENT ON COLUMN "notification_preferences"."channel" IS 'PUSH, EMAIL, SMS, WHATSAPP';

COMMENT ON COLUMN "invoices"."invoice_status" IS 'DRAFT, ISSUED, PARTIALLY_PAID, PAID, VOID, OVERDUE';

COMMENT ON COLUMN "payments"."payment_status" IS 'CREATED, PENDING, PARTIALLY_PAID, SUCCEEDED, FAILED, CANCELLED, REFUNDED';

COMMENT ON COLUMN "payments"."payment_method" IS 'UPI, CARD, NETBANKING, WALLET, BANK_TRANSFER, CASH';

COMMENT ON COLUMN "payment_transactions"."transaction_type" IS 'CHARGE, REFUND';

COMMENT ON COLUMN "payment_transactions"."transaction_status" IS 'INITIATED, PENDING, SUCCESS, FAILED';

COMMENT ON COLUMN "refunds"."refund_status" IS 'REQUESTED, PROCESSING, SUCCEEDED, FAILED, REJECTED';

COMMENT ON COLUMN "partner_payouts"."payout_status" IS 'DRAFT, APPROVED, PROCESSING, PAID, FAILED, CANCELLED';

COMMENT ON TABLE "reviews" IS 'Enforce rating between 1 and 5 with a CHECK constraint.';

COMMENT ON COLUMN "reviews"."moderation_status" IS 'PENDING, PUBLISHED, HIDDEN, REJECTED';

COMMENT ON COLUMN "support_tickets"."ticket_status" IS 'OPEN, IN_PROGRESS, WAITING_FOR_CUSTOMER, RESOLVED, CLOSED';

COMMENT ON COLUMN "crm_tasks"."task_status" IS 'OPEN, IN_PROGRESS, COMPLETED, CANCELLED';

COMMENT ON COLUMN "follow_ups"."follow_up_status" IS 'SCHEDULED, COMPLETED, MISSED, CANCELLED';

COMMENT ON COLUMN "content_pages"."page_status" IS 'DRAFT, PUBLISHED, ARCHIVED';

COMMENT ON TABLE "audit_logs" IS 'Append-only. Do not update or soft-delete audit records. entity_id is polymorphic and is not a foreign key.';

COMMENT ON COLUMN "idempotency_keys"."scope_name" IS 'For example: CREATE_SERVICE_REQUEST, ACCEPT_QUOTATION, CAPTURE_PAYMENT';

ALTER TABLE "user_roles" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "user_roles" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "user_roles" ADD FOREIGN KEY ("assigned_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "role_permissions" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "role_permissions" ADD FOREIGN KEY ("permission_id") REFERENCES "permissions" ("permission_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "customers" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "customer_addresses" ADD FOREIGN KEY ("customer_id") REFERENCES "customers" ("customer_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partners" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partners" ADD FOREIGN KEY ("approved_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_documents" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_documents" ADD FOREIGN KEY ("verified_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_services" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_services" ADD FOREIGN KEY ("service_id") REFERENCES "services" ("service_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_services" ADD FOREIGN KEY ("approved_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_service_areas" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_categories" ADD FOREIGN KEY ("parent_category_id") REFERENCES "service_categories" ("service_category_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "services" ADD FOREIGN KEY ("service_category_id") REFERENCES "service_categories" ("service_category_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_requirement_fields" ADD FOREIGN KEY ("service_id") REFERENCES "services" ("service_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_requests" ADD FOREIGN KEY ("customer_id") REFERENCES "customers" ("customer_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_requests" ADD FOREIGN KEY ("service_id") REFERENCES "services" ("service_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_requests" ADD FOREIGN KEY ("customer_address_id", "customer_id") REFERENCES "customer_addresses" ("customer_address_id", "customer_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_requests" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_request_field_values" ADD FOREIGN KEY ("service_request_id") REFERENCES "service_requests" ("service_request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "service_request_field_values" ADD FOREIGN KEY ("requirement_field_id") REFERENCES "service_requirement_fields" ("requirement_field_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "request_attachments" ADD FOREIGN KEY ("service_request_id") REFERENCES "service_requests" ("service_request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "request_attachments" ADD FOREIGN KEY ("uploaded_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "request_partner_invites" ADD FOREIGN KEY ("service_request_id") REFERENCES "service_requests" ("service_request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "request_partner_invites" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "request_partner_invites" ADD FOREIGN KEY ("invited_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "site_visits" ADD FOREIGN KEY ("service_request_id") REFERENCES "service_requests" ("service_request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "site_visits" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "site_visits" ADD FOREIGN KEY ("scheduled_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "quotations" ADD FOREIGN KEY ("service_request_id") REFERENCES "service_requests" ("service_request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "quotations" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "quotations" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "quotation_revisions" ADD FOREIGN KEY ("quotation_id") REFERENCES "quotations" ("quotation_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "quotation_revisions" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "quotation_items" ADD FOREIGN KEY ("quotation_revision_id") REFERENCES "quotation_revisions" ("quotation_revision_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "bookings" ADD FOREIGN KEY ("service_request_id") REFERENCES "service_requests" ("service_request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "bookings" ADD FOREIGN KEY ("quotation_revision_id") REFERENCES "quotation_revisions" ("quotation_revision_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "bookings" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "projects" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "project_milestones" ADD FOREIGN KEY ("project_id") REFERENCES "projects" ("project_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "work_orders" ADD FOREIGN KEY ("project_id") REFERENCES "projects" ("project_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "work_orders" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "work_orders" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "job_status_history" ADD FOREIGN KEY ("project_id") REFERENCES "projects" ("project_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "job_status_history" ADD FOREIGN KEY ("work_order_id") REFERENCES "work_orders" ("work_order_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "job_status_history" ADD FOREIGN KEY ("changed_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "conversations" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "conversations" ADD FOREIGN KEY ("service_request_id") REFERENCES "service_requests" ("service_request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "conversations" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "conversations" ADD FOREIGN KEY ("support_ticket_id") REFERENCES "support_tickets" ("support_ticket_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "conversation_participants" ADD FOREIGN KEY ("conversation_id") REFERENCES "conversations" ("conversation_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "conversation_participants" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "messages" ADD FOREIGN KEY ("conversation_id") REFERENCES "conversations" ("conversation_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "messages" ADD FOREIGN KEY ("sender_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "notifications" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "notification_preferences" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "invoices" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "invoice_items" ADD FOREIGN KEY ("invoice_id") REFERENCES "invoices" ("invoice_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("invoice_id") REFERENCES "invoices" ("invoice_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("payer_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_transactions" ADD FOREIGN KEY ("payment_id") REFERENCES "payments" ("payment_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "refunds" ADD FOREIGN KEY ("payment_id") REFERENCES "payments" ("payment_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "refunds" ADD FOREIGN KEY ("original_payment_transaction_id") REFERENCES "payment_transactions" ("payment_transaction_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "refunds" ADD FOREIGN KEY ("refund_payment_transaction_id") REFERENCES "payment_transactions" ("payment_transaction_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "refunds" ADD FOREIGN KEY ("requested_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "receipts" ADD FOREIGN KEY ("payment_transaction_id") REFERENCES "payment_transactions" ("payment_transaction_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_payouts" ADD FOREIGN KEY ("partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "partner_payouts" ADD FOREIGN KEY ("approved_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payout_items" ADD FOREIGN KEY ("partner_payout_id") REFERENCES "partner_payouts" ("partner_payout_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payout_items" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reviews" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reviews" ADD FOREIGN KEY ("customer_id") REFERENCES "customers" ("customer_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reviews" ADD FOREIGN KEY ("moderated_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "support_tickets" ADD FOREIGN KEY ("customer_id") REFERENCES "customers" ("customer_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "support_tickets" ADD FOREIGN KEY ("service_request_id") REFERENCES "service_requests" ("service_request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "support_tickets" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "support_tickets" ADD FOREIGN KEY ("assigned_to_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "ticket_messages" ADD FOREIGN KEY ("support_ticket_id") REFERENCES "support_tickets" ("support_ticket_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "ticket_messages" ADD FOREIGN KEY ("sender_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "crm_tasks" ADD FOREIGN KEY ("assigned_to_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "crm_tasks" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "crm_tasks" ADD FOREIGN KEY ("related_customer_id") REFERENCES "customers" ("customer_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "crm_tasks" ADD FOREIGN KEY ("related_partner_id") REFERENCES "partners" ("partner_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "crm_tasks" ADD FOREIGN KEY ("related_service_request_id") REFERENCES "service_requests" ("service_request_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "crm_tasks" ADD FOREIGN KEY ("related_booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "crm_notes" ADD FOREIGN KEY ("crm_task_id") REFERENCES "crm_tasks" ("crm_task_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "crm_notes" ADD FOREIGN KEY ("author_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "follow_ups" ADD FOREIGN KEY ("crm_task_id") REFERENCES "crm_tasks" ("crm_task_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "follow_ups" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "content_pages" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "content_pages" ADD FOREIGN KEY ("updated_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "banners" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "faqs" ADD FOREIGN KEY ("created_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "audit_logs" ADD FOREIGN KEY ("actor_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "system_settings" ADD FOREIGN KEY ("updated_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "feature_flags" ADD FOREIGN KEY ("updated_by_user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "idempotency_keys" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;
