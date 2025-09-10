use sd21w;

create table calendars(
    id INT AUTO_INCREMENT,
    fulldate DATE UNIQUE,
    day TINYINT NOT NULL,
    month TINYINT not null,
    quarter tinyint not null,
    year int not null,
    PRIMARY KEY (id));