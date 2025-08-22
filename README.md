# WebGuard - Advanced PHP Login and User Management

**WebGuard – Advanced PHP Login and User Management** is a PHP application, written on CodeIgniter 4 framework with mysql database, which allows you to better manage your users and permissions. The application is also a useful script for developers who want to save many development hours when creating a framework from scratch.

## 📦 Installation
I renamed the "example.env" file to just ".env".<br>
Open and edit the fields below and save.
```sh
app.baseURL = 'http://localhost:8080'

database.default.hostname = localhost or enter_database_host
database.default.database = enter_database_name
database.default.username = enter_database_username
database.default.password = enter_database_password
```
```sh
composer install
```
```sh
php spark migrate
```
```sh
php spark db:seed DataSeeder
```
```sh
php spark serve
```

## 🔑 Access Credentials

To access, use the default username **admin@admin.com** and the password **12345678**

## 📖 Documentation

For more details, refer to the [Official Documentation](https://eduardofiorini.com/documentation/webguard/).
## 🐛 Bug Fixes

To point out bug fixes [Open a ticket here](https://github.com/eduardofiorini/webguard/issues).

## 🛠️ Support and Suggestions
For support and questions [Open a ticket here](https://codecanyon.net/user/eduardofiorini).


