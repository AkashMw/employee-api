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
end
