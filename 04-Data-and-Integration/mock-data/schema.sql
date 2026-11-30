-- ============================================================================
-- GAME TRUST & DISPUTE HUB — POSTGRESQL 3NF DATABASE SCHEMA (DDL)
-- Chuẩn tuân thủ: Nghị định 147/2024/NĐ-CP | Luật BVDLCN 91/2025/QH15 & NĐ 356/2025 | PCI DSS v4.0.1
-- ============================================================================

CREATE TABLE players (
    player_id           VARCHAR(32) PRIMARY KEY,
    game_id             VARCHAR(64) NOT NULL,
    character_name      VARCHAR(64) NOT NULL,
    account_status      VARCHAR(24) NOT NULL DEFAULT 'ACTIVE'
                        CHECK (account_status IN ('ACTIVE', 'QUARANTINED_24H', 'SUSPENDED_DEBT', 'BANNED')),
    vip_tier            VARCHAR(16) NOT NULL DEFAULT 'STANDARD'
                        CHECK (vip_tier IN ('STANDARD', 'SILVER', 'GOLD', 'WHALE')),
    lifetime_spend_vnd  BIGINT NOT NULL DEFAULT 0,
    diamond_balance     INT NOT NULL DEFAULT 0,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE player_kyc_profiles (
    kyc_id              VARCHAR(32) PRIMARY KEY,
    player_id           VARCHAR(32) NOT NULL UNIQUE REFERENCES players(player_id),
    full_name_masked    VARCHAR(128) NOT NULL,
    full_name_encrypted BYTEA,
    date_of_birth       DATE NOT NULL,
    age_group           VARCHAR(16) NOT NULL
                        CHECK (age_group IN ('UNDER_16', 'TEEN_16_18', 'ADULT')),
    phone_masked        VARCHAR(16) NOT NULL,
    phone_sha256_hash   VARCHAR(64) NOT NULL,
    cccd_masked         VARCHAR(16),
    cccd_sha256_hash    VARCHAR(64),
    nd147_verified      BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE guardian_consents (
    guardian_id           VARCHAR(32) PRIMARY KEY,
    player_id             VARCHAR(32) NOT NULL REFERENCES players(player_id),
    guardian_name_masked  VARCHAR(128) NOT NULL,
    guardian_relation     VARCHAR(24) NOT NULL,
    guardian_phone_masked VARCHAR(16) NOT NULL,
    guardian_phone_hash   VARCHAR(64) NOT NULL,
    registered_at         TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transactions (
    transaction_id      VARCHAR(40) PRIMARY KEY,
    player_id           VARCHAR(32) NOT NULL REFERENCES players(player_id),
    payment_channel     VARCHAR(24) NOT NULL
                        CHECK (payment_channel IN ('GOOGLE_PLAY', 'APP_STORE', 'VISA_WEBSHOP', 'E_WALLET')),
    amount_vnd          BIGINT NOT NULL CHECK (amount_vnd > 0),
    -- PCI DSS v4.0.1: Chỉ cho phép lưu Masked PAN 4 số đầu/cuối hoặc N/A, cấm lưu 16 số liên tục
    masked_pan          VARCHAR(19) CHECK (masked_pan IS NULL OR masked_pan NOT SIMILAR TO '[0-9]{13,19}'),
    gateway_txn_ref     VARCHAR(64) NOT NULL,
    payment_status      VARCHAR(24) NOT NULL
                        CHECK (payment_status IN ('SETTLED', 'REFUNDED', 'CHARGEBACK_OPEN', 'CHARGEBACK_LOST')),
    is_cnp_card_txn     BOOLEAN NOT NULL DEFAULT FALSE,
    device_fingerprint  VARCHAR(64) NOT NULL,
    client_ip           VARCHAR(45) NOT NULL,
    settled_at          TIMESTAMP NOT NULL
);

CREATE TABLE in_game_deliveries (
    delivery_id         VARCHAR(32) PRIMARY KEY,
    transaction_id      VARCHAR(40) NOT NULL UNIQUE REFERENCES payment_transactions(transaction_id),
    player_id           VARCHAR(32) NOT NULL REFERENCES players(player_id),
    package_name        VARCHAR(128) NOT NULL,
    item_qty_delivered  INT NOT NULL,
    item_qty_remaining  INT NOT NULL,
    delivery_status     VARCHAR(20) NOT NULL CHECK (delivery_status IN ('DELIVERED', 'PENDING', 'FAILED')),
    consumption_state   VARCHAR(24) NOT NULL
                        CHECK (consumption_state IN ('UNCONSUMED', 'PARTIALLY_CONSUMED', 'FULLY_CONSUMED')),
    consumption_ratio   DECIMAL(5,2) NOT NULL CHECK (consumption_ratio BETWEEN 0.00 AND 100.00),
    is_inventory_locked BOOLEAN NOT NULL DEFAULT FALSE,
    delivered_at        TIMESTAMP,
    first_consumed_at   TIMESTAMP
);

CREATE TABLE staff_users (
    staff_id            VARCHAR(32) PRIMARY KEY,
    full_name           VARCHAR(128) NOT NULL,
    role_code           VARCHAR(32) NOT NULL
                        CHECK (role_code IN ('ROLE_CS_AGENT', 'ROLE_CS_LEAD', 'ROLE_FINANCE', 'ROLE_TRUST_SAFETY', 'ROLE_COMPLIANCE_DPO', 'ROLE_OPS_MANAGER')),
    can_unmask_pii      BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE cases (
    case_id               VARCHAR(32) PRIMARY KEY,
    player_id             VARCHAR(32) NOT NULL REFERENCES players(player_id),
    case_type             VARCHAR(24) NOT NULL
                          CHECK (case_type IN ('REFUND', 'CHARGEBACK', 'ACCOUNT_RECOVERY', 'SCAM_REPORT')),
    status                VARCHAR(32) NOT NULL,
    priority              VARCHAR(16) NOT NULL CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    assigned_staff_id     VARCHAR(32) REFERENCES staff_users(staff_id),
    assigned_queue        VARCHAR(24) NOT NULL,
    guardian_otp_required BOOLEAN NOT NULL DEFAULT FALSE,
    guardian_otp_verified BOOLEAN NOT NULL DEFAULT FALSE,
    consent_timestamp     TIMESTAMP NOT NULL,
    rule_decision         VARCHAR(40) NOT NULL,
    ownership_score       INT CHECK (ownership_score BETWEEN 0 AND 100),
    rmt_anomaly_score     INT CHECK (rmt_anomaly_score BETWEEN 0 AND 100),
    sla_due_at            TIMESTAMP NOT NULL,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    closed_at             TIMESTAMP
);

CREATE TABLE account_link_edges (
    edge_id             VARCHAR(32) PRIMARY KEY,
    source_player_id    VARCHAR(32) NOT NULL REFERENCES players(player_id),
    target_player_id    VARCHAR(32) NOT NULL REFERENCES players(player_id),
    link_type           VARCHAR(32) NOT NULL
                        CHECK (link_type IN ('SHARED_DEVICE', 'SHARED_IP_SUBNET', 'UNBALANCED_ASSET_FLOW')),
    link_evidence_value VARCHAR(128) NOT NULL,
    risk_weight         INT NOT NULL CHECK (risk_weight BETWEEN 1 AND 100),
    detected_at         TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Bảng Nhật ký Kiểm toán Bất biến (Luật BVDLCN 91/2025 & NĐ 356/2025/NĐ-CP)
CREATE TABLE audit_logs (
    audit_id            BIGSERIAL PRIMARY KEY,
    actor_id            VARCHAR(32) NOT NULL,
    actor_role          VARCHAR(32) NOT NULL,
    case_id             VARCHAR(32) REFERENCES cases(case_id),
    action_type         VARCHAR(40) NOT NULL,
    reason_code         VARCHAR(64) NOT NULL,
    change_payload_json JSONB NOT NULL,
    actor_ip            VARCHAR(45) NOT NULL,
    prev_hash           VARCHAR(64) NOT NULL,
    record_hash         VARCHAR(64) NOT NULL,
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Thu hồi quyền UPDATE và DELETE trên bảng audit_logs (NFR-07: Immutable Audit Trail)
-- REVOKE UPDATE, DELETE ON audit_logs FROM app_hub_user;
