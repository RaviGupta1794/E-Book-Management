package com.entity;

public class User {

	// Instance variables
	private int id;
	private String name;
	private String email;
	private String phoneNumber;
	private String password;
	private String address;
	private String landmark;
	private String city;
	private String state;
	private String pincode;

	public User() {
		super();
		// TODO Auto-generated constructor stub
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	// Getter and Setter for name
	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	// Getter and Setter for email
	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	// Getter and Setter for phoneNumber
	public String getPhoneNumber() {
		return phoneNumber;
	}

	public void setPhoneNumber(String phoneNumber) {
		this.phoneNumber = phoneNumber;
	}

	// Getter and Setter for password
	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	// Getter and Setter for address
	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	// Getter and Setter for landmark
	public String getLandmark() {
		return landmark;
	}

	public void setLandmark(String landmark) {
		this.landmark = landmark;
	}

	// Getter and Setter for city
	public String getCity() {
		return city;
	}

	public void setCity(String city) {
		this.city = city;
	}

	// Getter and Setter for state
	public String getState() {
		return state;
	}

	public void setState(String state) {
		this.state = state;
	}

	// Getter and Setter for pincode
	public String getPincode() {
		return pincode;
	}

	public void setPincode(String pincode) {
		this.pincode = pincode;
	}

	// toString method to display user information
	@Override
	public String toString() {
		return "User{" + "name='" + name + '\'' + ", email='" + email + '\'' + ", phoneNumber='" + phoneNumber + '\''
				+ ", password='" + password + '\'' + ", address='" + address + '\'' + ", landmark='" + landmark + '\''
				+ ", city='" + city + '\'' + ", state='" + state + '\'' + ", pincode='" + pincode + '\'' + '}';
	}

}
