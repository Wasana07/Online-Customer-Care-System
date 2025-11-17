package PaymentPackage;

public class PaymentModel {
	private int id;
	private String name;
	private String email;
	private String phoneNumber;
	private String paymentAmount;
	
	public PaymentModel(int id, String name, String email, String phoneNumber, String paymentAmount) {
		super();
		this.id = id;
		this.name = name;
		this.email = email;
		this.phoneNumber = phoneNumber;
		this.paymentAmount = paymentAmount;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getemail() {
		return email;
	}

	public void setCvv(String email) {
		this.email = email;
	}

	public String getphoneNumber() {
		return phoneNumber;
	}

	public void setCardNumber(String phoneNumber) {
		this.phoneNumber = phoneNumber;
	}

	public String getpaymentAmount() {
		return paymentAmount;
	}

	public void setExpireDate(String paymentAmount) {
		this.paymentAmount = paymentAmount;
	}
	
	

}
