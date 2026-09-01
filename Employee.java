public class Employee
{
	private int empId;
	private String empName;
	private float empSalary;
	 
	public void setempId(int eId)
	{
		this.empId=eId;
	}	
	public void setempName(String eName)
	{
		this.empName=eName;
	}
    public void setempSalary(float eSalary)
    {
        this.empSalary=eSalary;
    }
    public int getempId()
    {
        return empId;
    }
    public String getempName()
	{
		return empName;
	}
    public float getempSalary()
    {
        return empSalary;
	}
}	