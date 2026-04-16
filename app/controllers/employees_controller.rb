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
        net_salary = @employee.salary
        if @employee.country.downcase == "india"
            net_salary *= 0.9
        end 
        render json: { net_salary: net_salary }
    end
    
    private
    
    def employee_params
        params.require(:employee).permit(:full_name, :job_title, :country, :salary)
    end
end
