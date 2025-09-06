package murach.business;

public class User {
  private String firstName;
  private String lastName;
  private String email;

  public User() {}
  public User(String f, String l, String e){ this.firstName=f; this.lastName=l; this.email=e; }

  public String getFirstName(){ return firstName; }
  public void setFirstName(String v){ this.firstName=v; }
  public String getLastName(){ return lastName; }
  public void setLastName(String v){ this.lastName=v; }
  public String getEmail(){ return email; }
  public void setEmail(String v){ this.email=v; }
}
