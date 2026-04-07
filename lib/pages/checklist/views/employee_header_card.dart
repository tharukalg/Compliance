import 'package:flutter/material.dart';

class EmployeeHeaderCard extends StatelessWidget {
  final String name;
  final String employeeId;
  final String callingName;

  
  final Color primaryBlue = const Color(0xFF2193b0);
  final Color secondaryBlue = const Color(0xFF6dd5ed);

  const EmployeeHeaderCard({
    super.key,
    required this.name,
    required this.employeeId,
    required this.callingName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        
        color: Colors.white,
        borderRadius: BorderRadius.circular(16), 
        
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          
          Container(
            height: 54, 
            width: 54,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              
              gradient: LinearGradient(
                colors: [primaryBlue, secondaryBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white, 
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person, size: 30, color: Colors.grey.shade400),
              ),
            ),
          ),
          const SizedBox(width: 16), 

          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  callingName,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 18, 
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  name,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13, 
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "ID: $employeeId",
                    style: TextStyle(
                      
                      color: primaryBlue,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}