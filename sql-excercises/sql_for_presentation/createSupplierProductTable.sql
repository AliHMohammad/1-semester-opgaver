use sd21w;

CREATE TABLE SupplierProducts(
    supplierId INT,
    productId INT,

    PRIMARY KEY(supplierId, productId)
);