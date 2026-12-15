# ER Diagram and Relational Model

**Domain:** Music Festival & Concert Management  
**DBMS:** PostgreSQL (Supabase)

## 1. Entity-Relationship Diagram (ERD)

```mermaid
erDiagram
    FESTIVALS ||--o{ STAGES : "has"
    FESTIVALS ||--o{ PERFORMANCES : "schedules"
    STAGES ||--o{ PERFORMANCES : "hosts"
    ARTISTS ||--o{ PERFORMANCES : "performs_in"
    FESTIVALS ||--o{ TICKETS : "sells"
    ATTENDEES ||--o{ TICKETS : "buys"
    FESTIVALS ||--o{ SPONSORS : "sponsored_by"

    FESTIVALS {
        int festival_id PK
        varchar festival_name "NOT NULL"
        varchar city "NOT NULL"
        date start_date "NOT NULL"
        date end_date "NOT NULL, CHECK(end_date >= start_date)"
        int max_capacity "CHECK(max_capacity > 0)"
        varchar status "DEFAULT 'Scheduled'"
    }

    STAGES {
        int stage_id PK
        int festival_id FK "NOT NULL"
        varchar stage_name "NOT NULL"
        int capacity "CHECK(capacity > 0)"
        varchar stage_type "DEFAULT 'open-air'"
    }

    ARTISTS {
        int artist_id PK
        varchar artist_name "NOT NULL"
        varchar genre "NOT NULL"
        varchar country "DEFAULT 'Turkey'"
        varchar contact_email "UNIQUE"
    }

    PERFORMANCES {
        int performance_id PK
        int festival_id FK "NOT NULL"
        int stage_id FK "NOT NULL"
        int artist_id FK "NOT NULL"
        date performance_date "NOT NULL"
        time start_time "NOT NULL"
        time end_time "NOT NULL"
        decimal performance_fee "CHECK(performance_fee >= 0)"
        boolean is_headliner "DEFAULT FALSE"
    }

    ATTENDEES {
        int attendee_id PK
        varchar first_name "NOT NULL"
        varchar last_name "NOT NULL"
        varchar email "NOT NULL, UNIQUE"
        varchar phone
        date birth_date "NOT NULL"
        date registration_date "DEFAULT CURRENT_DATE"
    }

    TICKETS {
        int ticket_id PK
        int festival_id FK "NOT NULL"
        int attendee_id FK "NOT NULL"
        varchar ticket_type "NOT NULL, CHECK"
        decimal price "NOT NULL, CHECK(price >= 0)"
        date purchase_date "DEFAULT CURRENT_DATE"
        varchar payment_status "DEFAULT 'paid'"
    }

    SPONSORS {
        int sponsor_id PK
        int festival_id FK "NOT NULL"
        varchar company_name "NOT NULL"
        varchar industry "NOT NULL"
        varchar sponsorship_tier "DEFAULT 'Gold', CHECK"
        decimal sponsorship_amount "NOT NULL, CHECK(sponsorship_amount > 0)"
    }
```

## 2. Relational Model

1. **festivals** (`festival_id` PK, `festival_name`, `city`, `start_date`, `end_date`, `max_capacity`, `status`)
2. **stages** (`stage_id` PK, `festival_id` FK -> `festivals.festival_id`, `stage_name`, `capacity`, `stage_type`)
3. **artists** (`artist_id` PK, `artist_name`, `genre`, `country`, `contact_email`)
4. **performances** (`performance_id` PK, `festival_id` FK -> `festivals.festival_id`, `stage_id` FK -> `stages.stage_id`, `artist_id` FK -> `artists.artist_id`, `performance_date`, `start_time`, `end_time`, `performance_fee`, `is_headliner`)
5. **attendees** (`attendee_id` PK, `first_name`, `last_name`, `email`, `phone`, `birth_date`, `registration_date`)
6. **tickets** (`ticket_id` PK, `festival_id` FK -> `festivals.festival_id`, `attendee_id` FK -> `attendees.attendee_id`, `ticket_type`, `price`, `purchase_date`, `payment_status`)
7. **sponsors** (`sponsor_id` PK, `festival_id` FK -> `festivals.festival_id`, `company_name`, `industry`, `sponsorship_tier`, `sponsorship_amount`)
