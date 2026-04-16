require 'rails_helper'

RSpec.describe "Metrics", type: :request do
  describe "GET /metrics/country/:country" do
    it "returns average salary for a country" do
      Employee.create(full_name: "John Doe", job_title: "Software Engineer", country: "India", salary: 100000)
      Employee.create(full_name: "Jane Doe", job_title: "Software Engineer", country: "India", salary: 120000)
      Employee.create(full_name: "Bob Smith", job_title: "Software Engineer", country: "USA", salary: 150000)
      get "/metrics/country/India"
      json = JSON.parse(response.body)
      expect(json["average_salary"]).to eq(110000)
      get "/metrics/country/USA"
      json = JSON.parse(response.body)
      expect(json["average_salary"]).to eq(150000)
    end
  end
  describe "GET /metrics/job/:title" do
      it "returns average salary for a job title" do
        Employee.create(full_name: "John Doe", job_title: "Engineer", country: "India", salary: 100000)
        Employee.create(full_name: "Jane Doe", job_title: "Engineer", country: "India", salary: 120000)
        get "/metrics/job/Engineer"
        json = JSON.parse(response.body)
        expect(json["average_salary"]).to eq(110000)
      end
  end
end
