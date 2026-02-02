package com.demo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.demo.dao.DepartmentDao;
import com.demo.dao.EmployeeDao;
import com.demo.model.Department;
import com.demo.model.Employee;

@Service //=@component
public class EmployeeServiceImpl implements EmployeeService {
	
	@Autowired
	private EmployeeDao empdao;
	
	@Autowired
	private DepartmentDao deptdao;

	
	@Autowired
	public EmployeeServiceImpl(EmployeeDao empdao) {
		this.empdao = empdao;
	}
	
	
	@Override
	public Employee saveEmployee(Employee employee) {

	    if (employee.getDept() != null) {

	        int deptId = employee.getDept().getDeptId();

	        Department dept = deptdao.findById(deptId)
	                .orElseThrow(() -> new RuntimeException("Department not found: " + deptId));

	        employee.setDept(dept);
	    }

	    return empdao.save(employee);
	}


	@Override
	public Employee updateEmployee(Employee emp) {
		return empdao.save(emp);
	}

	@Override
	public Employee getEmployeeById(Long id) {
		
		return empdao.findById(id).get();
	}

	@Override
	public void deleteEmployeeById(Long id) {
		empdao.deleteById(id);
		
	}

	@Override
	public List<Employee> getAllEmployees() {
		
		return empdao.findAll();
	}

}
