# Project Website
## Tech Stack
**Backend:** PHP, Laravel framework
**Frontend:** HTML, CSS, Bootstrap framework
**Database:** MySQL
**Web Server:** XamPP
**IDE:** Visual Studio Code
## Installation
**Install XamPP:** refer to link https://www.apachefriends.org/download.html

**Install Composer:** refer to link https://getcomposer.org/download/

**Copy project:** Move project into folder C:\xampp\htdocs

**Create file .env:** Rename file .env.example to .env in source code

**Create database:** On XamPP, click on Admin button at MySQL section then create database with name same as database name in .env file. Import .sql file in database folder into created database

**Edit file httpd-vhosts.conf:**
Open file C:\xampp\apache\conf\extra\httpd-vhosts.conf with VSCode then add following lines at the end of the file:
```bash
<VirtualHost *:80>
DocumentRoot "C:\xampp\htdocs\project_name\public"
ServerAdmin localhost
<Directory "C:\xampp\htdocs\project_name">
Options Indexes FollowSymLinks
AllowOverride All
Require all granted
</Directory>
</VirtualHost>
```

**Run command to install libraries and generate key:** On XamPP, click on Shell button
```bash
cd C:\xampp\htdocs\project_name
composer install --ignore-platform-reqs
php artisan key:generate
```

## Source code management
**Install Git and GitBash:** refer to link https://funix.edu.vn/chi.../cai-dat-git-va-git-bash-windows/

**Generate SSH key:** refer to link https://phoenixnap.com/kb/generate-ssh-key-windows-10

**Commands:**
```bash
git status
git add .
git commit -m"message"
git push origin master
git checkout branch
git branch
```

**Remove all file .git in src:**
```bash
cd C:\xampp\htdocs\project_name
for /r %i in (.git*) do del /s /q "%i"
```