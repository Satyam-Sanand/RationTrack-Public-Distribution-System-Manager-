package com.rationtrack.model;

import java.sql.Timestamp;

public class Beneficiary {

	private int id;
	private String rationCardNo;
	private String headName;
	private String address;
	private String wardNo;
	private String category; // APL, BPL, AAY
	private int familyMembers;
	private String mobile;
	private String aadharNo;
	private boolean isActive;
	private Timestamp registeredOn;

	public Beneficiary() {
	}

	public Beneficiary(String rationCardNo, String headName, String address, String wardNo, String category,
			int familyMembers, String mobile, String aadharNo) {
		this.rationCardNo = rationCardNo;
		this.headName = headName;
		this.address = address;
		this.wardNo = wardNo;
		this.category = category;
		this.familyMembers = familyMembers;
		this.mobile = mobile;
		this.aadharNo = aadharNo;
		this.isActive = true;
	}

	// ---- Getters & Setters ----

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getRationCardNo() {
		return rationCardNo;
	}

	public void setRationCardNo(String rationCardNo) {
		this.rationCardNo = rationCardNo;
	}

	public String getHeadName() {
		return headName;
	}

	public void setHeadName(String headName) {
		this.headName = headName;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getWardNo() {
		return wardNo;
	}

	public void setWardNo(String wardNo) {
		this.wardNo = wardNo;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public int getFamilyMembers() {
		return familyMembers;
	}

	public void setFamilyMembers(int familyMembers) {
		this.familyMembers = familyMembers;
	}

	public String getMobile() {
		return mobile;
	}

	public void setMobile(String mobile) {
		this.mobile = mobile;
	}

	public String getAadharNo() {
		return aadharNo;
	}

	public void setAadharNo(String aadharNo) {
		this.aadharNo = aadharNo;
	}

	public boolean isActive() {
		return isActive;
	}

	public void setActive(boolean active) {
		isActive = active;
	}

	public Timestamp getRegisteredOn() {
		return registeredOn;
	}

	public void setRegisteredOn(Timestamp registeredOn) {
		this.registeredOn = registeredOn;
	}
}
