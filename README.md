# Erlang/XMPP Real-Time Chat Platform

This project defines a real-time chat environment utilizing the highly performant and fault-tolerant Erlang/OTP ecosystem. It provides a containerized setup featuring the ejabberd XMPP server and the YAWS web server.

## 🏗️ Architecture and Communication Mapping

The application follows a classic client-server architecture, where the web UI communicates with the XMPP server using the BOSH protocol.

### Data Flow Overview

This diagram illustrates the core components and the client connection path:

```
+-------------------+          +---------------------------+
| YAWS Web Server   | <------> | Browser (Strophe.js)      |
| serves /chat UI   |          | connects via BOSH         |
+---------+---------+          +-------------+-------------+
          |                                  |
          |                                  |
          v                                  v
+------------------------------------------------------+
| ejabberd (XMPP Server)                               |
| runs on BEAM, uses Mnesia                            |
+------------------------------------------------------+
```

- **Web Frontend**: The static chat UI is served by the YAWS Web Server.
- **Messaging Protocol**: The client, using the Strophe.js library, establishes a connection to the ejabberd XMPP server via BOSH (Bidirectional-streams Over Synchronous HTTP).
- **Backend Core**: ejabberd manages all real-time messaging, presence updates, and user data.

## 🛠️ Key Technology Stack

The platform's reliability and scalability are derived from its use of time-tested Erlang components:

| Component | Role | Description |
|-----------|------|-------------|
| Erlang/OTP | Base Platform | The underlying language and framework providing a foundation for concurrent and distributed systems. |
| BEAM | Virtual Machine | The Erlang Virtual Machine responsible for executing the application code. |
| ejabberd | Application Server | The robust, open-source XMPP (Jabber) Server for handling all chat and communication logic. |
| Mnesia | Database (Default) | The high-performance, distributed internal database used by ejabberd for system state, user, and session data. |
| YAWS | Web Server | Used primarily to serve the static HTML/JavaScript assets for the client-side chat interface. |
| Strophe.js | Client Library | The JavaScript library used in the browser to handle the BOSH connection and XMPP protocol. |

## 📂 Project Structure

The project is structured to define two distinct services—the web frontend (yaws) and the XMPP backend (ejabberd)—managed via a single `docker-compose.yml`.

```
erlang-chat/
│
├── docker-compose.yml       # Defines and links the ejabberd and YAWS container services
├── ejabberd/                # Backend XMPP Service Configuration
│   ├── Dockerfile           # Docker build instructions for the ejabberd container
│   └── ejabberd.yml         # Primary configuration file for the ejabberd server
│
└── yaws/                    # Frontend Web Service Configuration
    ├── Dockerfile           # Docker build instructions for the YAWS web server
    └── www/                 # Static web content served by YAWS
        └── index.html       # The chat application's UI
```

## 🚀 Getting Started

To deploy this application, you must have Docker and Docker Compose installed.

### 1. Clone the repository

```bash
git clone [repository-url]
cd erlang-chat
```

### 2. Build and run the containers

The `--build` flag ensures both the ejabberd and yaws images are created from their respective Dockerfiles before starting.

```bash
docker-compose up --build -d
```

### 3. Access the Application

Navigate to the configured web port (e.g., `http://localhost:80`) in your browser to access the chat UI.