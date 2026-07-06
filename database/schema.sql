CREATE TABLE Customers (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    CustomerNumber TEXT NOT NULL,
    FullName TEXT NOT NULL,
    PropertyAddress TEXT,
    Mobile TEXT,
    Email TEXT,
    Notes TEXT,
    CreatedAt TEXT NOT NULL
);

CREATE TABLE Jobs (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    CustomerId INTEGER NOT NULL,
    JobNumber TEXT NOT NULL,
    Title TEXT NOT NULL,
    Description TEXT,
    Status TEXT NOT NULL,
    QuoteNumber TEXT,
    InvoiceNumber TEXT,
    DateQuoted TEXT,
    StartDate TEXT,
    CompletionDate TEXT,
    LabourCost REAL DEFAULT 0,
    MaterialCost REAL DEFAULT 0,
    SubcontractorCost REAL DEFAULT 0,
    NetTotal REAL DEFAULT 0,
    VatTotal REAL DEFAULT 0,
    GrossTotal REAL DEFAULT 0,
    FOREIGN KEY(CustomerId) REFERENCES Customers(Id)
);

CREATE TABLE Payments (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    JobId INTEGER NOT NULL,
    PaymentStatus TEXT NOT NULL,
    AmountDue REAL NOT NULL,
    AmountPaid REAL DEFAULT 0,
    Balance REAL NOT NULL,
    PaymentMethod TEXT,
    PaymentDate TEXT,
    FOREIGN KEY(JobId) REFERENCES Jobs(Id)
);

CREATE TABLE Documents (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    JobId INTEGER NOT NULL,
    DocumentType TEXT NOT NULL,
    DocumentNumber TEXT NOT NULL,
    FilePath TEXT,
    CreatedAt TEXT NOT NULL,
    FOREIGN KEY(JobId) REFERENCES Jobs(Id)
);
