require 'rails_helper'

RSpec.describe "Employees API", type: :request do
  describe "POST /employees" do
    it "creates a new employee" do
      employee_params = {
        full_name: "John Doe",
        job_title: "Software Engineer",
        country: "India",
        salary: 100000
      }
      post "/employees", params: { employee: employee_params }
      expect(response).to have_http_status(:created)
    end
  end
  describe "GET /employees" do
    it "returns a list of employees" do
      get "/employees"
      expect(response).to have_http_status(:ok)
    end
  end
  describe "GET /employees/:id" do
    it "returns a specific employee" do
      employee = Employee.create(full_name: "John Doe", job_title: "Software Engineer", country: "India", salary: 100000)
      get "/employees/#{employee.id}"
      expect(response).to have_http_status(:ok)
    end
  end
    describe "PUT /employees/:id" do
    it "updates a specific employee" do
      employee = Employee.create(full_name: "John Doe", job_title: "Software Engineer", country: "India", salary: 100000)
      updated_params = {
        full_name: "John Doe Updated",
        job_title: "Senior Software Engineer",
        country: "India",
        salary: 120000
      }
      put "/employees/#{employee.id}", params: { employee: updated_params }
      expect(response).to have_http_status(:ok)
    end
  end
  describe "DELETE /employees/:id" do
    it "deletes a specific employee" do
      employee = Employee.create(full_name: "John Doe", job_title: "Software Engineer", country: "India", salary: 100000)
      delete "/employees/#{employee.id}"
      expect(response).to have_http_status(:no_content)
    end
  end

  describe "GET /employees/:id/salary" do
    it "it calculates net salary for india" do
      employee = Employee.create(full_name: "John Doe", job_title: "Software Engineer", country: "India", salary: 100000)
      get "/employees/#{employee.id}/salary"
      json = JSON.parse(response.body)
      expect(json["net_salary"]).to eq(90000)   
    end
    it "it calculates net salary for other countries" do
        employee = Employee.create(full_name: "Jane Doe", job_title: "Software Engineer", country: "USA", salary: 100000)
        get "/employees/#{employee.id}/salary"
        json = JSON.parse(response.body)
        expect(json["net_salary"]).to eq(88000)
        expect(json["deduction"]).to eq(12000)
 
        other_employee = Employee.create(full_name: "Jane Doe", job_title: "Software Engineer", country: "UK", salary: 100000)
        get "/employees/#{other_employee.id}/salary"
        json = JSON.parse(response.body)
        expect(json["net_salary"]).to eq(100000)
        expect(json["deduction"]).to eq(0)
    end
  end
end
