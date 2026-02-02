package com.demo.service;

import java.util.List;

import com.demo.model.Department;

public interface DepartmentService {
	
	Department saveDepartment(Department dept);

	Department updateDepartment(Department dept);

	Department getDepartmentById(int id);

	void deleteDepartmentById(int id);

	List<Department> getAllDepartments();

}
