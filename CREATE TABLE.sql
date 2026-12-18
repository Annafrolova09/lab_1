CREATE TABLE correspondence_types (
    mail_type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL,
    packaging VARCHAR(50) NOT NULL,
    min_weight NUMERIC(10, 2) NOT NULL,
    max_weight NUMERIC(10, 2) NOT NULL,
    min_length NUMERIC(10, 2) NOT NULL,
    min_width NUMERIC(10, 2) NOT NULL,
    min_height NUMERIC(10, 2) NOT NULL,
    max_length NUMERIC(10, 2) NOT NULL,
    max_width NUMERIC(10, 2) NOT NULL,
    max_height NUMERIC(10, 2) NOT NULL
);

CREATE TABLE shipping_costs (
    mail_type_id INTEGER NOT NULL,
    distance VARCHAR(100) NOT NULL,
    price_per_gram NUMERIC(10, 2) NOT NULL,
    packaging_price NUMERIC(10, 2) NOT NULL,
    urgency_markup NUMERIC(10, 2), NOT NULL,
    declared_value_possible BOOLEAN NOT NULL,
    PRIMARY KEY (mail_type_id, distance),
    CONSTRAINT fk_shipping_correspondence
        FOREIGN KEY (mail_type_id)
        REFERENCES correspondence_types(mail_type_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
