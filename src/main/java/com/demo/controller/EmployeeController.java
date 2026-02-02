package com.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.demo.model.Department;
import com.demo.model.Employee;
import com.demo.service.DepartmentService;
import com.demo.service.DepartmentServiceImpl;
import com.demo.service.EmployeeService;

@Controller
public class EmployeeController {
	
	 @Autowired
	    private EmployeeService service;

	    @Autowired
	    private DepartmentService deptService;
	    
	    @Autowired
		public EmployeeController(EmployeeService service) {
			this.service=service;
		}

	    @GetMapping("/employees")
	    public String listEmployees(Model model) {
	        model.addAttribute("employees", service.getAllEmployees());
	        return "employees";
	    }

	    @GetMapping("/employees/new")
	    public String createEmployeeForm(Model model) {
	        model.addAttribute("employee", new Employee());
	        model.addAttribute("departments", deptService.getAllDepartments()); // ✅ dropdown
	        return "create_employee";
	    }

	    @PostMapping("/employees")
	    public String saveEmployee(@ModelAttribute("employee") Employee employee,
	                               @RequestParam("deptId") int deptId) {

	        Department dept = deptService.getDepartmentById(deptId);
	        employee.setDept(dept);

	        service.saveEmployee(employee);
	        return "redirect:/employees";
	    }

	    @GetMapping("/employees/update/{id}")
	    public String updateEmployeeForm(@PathVariable Long id, Model model) {
	        model.addAttribute("employee", service.getEmployeeById(id));
	        model.addAttribute("departments", deptService.getAllDepartments()); // ✅ for update also
	        return "update_employee";
	    }

	    @PostMapping("/employees/{id}")
	    public String updateEmployee(@PathVariable Long id,
	                                 @ModelAttribute("employee") Employee employee,
	                                 @RequestParam("deptId") int deptId) {

	        Employee existemp = service.getEmployeeById(id);
	        existemp.setFirstName(employee.getFirstName());
	        existemp.setLastName(employee.getLastName());
	        existemp.setEmail(employee.getEmail());

	        Department dept = deptService.getDepartmentById(deptId);
	        existemp.setDept(dept);

	        service.updateEmployee(existemp);
	        return "redirect:/employees";
	    }

	    @GetMapping("/employee/delete/{id}")
	    public String deleteEmployeeForm(@PathVariable Long id) {
	        service.deleteEmployeeById(id);
	        return "redirect:/employees";
	    }
	    
}
