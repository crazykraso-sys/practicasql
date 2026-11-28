CREATE TABLE DETALLE_PEDIDO ( 
id_pedido INT, 
id_producto INT, 
cantidad INT NOT NULL, 
PRIMARY KEY (id_pedido, id_producto), -- Clave primaria compuesta 
FOREIGN KEY (id_pedido) REFERENCES PEDIDOS(id_pedido), 
FOREIGN KEY (id_producto) REFERENCES PRODUCTOS(id_producto) 
); 
GO 