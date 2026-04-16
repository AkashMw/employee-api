class MetricsController < ApplicationController

    def country
        country = params[:country]
        employees = Employee.where("lower(country) = ?", country.downcase)
        average_salary = employees.average(:salary)
        render json: { country: country, average_salary: average_salary }, status: :ok
    end

    def job
        title = params[:title]
        employees = Employee.where("lower(job_title) = ?", title.downcase)
        average_salary = employees.average(:salary)
        render json: { job_title: title, average_salary: average_salary }, status: :ok
    end
end
