package com.aadiandjava.dto;

import jakarta.persistence.Column;
import jakarta.persistence.Id;
import lombok.Data;
@Data
public class StudentDto {
	@Id
	private Integer id;
	private String name;
	@Column(unique=true)
	private String email;
	private String qualification;
	private String gender;
	private String course;
	private String timings;
	private String address;
	private String mobileNo;
	private String courseDuration;


}
