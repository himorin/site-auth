/*
CREATE DATABASE siteauth;
GRANT delete,insert,lock tables,select,update,drop,create,index,references,CREATE TEMPORARY TABLES, alter on siteauth.* to siteauth@localhost identified by 'XXX';
*/

CREATE TABLE site (
  sid              int UNSIGNED NOT NULL UNIQUE AUTO_INCREMENT    ,
  domain           text         NOT NULL                          ,
  storage          text         NOT NULL                          ,
  description      text             NULL                          
) DEFAULT CHARSET=utf8;

CREATE TABLE user (
  uid              int UNSIGNED NOT NULL UNIQUE AUTO_INCREMENT    ,
  email            text         NOT NULL                          ,
  totp             text             NULL                          
) DEFAULT CHARSET=utf8;

CREATE TABLE authcode (
  uid              int UNSIGNED NOT NULL                          ,
  type             ENUM('email','cookie') NOT NULL                ,
  dt               DATETIME     NOT NULL                          ,
  data             text         NOT NULL                          
) DEFAULT CHARSET=utf8;

CREATE TABLE authdata (
  uid              int UNSIGNED NOT NULL                          ,
  type             ENUM('totp', 'passkey') NOT NULL               ,
  data             text         NOT NULL                          
) DEFAULT CHARSET=utf8;

CREATE TABLE group (
  gid              int UNSIGNED NOT NULL UNIQUE AUTO_INCREMENT    ,
  name             text         NOT NULL                          ,
  description      text             NULL                          
) DEFAULT CHARSET=utf8;

CREATE TABLE groupmap (
  uid              int UNSIGNED NOT NULL                          ,
  gid              int UNSIGNED NOT NULL                          
) DEFAULT CHARSET=utf8;

CREATE TABLE allowlist (
  sid              int UNSIGNED NOT NULL                          ,
  gid              int UNSIGNED NOT NULL                          ,
  path             text         NOT NULL                          
) DEFAULT CHARSET=utf8;

CREATE TABLE admin (
  global           ENUM('T','F') NOT NULL                         ,
  sid              int UNSIGNED NOT NULL                          ,
  uid              int UNSIGNED NOT NULL                          
) DEFAULT CHARSET=utf8;
