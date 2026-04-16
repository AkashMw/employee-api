class MetricsController < ApplicationController

    def country
        country = params[:country]
        employees = Employee.where("lower(country) = ?", country.downcase)
        average_salary = employees.average(:salary)
        render json: { country: country, average_salary: average_salary }, status: :ok
    end

end
