package com.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.demo.model.Department;
import com.demo.service.DepartmentService;

@Controller
public class DepartmentController {
	
	private DepartmentService service;
	
	public DepartmentController(DepartmentService service) {
		this.service=service;
	}
	
	@GetMapping("/departments")
	public String listDepartments(Model model) {
		model.addAttribute("departments", service.getAllDepartments());
		return "department";
	}
	
	@PostMapping("/departments")
	public String saveDepartment(@ModelAttribute Department department) {
	    service.saveDepartment(department);
	    return "redirect:/departments";
	}
	
	@GetMapping("/departments/newdept")
	public String showAddDeptForm(Model model) {
	    model.addAttribute("department", new Department());
	    return "create_dept";
	}
	
    @GetMapping("/departments/edit/{id}")
    public String showUpdateDeptForm(@PathVariable int id, Model model) {
        model.addAttribute("department", service.getDepartmentById(id));
        return "update_dept";
    }
    
    
    @PostMapping("/departments/{id}")
    public String updateDept(@PathVariable int id,
                             @ModelAttribute("department") Department department) {

        Department existDept = service.getDepartmentById(id);
        existDept.setDeptName(department.getDeptName());
        existDept.setLocation(department.getLocation());

        service.updateDepartment(existDept);
        return "redirect:/departments";
    }
    
    
    @GetMapping("/departments/delete/{id}")
    public String deleteDept(@PathVariable int id) {
        service.deleteDepartmentById(id);
        return "redirect:/departments";
    }



}
