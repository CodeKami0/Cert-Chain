# Cert Chain — Blockchain Certificate Verifier (Aptos)

Professional, responsive dApp to issue and verify certificates on the Aptos blockchain.

## Demo Credentials (Issuer Dashboard)

- Username: `university`
- Password: `blockchain123`

Log in at `Frontend/pages/login.html` to access the issuer dashboard.

## Features

- Blockchain-backed certificate issuance and verification (Aptos Devnet)
- Client-side PDF hashing (SHA-256) before issuance
- Modern, responsive UI with light/dark theme toggle
- Live system status and statistics
- All certificates listed with on-chain details

## Architecture

```
Frontend (HTML/CSS/JS)  ⇄  Flask API  ⇄  Aptos Blockchain
```

## Quick Start

Prerequisites
- Python 3.8+
- Aptos CLI installed and configured
- Modern browser (for client-side hashing and UI)

1) Install backend dependencies
```bash
cd Backend
pip install -r requirements.txt
```

2) Configure Aptos CLI (Devnet) for issuing
- Create or select a profile named `mynew` (or update `Backend/app.py` to use your profile)
```bash
aptos init --profile mynew --network devnet
```

3) Run the backend
```bash
cd Backend
python app.py
```
API runs at `http://localhost:5000`.

4) Open the frontend
- Open `Frontend/pages/index.html` directly, or serve the `Frontend/` folder with a simple static server.
- Use the theme toggle in the navbar to switch light/dark modes.

## How It Works

- On-chain data: `id`, `recipient`, `issuer`, and `pdf_hash` (the PDF itself is not stored on-chain)
- PDF hashing: The browser computes SHA-256 of the selected PDF and submits the 0x-prefixed hex hash
- Issuance: Backend calls Aptos CLI to run `issue_certificate` in the deployed module
- Verification: Frontend calls the API to check the certificate list on-chain and render details

## API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/` | GET | API status and info |
| `/status` | GET | Check blockchain connection and module info |
| `/certificates` | GET | List all certificates from the chain |
| `/certificates/<id>` | GET | Fetch certificate by ID |
| `/verify/<id>` | GET | Verify a certificate by ID |
| `/stats` | GET | System statistics |
| `/issue` | POST | Issue a new certificate (issuer dashboard) |

## Project Structure (key files)

```
Certificate App/
├── Backend/
│   ├── app.py                 # Flask API
│   └── requirements.txt       # Python deps
├── Frontend/
│   ├── components/
│   │   ├── styles.css         # Shared dark/light theme + UI system
│   │   └── app.js             # Theme helpers + small UI utils
│   └── pages/
│       ├── index.html         # Verifier (public)
│       ├── issuer.html        # Issuer dashboard (login required)
│       └── login.html         # Issuer login (demo credentials)
├── sources/
│   └── certificate_verifier.move  # Move smart contract
├── Move.toml
└── README.md
```

## Configuration

- Backend `Backend/app.py`:
  - `ACCOUNT_ADDRESS`: `0x40a2252431edcfa7375a82da9f924a918a9f430da790f1b0db38556d5e17cd39`
  - `MODULE_NAME`: `certificate_verifier`
  - Network auto-detection uses Devnet first; ensure your Aptos CLI `mynew` profile targets Devnet
- Frontend: No build step; open HTML files directly

## Notes

- PDFs are not stored on-chain; only the SHA-256 hash is stored
- For production, store the PDF off-chain (e.g., IPFS/S3) and optionally keep a CID/URL alongside the hash
- Demo login is intentionally simple and stored client-side

---

Built with Aptos (Move), Flask, and a modern responsive UI.
