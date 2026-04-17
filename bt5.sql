CREATE TABLE WALLETS (
    wallet_id BIGINT PRIMARY KEY,  
    -- PRIMARY KEY: định danh duy nhất cho mỗi ví

    user_id BIGINT NOT NULL UNIQUE,  
    -- NOT NULL: bắt buộc phải có user_id
    -- UNIQUE: đảm bảo mỗi user chỉ có 1 ví

    balance DECIMAL(18,2) NOT NULL DEFAULT 0,  
    -- NOT NULL: không được để trống
    -- DEFAULT 0: ví mới tạo có số dư = 0
    -- DECIMAL: đảm bảo chính xác tiền tệ

    CONSTRAINT chk_wallet_balance_non_negative  
        CHECK (balance >= 0)  
    -- CHECK: không cho phép số dư âm
);
CREATE TABLE TRANSACTIONS (
    transaction_id BIGINT PRIMARY KEY,  
    -- PRIMARY KEY: định danh duy nhất giao dịch

    wallet_id BIGINT NOT NULL,  
    -- NOT NULL: bắt buộc thuộc về 1 ví

    type VARCHAR(10) NOT NULL,  
    -- NOT NULL: loại giao dịch bắt buộc
    -- DEPOSIT hoặc WITHDRAW

    amount DECIMAL(18,2) NOT NULL,  
    -- NOT NULL: số tiền không được bỏ trống

    status VARCHAR(20) NOT NULL DEFAULT 'Pending',  
    -- DEFAULT 'Pending': trạng thái mặc định
    -- NOT NULL: bắt buộc có trạng thái

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,  
    -- DEFAULT CURRENT_TIMESTAMP: tự động lấy thời gian tạo

    CONSTRAINT fk_wallet_transaction  
        FOREIGN KEY (wallet_id)  
        REFERENCES WALLETS(wallet_id),  
    -- FOREIGN KEY: đảm bảo giao dịch luôn gắn với ví tồn tại

    CONSTRAINT chk_transaction_amount_positive  
        CHECK (amount > 0),  
    -- CHECK: không cho phép số tiền <= 0

    CONSTRAINT chk_transaction_type  
        CHECK (type IN ('DEPOSIT', 'WITHDRAW')),  
    -- CHECK: giới hạn loại giao dịch hợp lệ

    CONSTRAINT chk_transaction_status  
        CHECK (status IN ('Pending', 'Success', 'Failed'))  
    -- CHECK: giới hạn trạng thái hợp lệ
);
UPDATE WALLETS
SET balance = balance - 100
WHERE wallet_id = 1 AND balance >= 100;