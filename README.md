# MediSys - Infrastructure

Ce depot contient le docker-compose.yml permettant de lancer l'ensemble des microservices MediSys ainsi que leur base de donnees PostgreSQL commune.

## Prerequis

Les depots suivants doivent etre clones au meme niveau que ce dossier :

medisys-auth/
medisys-patients/
medisys-personnel/
medisys-consultations/
medisys-stats/
medisys-hopitaux/
medisys-infra/

## Lancer le projet

docker-compose up --build

## Services disponibles

Auth : port 3001
Patients : port 3002
Personnel : port 3003
Consultations : port 3004
Stats : port 3005
Hopitaux : port 3006
PostgreSQL : port 5432
