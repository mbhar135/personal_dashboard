// ─── Task / Reminder Types ────────────────────────────────────────────────────

export type TaskPriority = "low" | "medium" | "high" | "urgent";
export type TaskStatus = "todo" | "in_progress" | "done" | "archived";

export interface Task {
  id: string;
  title: string;
  description?: string;
  status: TaskStatus;
  priority: TaskPriority;
  due_date?: string; // ISO 8601
  tags: string[];
  created_at: string;
  updated_at: string;
  completed_at?: string;
  is_recurring: boolean;
  recurrence_rule?: string; // e.g. "FREQ=WEEKLY;BYDAY=MO"
}

export type CreateTaskInput = Omit<Task, "id" | "created_at" | "updated_at">;
export type UpdateTaskInput = Partial<CreateTaskInput>;

// ─── Content / Article Types ──────────────────────────────────────────────────

export type ContentType = "article" | "video" | "podcast" | "newsletter" | "other";
export type ReadStatus = "unread" | "reading" | "read" | "archived";
export type ContentCategory =
  | "global_affairs"
  | "technology"
  | "science"
  | "business"
  | "culture"
  | "health"
  | "environment"
  | "other";

export interface ContentItem {
  id: string;
  type: ContentType;
  title: string;
  url: string;
  description?: string;
  thumbnail_url?: string;
  author?: string;
  source?: string; // e.g. "The Atlantic", "Lex Fridman"
  published_at?: string;
  read_status: ReadStatus;
  category: ContentCategory;
  tags: string[];
  notes?: string; // personal notes after reading/watching
  ai_summary?: string;
  estimated_minutes?: number;
  created_at: string;
  updated_at: string;
}

export type CreateContentInput = Omit<ContentItem, "id" | "created_at" | "updated_at">;
export type UpdateContentInput = Partial<CreateContentInput>;

// ─── Feed / RSS Types ─────────────────────────────────────────────────────────

export interface FeedSource {
  id: string;
  name: string;
  url: string; // RSS feed URL
  category: ContentCategory;
  is_active: boolean;
  last_fetched_at?: string;
  created_at: string;
}

// ─── Daily Brief Types ────────────────────────────────────────────────────────

export interface DailyBrief {
  date: string; // YYYY-MM-DD
  tasks_due: Task[];
  tasks_overdue: Task[];
  unread_count: number;
  top_unread: ContentItem[];
}

// ─── UI / Filter Types ────────────────────────────────────────────────────────

export interface TaskFilters {
  status?: TaskStatus[];
  priority?: TaskPriority[];
  tags?: string[];
  due_before?: string;
  due_after?: string;
  search?: string;
}

export interface ContentFilters {
  type?: ContentType[];
  category?: ContentCategory[];
  read_status?: ReadStatus[];
  tags?: string[];
  search?: string;
}

// ─── Supabase DB Row Types (mirrors DB schema) ────────────────────────────────

export interface Database {
  public: {
    Tables: {
      tasks: {
        Row: Task;
        Insert: CreateTaskInput;
        Update: UpdateTaskInput;
      };
      content_items: {
        Row: ContentItem;
        Insert: CreateContentInput;
        Update: UpdateContentInput;
      };
      feed_sources: {
        Row: FeedSource;
        Insert: Omit<FeedSource, "id" | "created_at">;
        Update: Partial<Omit<FeedSource, "id" | "created_at">>;
      };
    };
  };
}
