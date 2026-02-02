package com.demo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.demo.dao.DepartmentDao;
import com.demo.model.Department;

@Service
public class DepartmentServiceImpl implements DepartmentService {
	
	
	private DepartmentDao deptdao;
	
	@Autowired
	public DepartmentServiceImpl(DepartmentDao deptdao) {
		this.deptdao = deptdao;
	}

	@Override
	public Department saveDepartment(Department dept) {
		
		return deptdao.save(dept);
	}

	@Override
	public Department updateDepartment(Department dept) {
		
		return deptdao.save(dept);
	}

	@Override
	public Department getDepartmentById(int id) {
		
		return deptdao.findById(id).get();
	}

	@Override
	public void deleteDepartmentById(int id) {
		deptdao.deleteById(id);
		
	}

	@Override
	public List<Department> getAllDepartments() {
		
		return deptdao.findAll();
	}

}
