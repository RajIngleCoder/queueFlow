import 'dart:async';
import 'package:flutter/material.dart';

class QueuePerson {
  final String id;
  final String name;
  final String type;
  int position;
  String status; // 'waiting' | 'served'

  QueuePerson({
    required this.id,
    required this.name,
    required this.type,
    required this.position,
    this.status = 'waiting',
  });
}

class AppState extends ChangeNotifier {
  // ─── Singleton ───────────────────────────────────────────
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal() {
    _initializeQueue();
  }

  // ─── Credentials ─────────────────────────────────────────
  static const _credentials = {
    'raj': {'password': 'raj123', 'role': 'user'},
    'techhub': {'password': 'owner123', 'role': 'owner'},
  };

  String? loggedInUser;
  String? loggedInRole;

  String? login(String username, String password) {
    final user = _credentials[username.toLowerCase()];
    if (user != null && user['password'] == password) {
      loggedInUser = username.toLowerCase();
      loggedInRole = user['role'];
      _initializeQueue();
      return user['role'];
    }
    return null; // invalid
  }

  void logout() {
    loggedInUser = null;
    loggedInRole = null;
    _initializeQueue();
  }

  // ─── Stalls ──────────────────────────────────────────────
  final List<Map<String, dynamic>> stalls = [
    {
      'id': 's1',
      'name': 'Tech Hub Support',
      'category': 'Support',
      'status': 'ACCEPTING',
      'waitTime': '3m',
      'lineCount': 9,
      'icon': '🖥️',
      'bgColor': 0xffe8f0fb,
      'statusType': 'open',
    },
    {
      'id': 's2',
      'name': 'Blue Bottle Coffee',
      'category': 'Food & Drink',
      'status': 'BUSY',
      'waitTime': '4m',
      'lineCount': 5,
      'icon': '☕',
      'bgColor': 0xfffff3e0,
      'statusType': 'busy',
    },
    {
      'id': 's3',
      'name': 'Gadget Zone',
      'category': 'Retail',
      'status': 'ACCEPTING',
      'waitTime': '5m',
      'lineCount': 3,
      'icon': '📱',
      'bgColor': 0xffe8f5e9,
      'statusType': 'open',
    },
  ];

  // ─── Queue Data ───────────────────────────────────────────
  // 8 people ahead of Raj, Raj at position 9
  List<QueuePerson> _queue = [];
  List<QueuePerson> _servedTickets = [];
  bool rajJoined = false;

  void _initializeQueue() {
    _autoServeTimer?.cancel();
    _startAutoServeTimer();

    _queue = [
      QueuePerson(id: 'p1', name: 'James L.', type: 'Tech Support', position: 1),
      QueuePerson(id: 'p2', name: 'Priya K.', type: 'Takeaway', position: 2),
      QueuePerson(id: 'p3', name: 'Mike S.', type: 'Bulk Order', position: 3),
      QueuePerson(id: 'p4', name: 'Anita R.', type: 'General Query', position: 4),
      QueuePerson(id: 'p5', name: 'Tom H.', type: 'VIP Support', position: 5),
      QueuePerson(id: 'p6', name: 'Sara M.', type: 'Normal', position: 6),
      QueuePerson(id: 'p7', name: 'Dev P.', type: 'Takeaway', position: 7),
      QueuePerson(id: 'p8', name: 'Lina C.', type: 'General Query', position: 8),
      QueuePerson(id: 'raj', name: 'Raj Sharma', type: 'Tech Support', position: 9),
    ];

    _servedTickets = [
      QueuePerson(id: 'h1', name: 'Rahul V.', type: 'Dine-in', position: 0, status: 'served'),
      QueuePerson(id: 'h2', name: 'Sophia G.', type: 'Tech Support', position: 0, status: 'served'),
      QueuePerson(id: 'h3', name: 'Kevin B.', type: 'Takeaway', position: 0, status: 'served'),
    ];

    rajJoined = true; // Raj is pre-joined for demo
    notifyListeners();
  }

  List<QueuePerson> get waitingQueue =>
      _queue.where((p) => p.status == 'waiting').toList()
        ..sort((a, b) => a.position.compareTo(b.position));

  List<QueuePerson> get servedTickets => _servedTickets.reversed.toList();

  QueuePerson? get rajTicket => _queue.firstWhere(
        (p) => p.id == 'raj',
        orElse: () => QueuePerson(id: '', name: '', type: '', position: 0),
      );

  int get rajPosition => rajTicket?.position ?? 0;

  int get usersAheadOfRaj {
    final list = waitingQueue;
    int count = 0;
    for (final p in list) {
      if (p.id == 'raj') break;
      count++;
    }
    return count;
  }

  int get estimatedWaitMins => usersAheadOfRaj * 3;

  QueuePerson? get currentlyServing {
    final list = waitingQueue;
    return list.isNotEmpty ? list.first : null;
  }

  // ─── Auto-serve Timer (every 2.5 mins) ───────────────────
  Timer? _autoServeTimer;

  void _startAutoServeTimer() {
    _autoServeTimer = Timer.periodic(const Duration(seconds: 60), (_) {
      serveNext(auto: true);
    });
  }

  void serveNext({bool auto = false}) {
    final list = waitingQueue;
    if (list.isEmpty) return;

    final first = list.first;
    if (first.id == 'raj') {
      // Raj is at the front — don't auto-serve him
      if (auto) return;
    }

    first.status = 'served';
    _servedTickets.add(first);
    
    // Shift all remaining positions down by 1
    for (final p in _queue) {
      if (p.status == 'waiting' && p.position > first.position) {
        p.position -= 1;
      }
    }
    notifyListeners();
  }

  void updateStallStatus(String status) {
    stalls[0]['status'] = status;
    stalls[0]['statusType'] = status == 'ACCEPTING' ? 'open' : 'busy';
    notifyListeners();
  }

  void updateWaitTime(int mins) {
    stalls[0]['waitTime'] = '${mins}m';
    notifyListeners();
  }

  void joinQueue(String stallId) {
    rajJoined = true;
    notifyListeners();
  }

  @override
  void dispose() {
    _autoServeTimer?.cancel();
    super.dispose();
  }
}
