/* step7-test.sql*/
/*設問１*/
SELECT
    * 
FROM 
    users;
/*設問２*/
SELECT
    * 
FROM 
    users 
WHERE
    created_at > '2024-01-01';
/*設問３*/
SELECT
    * 
FROM 
    users 
WHERE 
    age < 30 and gender = 'female';
/*設問４*/
SELECT 
    product_name as '商品名', 
    price as '価格'
FROM 
    products ;
/*設問５*/
SELECT
   users.name as 'ユーザー名',
   orders.order_date as '注文日'
FROM
     users
JOIN
    orders
ON
    users.id = orders.id;
/*設問６*/
SELECT
   products.product_name as '商品名',
   order_items.quantity as '数量',
   products.price as '単価',
   order_items.quantity * products.price as '金額'
FROM
    products 
JOIN
    order_items
ON
    products.id = order_items.id;
/*設問７*/
SELECT
   users.name as '名前',
   sum(order_items.quantity) as '注文件数'
FROM
    users
JOIN
   order_items
ON
    users.id = order_items.order_id
group by 
    users.id,
    users.name ;
/*設問８*/
SELECT
    users.name as '名前',
    sum(products.price * order_items.quantity) as '金額'
FROM
    users
JOIN
    order_items 
ON
    users.id = order_items.order_id
JOIN
    products
ON
    order_items.product_id = products.id
Group BY
    users.id,
    users.name;
/*設問９*/
SELECT
    users.name as '名前',
    sum(products.price * order_items.quantity) as '金額'
FROM
    users
JOIN
    order_items 
ON
    users.id = order_items.order_id
JOIN
    products
ON
    order_items.product_id = products.id
Group BY
    users.id,
    users.name
order BY
    sum(products.price * order_items.quantity) DESC
LIMIT
    1;
/*設問１０*/
SELECT
    products.product_name as '商品名',
    sum(order_items.quantity) as '注文回数'
FROM
    products
JOIN
    order_items
ON
    products.id = order_items.product_id
GROUP BY
    products.id,
    products.product_name;
/*設問１１*/
SELECT
    users.name as '名前',
    orders.user_id '注文者ID'
FROM
    users
JOIN
    orders
ON
    users.id = orders.user_id
GROUP BY
    users.id,
    users.name
HAVING
    orders.user_id NOT REGEXP '[0-9]';   /*正規表示と一致しない場合*/ 
/*設問１２*/
SELECT
    order_items.order_id
FROM
    order_items
JOIN
    orders
ON
    order_items.order_id = orders.id
GROUP BY
    order_items.order_id
HAVING
    COUNT(order_items.order_id) > 1;
/*設問１３*/
SELECT
    users.name as '名前',
    products.product_name as '商品名'
FROM
    users
JOIN
    orders ON users.id = orders.user_id /*ユーザー名と注文の結合*/
JOIN
    order_items ON orders.id = order_items.order_id /*注文を明細の結合*/
JOIN
    products ON order_items.product_id = products.id /**/
WHERE
    products.id = 1; /*商品ID＝１の商品名の表示*/
/*設問１４*/
SELECT
    orders.order_date as '注文日',
    users.name as 'ユーザー名',
    products.product_name as '商品名',
    order_items.quantity as '数量',
    products.price as '単価',
    products.price * order_items.quantity as '金額'
FROM
    users
JOIN
    orders ON users.id = orders.user_id
JOIN
    order_items ON orders.id = order_items.order_id
JOIN
    products ON order_items.product_id = products.id;
/*設問１５*/
SELECT
    products.product_name as '商品名',
    SUM(order_items.quantity) as '数量'
FROM
    products
JOIN
    order_items ON products.id = order_items.product_id
GROUP BY
    products.id,
    products.product_name
ORDER BY
    SUM(order_items.quantity) DESC
LIMIT
    1;
/*設問１６*/
SELECT
    DATE_FORMAT(orders.order_date, '%y-%M') as 注文月,
    COUNT(orders.id) as '注文件数'
FROM
    orders
GROUP BY
    DATE_FORMAT(orders.order_date, '%y-%M') 
ORDER BY 
    注文月 ASC;
/*設問１７*/
SELECT
    products.product_name as '商品名',
    SUM(order_items.quantity) as '注文数'
FROM
    products
JOIN
    order_items ON products.id = order_items.product_id
GROUP BY
    products.id,
    products.product_name
HAVING
    SUM(order_items.quantity) = 0
ORDER BY 
    SUM(order_items.quantity) ASC;
/*設問１８*/
create index idx_order_items_product_id on order_items(product_id);
/*設問１９*/
SELECT
    users.name as '名前',
    AVG(products.price) as '平均額'
FROM
    users
JOIN
    orders ON users.id = orders.user_id
JOIN
    order_items ON orders.id = order_items.order_id
JOIN
    products ON order_items.product_id = products.id
GROUP BY
    users.id,
    users.name;
/*設問２０*/
SELECT
    users.name as '名前',
    MAX(orders.order_date) as '最新注文日'
FROM
    users
JOIN
    orders ON users.id = orders.user_id
GROUP BY 
    users.name,
    users.id 
HAVING
    MAX(orders.order_date);
    /*finished*/