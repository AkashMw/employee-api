# Employee API

A production-ready RESTful API built with Ruby on Rails (API mode) to manage employees, calculate salaries, and provide salary insights.

---

## Features

### 1. Employee CRUD

- Create, read, update, and delete employees
- Each employee has:
  - Full name
  - Job title
  - Country
  - Salary

### 2. Salary Calculation

- Calculate deductions and net salary based on country:
  - _India_ → 10% TDS
  - _United States_ → 12% TDS
  - _Other countries_ → No deduction

### 3. Salary Metrics

- Salary statistics by country:
  - Minimum
  - Maximum
  - Average

- Average salary by job title

---

## Tech Stack

- Ruby on Rails (API mode)
- SQLite (database)
- RSpec (testing)

---

## Setup Instructions

### 1. Clone the repository

bash
git clone <repo-url>
cd employee_api

### 2. Install dependencies

bash
bundle install

### 3. Setup database

bash
rails db:create
rails db:migrate

### 4. Run the server

bash
rails server

---

## Running Tests

bash
bundle exec rspec

---

## TDD Approach

This project follows strict Test-Driven Development:

1. Write failing tests
2. Implement minimal code to pass
3. Refactor safely

## Author

Akash Rajput

---
