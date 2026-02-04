import '../models/user_model.dart';

class MockUsers {
  static final User currentUser = User(
    id: 'usr_001',
    email: 'rajesh@sharmaelectronics.in',
    profile: UserProfile(
      ownerName: 'Rajesh Sharma',
      businessName: 'Sharma Electronics',
      businessType: 'electronics',
      phone: '+91 98765 43210',
      gstin: '27AADCS1234F1ZH',
      address: Address(
        line1: 'Shop No 42, Main Market',
        line2: 'Opposite Railway Station',
        city: 'Mumbai',
        state: 'Maharashtra',
        stateCode: '27',
        pincode: '400001',
      ),
    ),
  );
}
