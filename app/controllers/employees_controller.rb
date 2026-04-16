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
        @employee = Employee.new(employee_params)
        if @employee.save
            render json: @employee, status: :created
        else
            render json: @employee.errors, status: :unprocessable_entity
        end
    end

    def update
        @employee = Employee.find(params[:id])
        if @employee.update(employee_params)
            render json: @employee, status: :ok
        else
            render json: @employee.errors, status: :unprocessable_entity
        end
    end

    def destroy
        @employee = Employee.find(params[:id])
        @employee.destroy
        head :no_content
    end

    def salary
        @employee = Employee.find(params[:id])
        render json: { gross_salary: @employee.salary, net_salary: @employee.net_salary, deduction: @employee.deduction }, status: :ok
    end

    private

    def employee_params
        params.require(:employee).permit(:full_name, :job_title, :country, :salary)
    end
end
