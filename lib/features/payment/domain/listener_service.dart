abstract class ListenerService {
  Future<Map<String, dynamic>> performSale({
    required String transactionId,
    required double amount,
  });

  Future<Map<String, dynamic>> performSaleNoReceipt({
    required String transactionId,
    required double amount,
  });

  Future<Map<String, dynamic>> performPrint({
    required List<Map<String, dynamic>> printLines,
  });

  Future<Map<String, dynamic>> performSettlement();

  Future<Map<String, dynamic>> reprintLastReceipt();
}

