PRAGMA foreign_keys=OFF;--> statement-breakpoint
CREATE TABLE `__new_player_update_requests` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`player_id` integer NOT NULL,
	`status` text DEFAULT 'pending' NOT NULL,
	`birth_year` integer,
	`club_id` integer,
	`location_id` integer,
	`cbx_id` integer,
	`fide_id` integer,
	`sex` text,
	`photo_key` text,
	`review_note` text,
	`reviewed_at` text,
	`created_at` text DEFAULT (CURRENT_TIMESTAMP) NOT NULL,
	`updated_at` text DEFAULT (CURRENT_TIMESTAMP) NOT NULL,
	FOREIGN KEY (`player_id`) REFERENCES `players`(`id`) ON UPDATE no action ON DELETE cascade,
	FOREIGN KEY (`club_id`) REFERENCES `clubs`(`id`) ON UPDATE no action ON DELETE set null,
	FOREIGN KEY (`location_id`) REFERENCES `locations`(`id`) ON UPDATE no action ON DELETE set null,
	CONSTRAINT "player_update_requests_status_check" CHECK("__new_player_update_requests"."status" IN ('pending', 'approved', 'rejected')),
	CONSTRAINT "player_update_requests_sex_check" CHECK("__new_player_update_requests"."sex" IS NULL OR "__new_player_update_requests"."sex" IN ('male', 'female'))
);
--> statement-breakpoint
INSERT INTO `__new_player_update_requests`("id", "player_id", "status", "birth_year", "club_id", "location_id", "cbx_id", "fide_id", "sex", "photo_key", "review_note", "reviewed_at", "created_at", "updated_at") SELECT "id", "player_id", "status", "birth_year", "club_id", "location_id", "cbx_id", "fide_id", NULL, "photo_key", "review_note", "reviewed_at", "created_at", "updated_at" FROM `player_update_requests`;--> statement-breakpoint
DROP TABLE `player_update_requests`;--> statement-breakpoint
ALTER TABLE `__new_player_update_requests` RENAME TO `player_update_requests`;--> statement-breakpoint
PRAGMA foreign_keys=ON;--> statement-breakpoint
CREATE INDEX `player_update_requests_status_idx` ON `player_update_requests` (`status`,`created_at`);--> statement-breakpoint
CREATE INDEX `player_update_requests_player_idx` ON `player_update_requests` (`player_id`,`status`);