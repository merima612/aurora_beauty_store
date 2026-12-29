PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Stock_Entry_Items (
    entryItemId INTEGER PRIMARY KEY AUTOINCREMENT,
    entryId INTEGER NOT NULL,
    productId INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_cost REAL NOT NULL CHECK (unit_cost >= 0),
    FOREIGN KEY (entryId) REFERENCES Stock_Entries(entryId),
    FOREIGN KEY (productId) REFERENCES Products(productId)
);

CREATE TRIGGER IF NOT EXISTS trg_stock_entry_items_after_insert
AFTER INSERT ON Stock_Entry_Items
BEGIN
    UPDATE Products
    SET stock_quantity = stock_quantity + NEW.quantity
    WHERE productId = NEW.productId;
END;
