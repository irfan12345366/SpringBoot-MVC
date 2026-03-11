package com.aadiandjava.service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.aadiandjava.dto.StudentDto;
import com.aadiandjava.entity.Student;
import com.aadiandjava.repo.StudentRepository;

@Service
public class StudentService {
	@Autowired
	StudentRepository repository;
	
	public String saveStudent(Student student) {
		
		if(student.getCourse().equals("Full Stack Java") || student.getCourse().equals("Full Stack Python")) {
			student.setCourseDuration("6 Month");
		}else if(student.getCourse().equals("Core Java") || student.getCourse().equals("Core Python")) {
			student.setCourseDuration("1 Month");
		}else {
			student.setCourseDuration("2 Month");
		}
		
		repository.save(student);
		return "Student Saved success";
	}
	public List<StudentDto> getAll() {
		List<Student> students=repository.findAll();
		List<StudentDto> dtoStudents= new ArrayList<>();
		for(Student student: students) {
			StudentDto dto=new StudentDto();
			BeanUtils.copyProperties(student, dto);
			dto.setTimings(Arrays.toString(student.getTimings()));
			dtoStudents.add(dto);
		}
		return dtoStudents;
	}
	public Student getStudentById(int id) {
		Student student=null;
		Optional<Student> op =repository.findById(id);
		if(op.isPresent()) {
			student=op.get();
		}
		return student;
	}
	public void deleteById(int id) {
		repository.deleteById(id);
	}
	
	
	

}
