class AuthService {
  // Simulate a simple in-memory database
  static final Map<String, Map<String, dynamic>> _users = {};
  static Map<String, dynamic>? _currentUser;

  AuthService() {
    // Initialize with sample user for testing
    if (_users.isEmpty) {
      _users['user_sample'] = {
        'uid': 'user_sample',
        'fullName': 'Demo User',
        'email': 'demo@example.com',
        'password': 'Demo123456',
        'phone': '081234567890',
        'bio': 'Software Developer',
        'photoUrl': '',
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      };
    }
  }

  // Get current user
  Map<String, dynamic>? getCurrentUser() {
    return _currentUser;
  }

  // Stream to listen to auth changes
  Stream<Map<String, dynamic>?> get authStateChanges {
    return Stream.periodic(const Duration(milliseconds: 100), (_) {
      return _currentUser;
    }).distinct();
  }

  // Register with email and password
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      // Validate inputs
      if (email.isEmpty || password.isEmpty || fullName.isEmpty) {
        throw 'Semua field harus diisi';
      }

      if (!email.contains('@')) {
        throw 'Format email tidak valid';
      }

      if (password.length < 6) {
        throw 'Password minimal 6 karakter';
      }

      if (fullName.length < 3) {
        throw 'Nama minimal 3 karakter';
      }

      // Check if email already exists
      final existingUser = _users.values.firstWhere(
        (user) => user['email'] == email,
        orElse: () => {},
      );

      if (existingUser.isNotEmpty) {
        throw 'Email sudah terdaftar';
      }

      // Create new user
      final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      final userData = {
        'uid': userId,
        'fullName': fullName,
        'email': email,
        'phone': '',
        'bio': '',
        'photoUrl': '',
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
        'password': password,
      };

      // Save user
      _users[userId] = userData;

      // Auto login
      _currentUser = userData;

      return userData;
    } catch (e) {
      throw e.toString();
    }
  }

  // Login with email and password
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      if (email.isEmpty || password.isEmpty) {
        throw 'Email dan password harus diisi';
      }

      // Find user by email
      final user = _users.values.firstWhere(
        (user) => user['email'] == email,
        orElse: () => {},
      );

      if (user.isEmpty) {
        throw 'Pengguna tidak ditemukan';
      }

      if (user['password'] != password) {
        throw 'Password salah';
      }

      // Save current user
      _currentUser = Map<String, dynamic>.from(user);

      return _currentUser!;
    } catch (e) {
      throw e.toString();
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      _currentUser = null;
    } catch (e) {
      throw 'Error logging out: $e';
    }
  }

  // Get user profile
  Future<Map<String, dynamic>?> getUserProfile(String uid) async {
    try {
      final user = _users[uid];
      if (user != null) {
        return Map<String, dynamic>.from(user);
      }
      return null;
    } catch (e) {
      throw 'Error getting user profile: $e';
    }
  }

  // Update user profile
  Future<void> updateUserProfile({
    required String uid,
    required Map<String, dynamic> data,
  }) async {
    try {
      final user = _users[uid];
      if (user != null) {
        final updatedUser = Map<String, dynamic>.from(user);
        updatedUser.addAll(data);
        updatedUser['updatedAt'] = DateTime.now().toIso8601String();

        _users[uid] = updatedUser;

        // Update current user if it's the logged in user
        if (_currentUser != null && _currentUser!['uid'] == uid) {
          _currentUser = updatedUser;
        }
      }
    } catch (e) {
      throw 'Error updating user profile: $e';
    }
  }

  // Simple update profile for current user
  Future<void> updateProfile({
    required String fullName,
    required String phone,
    required String bio,
  }) async {
    try {
      if (_currentUser != null) {
        _currentUser!['fullName'] = fullName;
        _currentUser!['phone'] = phone;
        _currentUser!['bio'] = bio;
        _currentUser!['updatedAt'] = DateTime.now().toIso8601String();

        // Also update in _users map
        final uid = _currentUser!['uid'];
        _users[uid] = Map<String, dynamic>.from(_currentUser!);
      }
    } catch (e) {
      throw 'Error updating profile: $e';
    }
  }
}
