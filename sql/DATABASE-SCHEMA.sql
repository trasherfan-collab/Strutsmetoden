-- Struktursen: Local SQLite Database Schema
-- All data stays on user's machine

-- Users / Profiles
CREATE TABLE IF NOT EXISTS users (
  user_id TEXT PRIMARY KEY,
  persona TEXT NOT NULL, -- 'leo', 'saga', 'mika'
  name TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  preferences JSON
);

-- Projects (separate context for different goals)
CREATE TABLE IF NOT EXISTS projects (
  project_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  name TEXT NOT NULL,
  type TEXT NOT NULL, -- 'work', 'hobby', 'personal', 'side-gig'
  domain TEXT, -- 'coding', 'strategy', 'creative', 'social', 'family', 'hobby'
  description TEXT,
  status TEXT DEFAULT 'active', -- 'active', 'paused', 'completed'
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Sprints (per project, weekly)
CREATE TABLE IF NOT EXISTS sprints (
  sprint_id TEXT PRIMARY KEY,
  project_id TEXT NOT NULL,
  user_id TEXT NOT NULL,
  mode TEXT DEFAULT 'normal', -- 'normal', 'chaotic', 'recovery', 'crisis'
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  status TEXT DEFAULT 'active', -- 'active', 'completed', 'archived'
  wip_limit INT DEFAULT 1,
  paused BOOLEAN DEFAULT FALSE,
  paused_reason TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (project_id) REFERENCES projects(project_id),
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Tasks
CREATE TABLE IF NOT EXISTS tasks (
  task_id TEXT PRIMARY KEY,
  sprint_id TEXT NOT NULL,
  project_id TEXT NOT NULL,
  user_id TEXT NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  status TEXT DEFAULT 'backlog', -- 'backlog', 'in_progress', 'done', 'blocked'
  energy_level TEXT, -- 'high_focus', 'medium', 'zombie_mode', 'red_day_ok'
  wip_position INT, -- Order in "in progress"
  estimated_minutes INT,
  actual_minutes INT,
  definition_of_done JSON, -- Checklist items
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  started_at TIMESTAMP,
  completed_at TIMESTAMP,
  FOREIGN KEY (sprint_id) REFERENCES sprints(sprint_id),
  FOREIGN KEY (project_id) REFERENCES projects(project_id),
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Subtasks (from decomposition)
CREATE TABLE IF NOT EXISTS subtasks (
  subtask_id TEXT PRIMARY KEY,
  task_id TEXT NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  status TEXT DEFAULT 'backlog',
  sequence_order INT,
  estimated_minutes INT,
  tips TEXT,
  created_at TIMESTAMP,
  FOREIGN KEY (task_id) REFERENCES tasks(task_id)
);

-- Energy Tracking
CREATE TABLE IF NOT EXISTS energy_logs (
  log_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  date DATE NOT NULL,
  level TEXT NOT NULL, -- 'red', 'yellow', 'green'
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Observations Log (for Saga personality)
CREATE TABLE IF NOT EXISTS observations (
  observation_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  project_id TEXT,
  content TEXT NOT NULL,
  urgency TEXT, -- 'low', 'medium', 'high'
  status TEXT DEFAULT 'open', -- 'open', 'addressed', 'archived'
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  addressed_at TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

-- Chat History (per project)
CREATE TABLE IF NOT EXISTS chat_messages (
  message_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  project_id TEXT,
  thread_id TEXT,
  sender TEXT NOT NULL, -- 'user' or 'struktursen'
  sender_name TEXT,
  content TEXT NOT NULL,
  tokens_used INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

-- Chat Threads (auto-splits at 100 messages)
CREATE TABLE IF NOT EXISTS chat_threads (
  thread_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  project_id TEXT,
  status TEXT DEFAULT 'active', -- 'active', 'archived'
  message_count INT DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  archived_at TIMESTAMP,
  summary TEXT, -- Summary of archived thread
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

-- Weekly Summaries
CREATE TABLE IF NOT EXISTS weekly_summaries (
  summary_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  project_id TEXT,
  week_start DATE NOT NULL,
  week_end DATE NOT NULL,
  summary TEXT NOT NULL,
  achievements TEXT, -- JSON array as string
  challenges TEXT, -- JSON array as string
  patterns_noticed TEXT,
  next_week_suggestions TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

-- Pattern Memory (long-term learnings)
CREATE TABLE IF NOT EXISTS pattern_memory (
  pattern_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  pattern_text TEXT NOT NULL,
  category TEXT, -- 'motivation', 'challenge', 'energy', 'communication', 'work_style'
  confidence INT, -- 1-5 scale
  discovered_date DATE,
  last_confirmed_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Questionnaire Responses
CREATE TABLE IF NOT EXISTS questionnaire_responses (
  response_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  question_id TEXT NOT NULL,
  question_text TEXT,
  answer TEXT NOT NULL,
  confidence INT, -- 1-5: how sure are they
  category TEXT, -- 'motivation', 'challenges', 'communication', 'work_patterns', 'learning_style'
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Achievements / Badges
CREATE TABLE IF NOT EXISTS achievements (
  achievement_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  badge_name TEXT NOT NULL,
  badge_type TEXT, -- 'completion', 'streak', 'milestone', 'special'
  description TEXT,
  xp_earned INT DEFAULT 0,
  shareable BOOLEAN DEFAULT FALSE,
  share_count INT DEFAULT 0,
  unlocked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Multi-user Projects (Collaboration)
CREATE TABLE IF NOT EXISTS project_members (
  member_id TEXT PRIMARY KEY,
  project_id TEXT NOT NULL,
  user_id TEXT,
  email TEXT,
  name TEXT,
  role TEXT DEFAULT 'editor', -- 'owner', 'editor', 'commenter', 'viewer'
  invited_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  accepted_at TIMESTAMP,
  FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

-- Shared Messages (multi-user chat)
CREATE TABLE IF NOT EXISTS shared_messages (
  message_id TEXT PRIMARY KEY,
  project_id TEXT NOT NULL,
  thread_id TEXT,
  sender_id TEXT,
  sender_name TEXT,
  sender_email TEXT,
  content TEXT NOT NULL,
  message_type TEXT DEFAULT 'text', -- 'text', 'action', 'decision'
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

-- App Events (for analytics/debugging)
CREATE TABLE IF NOT EXISTS app_events (
  event_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  event_type TEXT NOT NULL, -- 'task_created', 'task_completed', 'chat_sent', 'energy_logged'
  project_id TEXT,
  details TEXT, -- JSON as string
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- User Preferences
CREATE TABLE IF NOT EXISTS user_preferences (
  pref_id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL UNIQUE,
  dark_mode BOOLEAN DEFAULT TRUE,
  notification_sound BOOLEAN DEFAULT TRUE,
  show_tips BOOLEAN DEFAULT TRUE,
  language TEXT DEFAULT 'sv', -- 'sv', 'en', 'de', 'fr'
  timezone TEXT DEFAULT 'Europe/Stockholm',
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_tasks_sprint ON tasks(sprint_id);
CREATE INDEX IF NOT EXISTS idx_tasks_project ON tasks(project_id);
CREATE INDEX IF NOT EXISTS idx_chat_project ON chat_messages(project_id);
CREATE INDEX IF NOT EXISTS idx_chat_thread ON chat_messages(thread_id);
CREATE INDEX IF NOT EXISTS idx_energy_date ON energy_logs(user_id, date);
CREATE INDEX IF NOT EXISTS idx_patterns_user ON pattern_memory(user_id);
CREATE INDEX IF NOT EXISTS idx_achievements_user ON achievements(user_id);
CREATE INDEX IF NOT EXISTS idx_members_project ON project_members(project_id);
