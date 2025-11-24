-- Bắt đầu transaction
BEGIN;

-- a. Kiểm tra balance của tài khoản
SELECT balance FROM accounts WHERE account_id = 'A';

-- b. Cập nhật số dư (giả sử rút 100)
UPDATE accounts
SET balance = balance - 100
WHERE account_id = 'A';

-- c. Ghi lại giao dịch vào bảng transactions
INSERT INTO transactions (account_id, amount, trans_type, created_at)
VALUES ('A', 100, 'WITHDRAW', NOW());

-- d. Nếu có lỗi → ROLLBACK
-- e. Nếu thành công → COMMIT
COMMIT;

-- Bắt đầu transaction
BEGIN;

-- Cập nhật số dư với account_id không tồn tại
UPDATE accounts
SET balance = balance - 100
WHERE account_id = 'X'; -- account_id không tồn tại → lỗi

-- Gọi ROLLBACK
ROLLBACK;

-- Kiểm tra kết quả
SELECT * FROM accounts;
SELECT * FROM transactions;
-- Bắt đầu transaction
BEGIN;

-- Cập nhật số dư với account_id không tồn tại
UPDATE accounts
SET balance = balance - 100
WHERE account_id = 'X'; -- account_id không tồn tại → lỗi

-- Gọi ROLLBACK
ROLLBACK;

-- Kiểm tra kết quả
SELECT * FROM accounts;
SELECT * FROM transactions;
