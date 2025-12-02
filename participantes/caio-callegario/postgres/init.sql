CREATE TABLE accounts (
    id SERIAL PRIMARY KEY,
    credit_limit BIGINT NOT NULL,
    balance BIGINT NOT NULL DEFAULT 0
);

CREATE TABLE transactions (
    id SERIAL PRIMARY KEY,
    account_id INT NOT NULL,
    amount BIGINT NOT NULL,
    type CHAR(1) NOT NULL,
    description VARCHAR(10) NOT NULL,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_transactions_account 
        FOREIGN KEY (account_id) REFERENCES accounts(id)
);


CREATE INDEX idx_transactions_account_id_occurred_at ON transactions (account_id, occurred_at DESC);


INSERT INTO accounts (id, credit_limit, balance) VALUES
(1, 100000, 0),
(2, 80000, 0),
(3, 1000000, 0),
(4, 10000000, 0),
(5, 500000, 0);

SELECT setval('accounts_id_seq', (SELECT MAX(id) FROM accounts));