use swc3_springboot;

create
    definer = root@localhost procedure GetCustomers_Pager(IN _PageIndex int, IN _PageSize int,
                                                          IN _SortExpression varchar(50), IN _SortDirection varchar(50))
BEGIN
       SET @RowNumber:=0;

       CREATE TEMPORARY TABLE Results
       SELECT @RowNumber:=@RowNumber+1 RowNumber,
              customer_id
              ,first_name
              ,points
       FROM Customers
       ORDER BY
        CASE WHEN _SortExpression = 'customer_id' AND _SortDirection='ASC' THEN customer_id END ASC,
        CASE WHEN _SortExpression = 'customer_id' AND _SortDirection='DESC' THEN customer_id END DESC,
        CASE WHEN _SortExpression = 'first_name' AND _SortDirection='ASC' THEN first_name END ASC,
        CASE WHEN _SortExpression = 'first_name' AND _SortDirection='DESC' THEN first_name END DESC,
        CASE WHEN _SortExpression = 'points' AND _SortDirection='ASC' THEN points END ASC,
        CASE WHEN _SortExpression = 'points' AND _SortDirection='DESC' THEN points END DESC
        ;

       SELECT customer_id, first_name, points FROM Results
       WHERE RowNumber BETWEEN(_PageIndex -1) * _PageSize + 1 AND(((_PageIndex -1) * _PageSize + 1) + _PageSize) - 1;

       DROP TEMPORARY TABLE Results;
END;

