ALTER TABLE "company" ADD COLUMN "extraction_retry_minutes" smallint;--> statement-breakpoint
ALTER TABLE "company" ADD COLUMN "extraction_retry_attempts" smallint;--> statement-breakpoint
ALTER TABLE "documents" ADD COLUMN "extraction_attempt" smallint;--> statement-breakpoint
ALTER TABLE "documents" ADD COLUMN "extraction_retry_at" timestamp with time zone;--> statement-breakpoint
ALTER TABLE "company" ADD CONSTRAINT "company_extraction_retry" CHECK (("company"."extraction_retry_minutes" is null and "company"."extraction_retry_attempts" is null) or ("company"."extraction_retry_minutes" between 1 and 1440 and "company"."extraction_retry_attempts" between 2 and 10));