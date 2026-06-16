# Entity Relationship Diagram

The schema models a **human workforce** (`users`) and an **AI agent fleet** (`agents`),
both scoped to a `team`. Learning data hangs off users (enrolments, activities,
skill assessments); agent productivity hangs off agents (tasks). All dashboard data
is filtered by the authenticated manager's `team_id`.

```mermaid
erDiagram
    teams ||--o{ users : "has members"
    teams ||--o{ agents : "has agents"
    users ||--o{ enrollments : "enrols in"
    users ||--o{ learning_activities : "performs"
    users ||--o{ skill_assessments : "is assessed"
    users ||--o{ user_preferences : "configures"
    users ||--o{ personal_access_tokens : "authenticates with"
    courses ||--o{ enrollments : "has"
    skills ||--o{ skill_assessments : "measured by"
    agents ||--o{ agent_tasks : "completes"

    teams {
        bigint id PK
        string name
        timestamps created_at_updated_at
    }

    users {
        bigint id PK
        bigint team_id FK
        string name
        string title "job title (nullable)"
        string email UK
        string password "hashed"
        string role "manager | member"
        string status "online | idle | offline"
        timestamp email_verified_at
        string remember_token
        timestamps created_at_updated_at
    }

    agents {
        bigint id PK
        bigint team_id FK
        string name
        string role "agent speciality (nullable)"
        string status "online | idle | offline"
        timestamps created_at_updated_at
    }

    agent_tasks {
        bigint id PK
        bigint agent_id FK
        string title
        string status "completed | pending | failed"
        timestamp completed_at "nullable"
        timestamps created_at_updated_at
    }

    courses {
        bigint id PK
        string title
        integer total_lessons
        timestamps created_at_updated_at
    }

    enrollments {
        bigint id PK
        bigint user_id FK
        bigint course_id FK
        integer completed_lessons
        decimal completion_pct
        decimal hours_spent
        timestamp completed_at "nullable"
        date due_date "nullable"
        timestamps created_at_updated_at
    }

    learning_activities {
        bigint id PK
        bigint user_id FK
        string type "course_started | lesson_completed | assessment_submitted | session"
        integer duration_minutes
        timestamp occurred_at
        timestamps created_at_updated_at
    }

    skills {
        bigint id PK
        string name
        timestamps created_at_updated_at
    }

    skill_assessments {
        bigint id PK
        bigint user_id FK
        bigint skill_id FK
        integer score
        timestamp assessed_at
        timestamps created_at_updated_at
    }

    user_preferences {
        bigint id PK
        bigint user_id FK
        string widget
        string view_type "bar | line | pie | donut | table"
        timestamps created_at_updated_at
    }

    personal_access_tokens {
        bigint id PK
        string tokenable_type
        bigint tokenable_id
        string name
        string token UK
        timestamp last_used_at
        timestamps created_at_updated_at
    }
```

## Indexes & constraints

| Table | Indexes / constraints (beyond the auto PK + FK indexes) |
|---|---|
| `users` | unique `email` |
| `learning_activities` | index `occurred_at`, composite `(user_id, occurred_at)` |
| `skill_assessments` | index `assessed_at`, composite `(user_id, assessed_at)` |
| `agent_tasks` | composite `(status, completed_at)`, composite `(agent_id, completed_at)` |
| `enrollments` | index `completed_at`, index `due_date`, composite `(course_id, created_at)`, unique `(user_id, course_id)` |
| `user_preferences` | unique `(user_id, widget)` |

These indexes back the period-window filters and the point-in-time "overdue" snapshot
used by the KPI engine.

## Notes

- **No content-view events exist in the dataset**, so trending content is proxied by
  enrolment volume per course (see the README's assumptions).
- **No `kind` column on users.** The brief refers to `kind='human'` / `kind='ai'`; this
  implementation models that as two separate tables — humans are `users`, AI agents are
  `agents` — which is cleaner than a polymorphic single table for this dataset.
- A reference image can be exported from this Mermaid source via the
  [Mermaid Live Editor](https://mermaid.live) if a PNG is preferred over Markdown.
