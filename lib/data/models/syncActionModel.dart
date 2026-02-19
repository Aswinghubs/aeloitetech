class SyncAction {
  final String id;
  final String type;
  final Map<String, dynamic> payload;
  final int retryCount;
  final String idempotencyKey;

  SyncAction({
    required this.id,
    required this.type,
    required this.payload,
    required this.retryCount,
    required this.idempotencyKey,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'payload': payload,
    'retryCount': retryCount,
    'idempotencyKey': idempotencyKey,
  };

  factory SyncAction.fromJson(Map json) => SyncAction(
    id: json['id'],
    type: json['type'],
    payload: Map<String, dynamic>.from(json['payload']),
    retryCount: json['retryCount'],
    idempotencyKey: json['idempotencyKey'],
  );
}
