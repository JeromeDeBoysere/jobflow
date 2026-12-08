```mermaid
erDiagram
  users ||--o{ companies : "possède"
  users ||--o{ applications : "possède"
  companies ||--o{ applications : "reçoit"
  applications ||--o{ notes : "contient"

  users { uuid id PK
    text email UK
    text name
    timestamp created_at }
  companies { uuid id PK
    uuid user_id FK
    text name "obligatoire"
    text website
    text city }
  applications { uuid id PK
    uuid user_id FK
    uuid company_id FK
    text position "obligatoire"
    text status "5 valeurs, défaut envoyee"
    text job_url
    date sent_at
    date follow_up_at
    timestamp created_at }
  notes { uuid id PK
    uuid application_id FK "supprimée avec la candidature"
    text content
    timestamp created_at }
```
