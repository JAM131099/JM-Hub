import React from 'react';
import { createRoot } from 'react-dom/client';
import './styles.css';

function App() {
  return (
    <div className="app">
      <header>
        <img src="/assets/JM_logo_no_email.png" alt="J&M Logo" />
        <div>
          <h1>J&M Hub</h1>
          <p>One Team. Every Trade. Exceptional Results.</p>
        </div>
      </header>

      <section className="cards">
        <div className="card"><h2>Quotes Awaiting Acceptance</h2><strong>0</strong></div>
        <div className="card"><h2>Jobs In Progress</h2><strong>0</strong></div>
        <div className="card"><h2>Outstanding Invoices</h2><strong>0</strong></div>
        <div className="card"><h2>Monthly Turnover</h2><strong>£0.00</strong></div>
      </section>

      <section className="panel">
        <h2>Phase 3.1 MVP</h2>
        <p>This is the starting point for the J&M Multi Trades customer, job, quotation and invoicing system.</p>
        <div className="buttons">
          <button>Customers</button><button>Jobs</button><button>Documents</button><button>Payments</button>
        </div>
      </section>
    </div>
  );
}

createRoot(document.getElementById('root')).render(<App />);
