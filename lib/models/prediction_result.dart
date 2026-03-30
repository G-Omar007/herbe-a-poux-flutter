class PredictionResult {
  final bool isRagweed;
  final String predictedClass;
  final double confidence;
  final String alerte;
  final Map<String, double> allScores;

  const PredictionResult({
    required this.isRagweed,
    required this.predictedClass,
    required this.confidence,
    required this.alerte,
    required this.allScores,
  });

  factory PredictionResult.fromJson(Map<String, dynamic> json) {
    Map<String, double> scores = {};
    if (json['all_scores'] != null) {
      scores = (json['all_scores'] as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, (v as num).toDouble()));
    }
    return PredictionResult(
      isRagweed:      json['is_ragweed']      as bool? ?? false,
      predictedClass: json['predicted_class'] as String? ?? '',
      confidence:     (json['confidence']     as num?)?.toDouble() ?? 0.0,
      alerte:         json['alerte']          as String? ?? 'AUCUN',
      allScores:      scores,
    );
  }

  String get confidencePercent =>
      '${(confidence * 100).toStringAsFixed(1)} %';
}