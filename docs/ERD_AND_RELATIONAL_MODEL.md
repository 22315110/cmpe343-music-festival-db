# CMPE 343 — ER Diagram (ERD) & Relational Model

**Domain:** Music Festival & Concert Management  
**Database Engine:** PostgreSQL (Hosted on Supabase Cloud)

---

## 1. Entity-Relationship Diagram (Crow's Foot ERD)

Aşağıdaki Mermaid ERD diyagramı GitHub üzerinde otomatik olarak görsel diyagram şeklinde render edilir ve tablolar arasındaki **Cardinality ($1:N$ ve Ara Tablolar üzerinden çözümlenen $M:N$)** ilişkilerini gösterir:

```mermaid
erDiagram
    FESTIVALS ||--o{ STAGES : "hosts (1:N)"
    FESTIVALS ||--o{ PERFORMANCES : "schedules (1:N)"
    STAGES ||--o{ PERFORMANCES : "stages (1:N)"
    ARTISTS ||--o{ PERFORMANCES : "performs_in (1:N)"
    FESTIVALS ||--o{ TICKETS : "sells (1:N)"
    ATTENDEES ||--o{ TICKETS : "purchases (1:N)"
    FESTIVALS ||--o{ SPONSORS : "funded_by (1:N)"

    FESTIVALS {
        int festival_id PK
        varchar(50) festival_name "NOT NULL"
        varchar(50) city "NOT NULL"
        date start_date "NOT NULL"
        date end_date "NOT NULL, CHECK(end_date >= start_date)"
        int max_capacity "CHECK(max_capacity > 0)"
        varchar(20) status "DEFAULT 'Scheduled'"
    }

    STAGES {
        int stage_id PK
        int festival_id FK "NOT NULL -> festivals(festival_id)"
        varchar(50) stage_name "NOT NULL"
        int capacity "CHECK(capacity > 0)"
        varchar(30) stage_type "DEFAULT 'open-air'"
    }

    ARTISTS {
        int artist_id PK
        varchar(100) artist_name "NOT NULL"
        varchar(50) genre "NOT NULL"
        varchar(50) country "DEFAULT 'Turkey'"
        varchar(100) contact_email "UNIQUE"
    }

    PERFORMANCES {
        int performance_id PK
        int festival_id FK "NOT NULL -> festivals(festival_id)"
        int stage_id FK "NOT NULL -> stages(stage_id)"
        int artist_id FK "NOT NULL -> artists(artist_id)"
        date performance_date "NOT NULL"
        time start_time "NOT NULL"
        time end_time "NOT NULL"
        decimal(10_2) performance_fee "CHECK(performance_fee >= 0)"
        boolean is_headliner "DEFAULT FALSE"
    }

    ATTENDEES {
        int attendee_id PK
        varchar(50) first_name "NOT NULL"
        varchar(50) last_name "NOT NULL"
        varchar(100) email "NOT NULL, UNIQUE"
        varchar(20) phone
        date birth_date "NOT NULL"
        date registration_date "DEFAULT CURRENT_DATE"
    }

    TICKETS {
        int ticket_id PK
        int festival_id FK "NOT NULL -> festivals(festival_id)"
        int attendee_id FK "NOT NULL -> attendees(attendee_id)"
        varchar(20) ticket_type "NOT NULL, CHECK IN ('VIP','REGULAR','STUDENT','EARLY BIRD')"
        decimal(10_2) price "NOT NULL, CHECK(price >= 0)"
        date purchase_date "DEFAULT CURRENT_DATE"
        varchar(20) payment_status "DEFAULT 'paid'"
    }

    SPONSORS {
        int sponsor_id PK
        int festival_id FK "NOT NULL -> festivals(festival_id)"
        varchar(100) company_name "NOT NULL"
        varchar(50) industry "NOT NULL"
        varchar(20) sponsorship_tier "DEFAULT 'Gold', CHECK IN ('Platinum','Gold','Silver','Bronze')"
        decimal(12_2) sponsorship_amount "NOT NULL, CHECK(sponsorship_amount > 0)"
    }
```

---

## 2. Relational Model (İlişkisel Şema Gösterimi)

Akademik raporda kullanılacak standart ilişkisel model (Relational Schema) gösterimi:

1. **festivals** ($\underline{\text{festival\_id}}$, festival_name, city, start_date, end_date, max_capacity, status)
2. **stages** ($\underline{\text{stage\_id}}$, $\text{festival\_id}^*$, stage_name, capacity, stage_type)
   - *Foreign Key:* $\text{festival\_id} \rightarrow \text{festivals}(\text{festival\_id})$
3. **artists** ($\underline{\text{artist\_id}}$, artist_name, genre, country, contact_email)
4. **performances** ($\underline{\text{performance\_id}}$, $\text{festival\_id}^*$, $\text{stage\_id}^*$, $\text{artist\_id}^*$, performance_date, start_time, end_time, performance_fee, is_headliner)
   - *Foreign Keys:*
     - $\text{festival\_id} \rightarrow \text{festivals}(\text{festival\_id})$
     - $\text{stage\_id} \rightarrow \text{stages}(\text{stage\_id})$
     - $\text{artist\_id} \rightarrow \text{artists}(\text{artist\_id})$
5. **attendees** ($\underline{\text{attendee\_id}}$, first_name, last_name, email, phone, birth_date, registration_date)
6. **tickets** ($\underline{\text{ticket\_id}}$, $\text{festival\_id}^*$, $\text{attendee\_id}^*$, ticket_type, price, purchase_date, payment_status)
   - *Foreign Keys:*
     - $\text{festival\_id} \rightarrow \text{festivals}(\text{festival\_id})$
     - $\text{attendee\_id} \rightarrow \text{attendees}(\text{attendee\_id})$
7. **sponsors** ($\underline{\text{sponsor\_id}}$, $\text{festival\_id}^*$, company_name, industry, sponsorship_tier, sponsorship_amount)
   - *Foreign Key:* $\text{festival\_id} \rightarrow \text{festivals}(\text{festival\_id})$
