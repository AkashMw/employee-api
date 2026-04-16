class EmployeesController < ApplicationController

    def index
        @employees = Employee.all
        render json: @employees
    end
    
    def show
        @employee = Employee.find(params[:id])
        render json: @employee
    end



    def create
        @employee = Employee.create(employee_params)
        render json: @employee, status: :created
    end

    def update 
        @employee = Employee.find(params[:id])
        @employee.update(employee_params)
        render json: @employee, status: :ok
    end

    def destroy
        @employee = Employee.find(params[:id])
        @employee.destroy
        head :no_content
    end

    def salary

        @employee = Employee.find(params[:id])
        gross_salary = @employee.salary
        deduction = 0
        if @employee.country.downcase == "india"
            deduction = gross_salary * 0.1
        elsif @employee.country.downcase == "usa"
            deduction = gross_salary * 0.12
        end
        net_salary = gross_salary - deduction
        render json: { gross_salary: gross_salary, net_salary: net_salary, deduction: deduction }, status: :ok
    end
    
    private
    
    def employee_params
        params.require(:employee).permit(:full_name, :job_title, :country, :salary)
    end
end
