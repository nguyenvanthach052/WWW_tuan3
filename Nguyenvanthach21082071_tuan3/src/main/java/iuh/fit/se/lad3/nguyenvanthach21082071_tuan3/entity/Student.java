package iuh.fit.se.lad3.nguyenvanthach21082071_tuan3.entity;

import java.io.Serializable;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class Student implements Serializable {
    private static final long serialVersionUID = 1L;

    private String firstName, lastName, email, mobileNumber, gender;
    private String address, city, pinCode, state, country, course;
    private List<String> hobbies = new ArrayList<>();
    private LocalDate birthdate;

    public Student() {}

    // Getters / Setters
    public String getFirstName() { return firstName; }
    public void setFirstName(String v) { this.firstName = v; }
    public String getLastName() { return lastName; }
    public void setLastName(String v) { this.lastName = v; }
    public String getEmail() { return email; }
    public void setEmail(String v) { this.email = v; }
    public String getMobileNumber() { return mobileNumber; }
    public void setMobileNumber(String v) { this.mobileNumber = v; }
    public String getGender() { return gender; }
    public void setGender(String v) { this.gender = v; }
    public String getAddress() { return address; }
    public void setAddress(String v) { this.address = v; }
    public String getCity() { return city; }
    public void setCity(String v) { this.city = v; }
    public String getPinCode() { return pinCode; }
    public void setPinCode(String v) { this.pinCode = v; }
    public String getState() { return state; }
    public void setState(String v) { this.state = v; }
    public String getCountry() { return country; }
    public void setCountry(String v) { this.country = v; }
    public String getCourse() { return course; }
    public void setCourse(String v) { this.course = v; }
    public List<String> getHobbies() { return hobbies; }
    public void setHobbies(List<String> v) { this.hobbies = v == null ? new ArrayList<>() : v; }
    public LocalDate getBirthdate() { return birthdate; }
    public void setBirthdate(LocalDate v) { this.birthdate = v; }
}
