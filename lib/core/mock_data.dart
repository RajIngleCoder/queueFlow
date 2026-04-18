class MockData {
  static const List<Map<String, dynamic>> nearbyStalls = [
    {
      'id': '1',
      'name': 'Blue Bottle Coffee',
      'icon': '☕',
      'bgColor': 0xffe8f5e9, // ~ light green
      'status': 'Fast Move',
      'category': 'Food & Drinks',
      'waitTime': '15 MIN',
      'lineCount': 12,
      'statusType': 'active', // to determine chip styling
    },
    {
      'id': '2',
      'name': 'Main Stage Access',
      'icon': '🎫',
      'bgColor': 0xfffff3e0,
      'status': 'Busy',
      'category': 'Tickets',
      'waitTime': '45 MIN',
      'lineCount': 48,
      'statusType': 'waiting',
    },
    {
      'id': '3',
      'name': 'Ippudo Express',
      'icon': '🍜',
      'bgColor': 0xffe3f2fd,
      'status': 'Fast Move',
      'category': 'Food & Drinks',
      'waitTime': '08 MIN',
      'lineCount': 5,
      'statusType': 'active',
    },
    // Extra mock data as requested
    {
      'id': '4',
      'name': 'Tech Hub Support',
      'icon': '💻',
      'bgColor': 0xfff3e5f5,
      'status': 'Normal',
      'category': 'Support',
      'waitTime': '22 MIN',
      'lineCount': 15,
      'statusType': 'primary',
    },
    {
      'id': '5',
      'name': 'Central Burger & Grill',
      'icon': '🍔',
      'bgColor': 0xffffebee,
      'status': 'Moderate',
      'category': 'Food & Drinks',
      'waitTime': '12 MIN',
      'lineCount': 8,
      'statusType': 'active',
    },
    {
      'id': '6',
      'name': 'The Green Bistro',
      'icon': '🍽️',
      'bgColor': 0xfff1f8e9,
      'status': 'Reservation Only',
      'category': 'Restaurant',
      'waitTime': '30 MIN',
      'lineCount': 4,
      'statusType': 'vip',
    },
  ];

  static const List<Map<String, dynamic>> activeQueues = [
    {
      'id': 'Q1',
      'name': 'Tech Hub Support',
      'location': 'Main Campus, Wing B',
      'position': 4,
      'waitTime': '12m',
      'status': 'On Track',
      'ticketId': '#TH-9921',
      'stallId': '4',
    },
    // Adding extra
    {
      'id': 'Q2',
      'name': 'Blue Bottle Coffee',
      'location': 'Terminal 4, Gate B12',
      'position': 12,
      'waitTime': '18m',
      'status': 'On Track',
      'ticketId': '#BB-102',
      'stallId': '1',
    },
  ];

  static const List<Map<String, dynamic>> queueHistory = [
    {
      'id': 'H1',
      'name': 'City General Clinic',
      'icon': '🏥',
      'date': 'Oct 24, 2023',
      'description': 'General Checkup',
      'status': 'Done',
      'statusType': 'active',
    },
    {
      'id': 'H2',
      'name': 'Federal Credit Union',
      'icon': '🏦',
      'date': 'Oct 18, 2023',
      'description': 'Loan Inquiry',
      'status': 'Cancelled',
      'statusType': 'cancelled',
    },
    {
      'id': 'H3',
      'name': 'The Green Bistro',
      'icon': '🍽️',
      'date': 'Oct 12, 2023',
      'description': 'Table for 2',
      'status': 'Done',
      'statusType': 'active',
    },
    {
      'id': 'H4',
      'name': 'Blue Bottle Coffee',
      'icon': '☕',
      'date': 'Oct 8, 2023',
      'description': 'Takeaway Order',
      'status': 'Done',
      'statusType': 'active',
    },
  ];

  static const List<Map<String, dynamic>> notifications = [
    {
      'id': 'N1',
      'title': 'Priority Update',
      'time': 'Just now',
      'text':
          'You\'re next! Please proceed to the main entrance. Agent Sarah is ready to assist you.',
      'icon': 'speed', // will map to Icons.speed
      'colorType': 'primary',
      'isUnread': true,
    },
    {
      'id': 'N2',
      'title': 'Status Update',
      'time': '12m ago',
      'text':
          'Queue moving faster — your estimated wait time has decreased by 8 minutes.',
      'icon': 'trending_down',
      'colorType': 'secondary',
      'isUnread': true,
    },
    {
      'id': 'N3',
      'title': 'Pickup Ready',
      'time': '45m ago',
      'text':
          'Your items are waiting at Station 4. Use code QF-882 to collect.',
      'icon': 'shopping_bag',
      'colorType': 'tertiary',
      'isUnread': true,
    },
    {
      'id': 'N4',
      'title': 'System',
      'time': '24h ago',
      'text':
          'Welcome to QueueFlow! We\'ll keep you updated on your wait times.',
      'icon': 'info',
      'colorType': 'outline',
      'isUnread': false,
      'isYesterday': true,
    },
  ];
}
