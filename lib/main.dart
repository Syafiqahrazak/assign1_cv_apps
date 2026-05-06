import 'package:flutter/material.dart';

void main() {
  runApp(const NeonResumeApp());
}

class NeonResumeApp extends StatelessWidget {
  const NeonResumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Resume Pika',
      // Switch to a dark theme as the base
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0D0D), // Very dark grey/black
        textTheme: ThemeData.dark().textTheme.apply(
              fontFamily: 'Roboto', // Default sans-serif font
            ),
      ),
      home: const ResumeScreen(),
    );
  }
}

class ResumeScreen extends StatelessWidget {
  const ResumeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // SingleChildScrollView allows the page to scroll if the content is too long for the screen
        child: SingleChildScrollView(
          child: IntrinsicHeight( // Ensures both columns stretch to the same height
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ==========================================
                // LEFT COLUMN (Flex: 2 means it takes 40% of space)
                // ==========================================
                Expanded(
                  flex: 2,
                  child: Container(
                    // A subtle dark gradient for the left panel
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF1A1A2E), Color(0xFF0F0F1A)],
                      ),
                    ),
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        // --- PROFILE PICTURE WITH NEON GLOW ---
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.purpleAccent.withOpacity(0.6),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                            image: const DecorationImage(
                              // Uses your existing asset image
                              image: AssetImage('assets/profile.jpg'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),

                        // --- CONTACT PERSON SECTION ---
                        _buildSectionHeader('CONTACT PERSON'),
                        const SizedBox(height: 16),
                        _buildContactItem(Icons.phone, '011-10605122'),
                        _buildContactItem(Icons.email, 'syafiqahrazak07@gmail.com'),
                        _buildContactItem(Icons.location_on, 'No 27A Kg Parit Terus, Seri Medan,83400 Batu Pahat, Johor'),
                        const SizedBox(height: 40),

                        // --- EDUCATION SECTION ---
                        _buildSectionHeader('EDUCATION'),
                        const SizedBox(height: 16),
                        _buildEducationItem(
                          'Polytecnic Mersing Johor',
                          '(2019-2021)',
                          'Diploma in Digital Information Technology (Digital Technology)\nCGPA: 3.65',
                        ),
                        _buildEducationItem(
                          'Sultan Idris Education University',
                          '(2023-Present)',
                          'Bachelor of Software Engineering (EducationSoftware)',
                        ),
                      ],
                    ),
                  ),
                ),

                // ==========================================
                // RIGHT COLUMN (Flex: 3 means it takes 60% of space)
                // ==========================================
                Expanded(
                  flex: 3,
                  child: Container(
                    color: Colors.black, // Pure black background
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        // --- NAME ---
                        const Text(
                          'NURULAIN SYAFIQAH\nBT ABD RAZAK',
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                            height: 1.1,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // --- JOB TITLE ---
                        _buildSectionHeader('SOFTWARE ENGINEERING'),
                        const SizedBox(height: 24),

                        // --- BIO / ABOUT ---
                        const Text(
                          'Professional with experience in both Human Resourcesand Information Technology, skilled in managing HR systems, employee data, and IT support. Strong understanding of HR processes and technology, with theability to improve workflows and support business operations through smart tech solutions.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 40),

                        // --- WORK EXPERIENCE ---
                        _buildSectionHeader('WORK EXPERIENCE'),
                        const SizedBox(height: 16),
                        const Text(
                          'PMJ SCAN’N GO - Final Year Project (June 2021)',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '~ Planned and designed the website interface for the development of a new system.\n~ Conducted research and analysis to implementcoding and programming effectively.\n~ Developed a system to analyze vehicle staff check-inand check-out information at the polytechnic.',
                          style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5),
                        ),

                        const Text(
                          'Project Human Resources Intern | Peladang Seri Medan Sdn.Bhd (6 March - 21 July)',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '~ Encoded nearly 100 employee data into the human resources information system.\n~ Assisted with various office tasks, such as photocopying, mailing and filing hundreds of important documents.',
                          style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5),
                        ),
                        const SizedBox(height: 40),
                        

                        // --- SKILLS ---
                        _buildSectionHeader('SKILLS'),
                        const SizedBox(height: 16),
                        _buildSkillRow('Graphic Design', 4),
                        _buildSkillRow('Web Design', 5),
                        _buildSkillRow('Programming', 3),
                        _buildSkillRow('Coding', 3),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // CUSTOM WIDGET BUILDERS
  // These functions make the code cleaner by reusing UI pieces
  // ==========================================

  // Creates the neon gradient bordered boxes for section titles
  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      // The outer container acts as the gradient border
      padding: const EdgeInsets.all(2), // Thickness of the border
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.purpleAccent, Colors.blueAccent],
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Container(
        // The inner container is the dark background
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF121212),
          borderRadius: BorderRadius.circular(3), // Slightly less than outer radius
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // Creates the contact rows with colored icons
  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: Colors.purpleAccent),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 10, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // Creates the education list items with a neon square bullet point
  Widget _buildEducationItem(String school, String year, String degree) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Neon square bullet
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 8,
            height: 8,
            color: Colors.purpleAccent,
          ),
          const SizedBox(width: 8),
          // Education text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  school,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                ),
                Text(
                  year,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                ),
                const SizedBox(height: 4),
                Text(
                  degree,
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Creates the skills rows with neon dots
  Widget _buildSkillRow(String skillName, int activeDots) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(skillName, style: const TextStyle(fontSize: 12)),
          // Generates 5 dots
          Row(
            children: List.generate(5, (index) {
              return Container(
                margin: const EdgeInsets.only(left: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // Colors the dot pink if it's active, otherwise grey
                  color: index < activeDots 
                      ? Colors.purpleAccent 
                      : Colors.white24,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}