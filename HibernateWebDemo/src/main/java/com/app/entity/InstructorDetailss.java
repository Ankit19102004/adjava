package com.app.entity;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;

@Entity
@Table
public class InstructorDetailss {
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	private int id;
	@Column
	private String youtube_channel;
	@Column
	private String hobby;
	@OneToOne(mappedBy="instructorDetails",cascade=CascadeType.ALL)
	private Instructorr instructor;
	
	public InstructorDetailss() {}

	public InstructorDetailss(String youtube_channel, String hobby, Instructorr instructor) {
		super();
		this.youtube_channel = youtube_channel;
		this.hobby = hobby;
		this.instructor = instructor;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getYoutube_channel() {
		return youtube_channel;
	}

	public void setYoutube_channel(String youtube_channel) {
		this.youtube_channel = youtube_channel;
	}

	public String getHobby() {
		return hobby;
	}

	public void setHobby(String hobby) {
		this.hobby = hobby;
	}

	public Instructorr getInstructor() {
		return instructor;
	}

	public void setInstructor(Instructorr instructor) {
		this.instructor = instructor;
	}

	@Override
	public String toString() {
		return "InstructorDetails [id=" + id + ", youtube_channel=" + youtube_channel + ", hobby=" + hobby
				+ ", instructor=" + instructor + "]";
	}
	
	
}
