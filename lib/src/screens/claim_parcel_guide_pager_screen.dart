import 'package:flutter/material.dart';

class ClaimParcelGuidePagerScreen extends StatefulWidget {
  const ClaimParcelGuidePagerScreen({Key? key}) : super(key: key);

  @override
  State<ClaimParcelGuidePagerScreen> createState() =>
      _ClaimParcelGuidePagerScreenState();
}

class _ClaimParcelGuidePagerScreenState
    extends State<ClaimParcelGuidePagerScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<StepData> _steps = [
    StepData(
      stepNumber: 1,
      title: 'Find Your Tracking Number',
      description:
          'Open the e-commerce app where you placed your order (e.g., Taobao) and look for the tracking (reference) number.',
      imagePath: 'assets/images/step1.png',
    ),
    StepData(
      stepNumber: 2,
      title: 'Copy & Paste Tracking Number',
      description:
          'Copy the tracking number and paste it into the search bar on the HLH Express app. (This applies only to parcels received with an unidentified owner.)',
      imagePath: 'assets/images/step2.png',
    ),
    StepData(
      stepNumber: 3,
      title: 'Click Claim Parcel',
      description:
          'Tap on the "Claim Parcel" button to proceed with claiming your package.',
      imagePath: 'assets/images/step3.png',
    ),
    StepData(
      stepNumber: 4,
      title: 'Submit Your Request',
      description:
          'Ensure "Claim Parcel" is selected (it should be selected by default), then click Submit Issue.',
      imagePath: 'assets/images/step4.png',
    ),
    StepData(
      stepNumber: 5,
      title: 'All Done!',
      description:
          'You\'re all set. You will be notified once your request is processed.',
      imagePath: 'assets/images/step5.png',
      isLastStep: true,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _steps.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF2D3142)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'How to Claim Your Parcel',
          style: TextStyle(
            color: Color(0xFF2D3142),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Page indicator
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _steps.length,
                (index) => _buildPageIndicator(index),
              ),
            ),
          ),
          // PageView
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: _steps.length,
              itemBuilder: (context, index) {
                return _buildStepPage(_steps[index]);
              },
            ),
          ),
          // Navigation buttons
          _buildNavigationButtons(),
        ],
      ),
    );
  }

  Widget _buildPageIndicator(int index) {
    final isActive = _currentPage == index;
    final isPassed = _currentPage > index;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 32 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isPassed
            ? const Color(0xFF10B981)
            : isActive
                ? const Color(0xFF3B82F6)
                : const Color(0xFFE5E7EB),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildStepPage(StepData step) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          // Step number badge
          Center(
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: step.isLastStep
                      ? [const Color(0xFF10B981), const Color(0xFF059669)]
                      : [const Color(0xFF3B82F6), const Color(0xFF2563EB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: (step.isLastStep
                            ? const Color(0xFF10B981)
                            : const Color(0xFF3B82F6))
                        .withOpacity(0.3),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  '${step.stepNumber}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Title
          Text(
            step.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF2D3142),
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 16),
          // Description
          Text(
            step.description,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color(0xFF2D3142).withOpacity(0.7),
              fontSize: 16,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 32),
          // Screenshot container
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.45,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                step.imagePath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFFF1F3F5),
                          const Color(0xFFE5E7EB),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            step.isLastStep
                                ? Icons.check_circle_outline
                                : Icons.image_outlined,
                            size: 64,
                            color: const Color(0xFF2D3142).withOpacity(0.3),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Step ${step.stepNumber} Screenshot',
                            style: TextStyle(
                              color: const Color(0xFF2D3142).withOpacity(0.5),
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Help note for last step
          if (step.isLastStep) _buildSuccessNote(),
        ],
      ),
    );
  }

  Widget _buildSuccessNote() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFD1FAE5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF10B981),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Request Submitted!',
                  style: TextStyle(
                    color: Color(0xFF065F46),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'We\'ll notify you once your parcel claim is processed.',
                  style: TextStyle(
                    color: const Color(0xFF065F46).withOpacity(0.8),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Previous button
            if (_currentPage > 0)
              Expanded(
                child: OutlinedButton(
                  onPressed: _previousPage,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(
                      color: Color(0xFF3B82F6),
                      width: 2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.arrow_back, color: Color(0xFF3B82F6)),
                      SizedBox(width: 8),
                      Text(
                        'Previous',
                        style: TextStyle(
                          color: Color(0xFF3B82F6),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (_currentPage > 0 && _currentPage < _steps.length - 1)
              const SizedBox(width: 12),
            // Next/Done button
            Expanded(
              child: ElevatedButton(
                onPressed: _currentPage < _steps.length - 1
                    ? _nextPage
                    : () {
                        Navigator.pop(context);
                      },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: _currentPage == _steps.length - 1
                      ? const Color(0xFF10B981)
                      : const Color(0xFF3B82F6),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _currentPage == _steps.length - 1 ? 'Done' : 'Next',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      _currentPage == _steps.length - 1
                          ? Icons.check
                          : Icons.arrow_forward,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StepData {
  final int stepNumber;
  final String title;
  final String description;
  final String imagePath;
  final bool isLastStep;

  StepData({
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.imagePath,
    this.isLastStep = false,
  });
}
