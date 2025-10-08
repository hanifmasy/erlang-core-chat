
## Mapping
+-------------------+        +------------------+
| YAWS Web Server   | <----> | Browser (Strophe.js) |
| serves /chat UI   |        | connects via BOSH     |
+---------+---------+        +----------+------------+
          |                               ^
          v                               |
+-----------------------------------------+
| ejabberd (XMPP Server) - runs on BEAM, uses Mnesia |
+-----------------------------------------+


## Architecture
erlang-chat/
│
├── docker-compose.yml
├── ejabberd/
│   ├── Dockerfile
│   └── ejabberd.yml
│
└── yaws/
    ├── Dockerfile
    └── www/
        └── index.html

