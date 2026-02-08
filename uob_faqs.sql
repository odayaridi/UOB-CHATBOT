-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               11.4.3-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.6.0.6765
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for uob_chatbot
CREATE DATABASE IF NOT EXISTS `uob_chatbot` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `uob_chatbot`;

-- Dumping structure for table uob_chatbot.uob_faqs
CREATE TABLE IF NOT EXISTS `uob_faqs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `question` varchar(500) NOT NULL,
  `answer` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table uob_chatbot.uob_faqs: ~99 rows (approximately)
INSERT INTO `uob_faqs` (`id`, `question`, `answer`) VALUES
	(1, 'who created you', 'A junior university student in UOB called Oday Aridi created me.'),
	(2, 'who is your creator', 'A junior university student in UOB called Oday Aridi created me.'),
	(3, 'who made this chatbot', 'A junior university student in UOB called Oday Aridi created me.'),
	(4, 'what time does the university open?', 'UOB is open Monday to Friday, from 8:00 AM to 5:00 PM.'),
	(5, 'when is UOB open?', 'UOB is open Monday to Friday, from 8:00 AM to 5:00 PM.'),
	(6, 'how can I contact UOB?', 'Email: info@balamand.edu.lb | Phone: +961 6 930 250 | Website: www.balamand.edu.lb'),
	(7, 'UOB contact details?', 'Email: info@balamand.edu.lb | Phone: +961 6 930 250 | Website: www.balamand.edu.lb'),
	(8, 'which academic programs does UOB provide?', 'UOB offers majors in Engineering, Health Sciences, Arts & Sciences, Business, and more.'),
	(9, 'how to reach admissions office?', 'Email admissions@balamand.edu.lb or call +961 6 930 250 ext. 1095'),
	(10, 'are there dorms?', 'Yes, UOB provides on-campus housing for students at the Koura campus.'),
	(11, 'what scholarships are available?', 'Merit-based, need-based, sibling, athletic, and alumni scholarships are available.'),
	(12, 'does uob have sports teams?', 'UOB has competitive teams in football, basketball, volleyball, and more.'),
	(13, 'what are the campus facilities?', 'UOB features computer labs, gyms, libraries, cafes, and student centers.'),
	(14, 'how do I pay tuition fees?', 'You can pay tuition via bank transfer, credit card, or at the comptroller\'s office.'),
	(15, 'how do I access the student portal?', 'Visit portal.balamand.edu.lb and log in with your student credentials.'),
	(16, 'when does the semester start?', 'Refer to the official academic calendar on UOB\'s website.'),
	(17, 'when was UOB founded?', 'The University of Balamand was founded in 1988.'),
	(18, 'who is the president of UOB?', 'The current president of UOB is Dr. Elias Warrak.'),
	(19, 'what is UOB\'s mission?', 'UOB aims to promote knowledge, innovation, and ethical values.'),
	(20, 'do you offer graduate programs?', 'Yes, UOB offers Master\'s and Ph.D. programs in several fields.'),
	(21, 'can I transfer to UOB?', 'Transfer applications are accepted with official transcripts and equivalency forms.'),
	(22, 'do you accept international students?', 'Yes, international students are welcome to apply to UOB.'),
	(23, 'what are the application requirements?', 'You need to submit transcripts, ID copy, photo, and application form.'),
	(24, 'how much is the tuition?', 'Tuition varies by faculty. Visit the UOB website for up-to-date information.'),
	(25, 'can I join student clubs?', 'Students can join sports, music, coding, and cultural clubs.'),
	(26, 'which faculties exist at UOB?', 'Faculties in UOB include Faculty of Arts and Sciences, Business and Management, Engineering, Health Sciences, Technology (Issam Fares), Medicine, Fine Arts (ALBA).'),
	(27, 'do you offer online classes?', 'Yes, some courses are offered in online or hybrid format.'),
	(28, 'what is student life like?', 'UOB has a vibrant student life with events, clubs, and campus activities.'),
	(29, 'what is the university email?', 'You can email info@balamand.edu.lb for inquiries.'),
	(30, 'what is UOB\'s phone number?', 'Call UOB at +961 6 930 250 for general information.'),
	(31, 'where is the main campus?', 'The main campus is in Al Koura district, near Tripoli.'),
	(32, 'is academic advising available?', 'Yes, each student is assigned an academic advisor to help with course planning and progression.'),
	(33, 'how do I get my student ID?', 'You can get your student ID from the registrar’s office after registration.'),
	(34, 'what if I miss an exam?', 'You must provide valid justification and submit a petition to reschedule the exam.'),
	(35, 'Who teaches CSIS200 Introduction to Computers and Programming in SEG campus?', 'The course CSIS200 Introduction to Computers and Programming is taught by Dr. Houda Ghamlouch at the SEG campus.'),
	(36, 'Who teaches CSIS206 Principles of Programming in SEG campus?', 'The course CSIS206 Principles of Programming is taught by Dr. Houda Ghamlouch at the SEG campus.'),
	(37, 'Who teaches CSIS215 Object-Oriented Programming in SEG campus?', 'The course CSIS215 Object-Oriented Programming is taught by Dr. Houda Ghamlouch at the SEG campus.'),
	(38, 'Who teaches CSIS216 Data Structure in SEG campus?', 'The course CSIS216 Data Structure is taught by Dr. Houda Ghamlouch at the SEG campus.'),
	(39, 'Who teaches CSIS217 Advanced Data Structure in SEG campus?', 'The course CSIS217 Advanced Data Structure is taught by Dr. Houda Ghamlouch at the SEG campus.'),
	(40, 'Who teaches CSIS218 Computer Skills for Applied Technology in SEG campus?', 'The course CSIS218 Computer Skills for Applied Technology is taught by Dr. Samir Haddad at the SEG campus.'),
	(41, 'Who teaches CSIS221 Operating Systems in SEG campus?', 'The course CSIS221 Operating Systems is taught by Dr. Omar Barraj (El) at the SEG campus.'),
	(42, 'Who teaches CSIS222 Principles of Computer Networking and Communication in SEG campus?', 'The course CSIS222 Principles of Computer Networking and Communication is taught by Dr. Samir Haddad at the SEG campus.'),
	(43, 'Who teaches CSIS228 Web Programming in SEG campus?', 'The course CSIS228 Web Programming is taught by Dr. Amir Amaneddine at the SEG campus.'),
	(44, 'Who teaches CSIS273 Personal Computing for Applied Sciences in SEG campus?', 'The course CSIS273 Personal Computing for Applied Sciences is taught by Dr. Samir Haddad at the SEG campus.'),
	(45, 'Who teaches CSIS277 Information Systems Management in SEG campus?', 'The course CSIS277 Information Systems Management is taught by Dr. Ferial Malaeb at the SEG campus.'),
	(46, 'Who teaches CSIS279 Advances in Computer Science in SEG campus?', 'The course CSIS279 Advances in Computer Science is taught by Dr. Hussein Ajami at the SEG campus.'),
	(47, 'Who teaches CSIS285 Basic Programming Applications in SEG campus?', 'The course CSIS285 Basic Programming Applications is taught by Dr. Amir Amaneddine at the SEG campus.'),
	(48, 'Who teaches CSIS286 Object Oriented Programming Applications in SEG campus?', 'The course CSIS286 Object Oriented Programming Applications is taught by Dr. Amir Amaneddine at the SEG campus.'),
	(49, 'Who teaches CSIS287 Data Structure Applications in SEG campus?', 'The course CSIS287 Data Structure Applications is taught by Dr. Amir Amaneddine at the SEG campus.'),
	(50, 'Who teaches CSIS296 Directed Study in Networking in SEG campus?', 'The course CSIS296 Directed Study in Networking is taught by Dr. Samir Haddad at the SEG campus.'),
	(51, 'Who teaches CSIS113 Applied Computing in Koura campus?', 'The course CSIS113 Applied Computing is taught by Dr. Imad Zakhem at the Koura campus.'),
	(52, 'Who teaches CSIS200 Introduction to Computers and Programming in Koura campus?', 'The course CSIS200 Introduction to Computers and Programming is taught by Dr. Amine Bitar (Al) at the Koura campus.'),
	(53, 'Who teaches CSIS215 Object-Oriented Programming in Koura campus?', 'The course CSIS215 Object-Oriented Programming is taught by Dr. Hamid Debs (El) at the Koura campus.'),
	(54, 'Who teaches CSIS216 Data Structure in Koura campus?', 'The course CSIS216 Data Structure is taught by Dr. Hamid Debs (El) at the Koura campus.'),
	(55, 'Who teaches CSIS217 Advanced Data Structure in Koura campus?', 'The course CSIS217 Advanced Data Structure is taught by Dr. Hamid Debs (El) at the Koura campus.'),
	(56, 'Who teaches CSIS218 Computer Skills for Applied Technology in Koura campus?', 'The course CSIS218 Computer Skills for Applied Technology is taught by Dr. Mireille Antoun at the Koura campus.'),
	(57, 'Who teaches CSIS221 Operating Systems in Koura campus?', 'The course CSIS221 Operating Systems is taught by Dr. Michel Chammas at the Koura campus.'),
	(58, 'Who teaches CSIS222 Principles of Computer Networking and Communication in Koura campus?', 'The course CSIS222 Principles of Computer Networking and Communication is taught by Dr. Amine Bitar (Al) at the Koura campus.'),
	(59, 'Who teaches CSIS223 Network Configuration and Programming in Koura campus?', 'The course CSIS223 Network Configuration and Programming is taught by Dr. Amine Bitar (Al) at the Koura campus.'),
	(60, 'Who teaches CSIS228 Web Programming in Koura campus?', 'The course CSIS228 Web Programming is taught by Dr. Charbel Fakhri at the Koura campus.'),
	(61, 'Who teaches CSIS231 Java Technology in Koura campus?', 'The course CSIS231 Java Technology is taught by Dr. Charbel Fakhri at the Koura campus.'),
	(62, 'Who teaches CSIS235 Mobile Computing in Koura campus?', 'The course CSIS235 Mobile Computing is taught by Dr. Amine Bitar (Al) at the Koura campus.'),
	(63, 'Who teaches CSIS250 Computer Graphics in Koura campus?', 'The course CSIS250 Computer Graphics is taught by Dr. Dani Nini at the Koura campus.'),
	(64, 'Who teaches CSIS260 Introduction to Artificial Intelligence in Koura campus?', 'The course CSIS260 Introduction to Artificial Intelligence is taught by Dr. Michel Chammas at the Koura campus.'),
	(65, 'Who teaches CSIS270 Databases in Koura campus?', 'The course CSIS270 Databases is taught by Dr. Jocelyne Jreije at the Koura campus.'),
	(66, 'Who teaches CSIS273 Personal Computing for Applied Sciences in Koura campus?', 'The course CSIS273 Personal Computing for Applied Sciences is taught by Dr. Carmen Issa at the Koura campus.'),
	(67, 'Who teaches CSIS277 Information Systems Management in Koura campus?', 'The course CSIS277 Information Systems Management is taught by Dr. Jocelyne Jreije at the Koura campus.'),
	(68, 'Who teaches CSIS279 Advances in Computer Science in Koura campus?', 'The course CSIS279 Advances in Computer Science is taught by Dr. Charbel Fakhri at the Koura campus.'),
	(69, 'Who teaches CSIS283 Applied Digital Skills for Humanities in Koura campus?', 'The course CSIS283 Applied Digital Skills for Humanities is taught by Dr. Julie Attieh at the Koura campus.'),
	(70, 'Who teaches CSIS284 Software Analysis and Design in Koura campus?', 'The course CSIS284 Software Analysis and Design is taught by Dr. Jocelyne Jreije at the Koura campus.'),
	(71, 'Who teaches CSIS286 Object Oriented Programming Applications in Koura campus?', 'The course CSIS286 Object Oriented Programming Applications is taught by Dr. Elena Boulos at the Koura campus.'),
	(72, 'Who teaches CSIS287 Data Structure Applications in Koura campus?', 'The course CSIS287 Data Structure Applications is taught by Dr. Elena Boulos at the Koura campus.'),
	(73, 'Who teaches CSIS288 Mobile Programming Lab in Koura campus?', 'The course CSIS288 Mobile Programming Lab is taught by Dr. Suzanne Bassil at the Koura campus.'),
	(74, 'Who teaches CSIS290 Senior Project in Koura campus?', 'The course CSIS290 Senior Project is taught by Dr. Charbel Fakhri at the Koura campus.'),
	(75, 'Who teaches CSIS293 Directed Study in Databases II in Koura campus?', 'The course CSIS293 Directed Study in Databases II is taught by Dr. Suzanne Bassil at the Koura campus.'),
	(76, 'Who teaches CSIS296 Directed Study in Networking in Koura campus?', 'The course CSIS296 Directed Study in Networking is taught by Dr. Suzanne Bassil at the Koura campus.'),
	(77, 'What courses does Dr. Ferial Malaeb teach?', 'Dr. Ferial Malaeb teaches CSIS277 Information Systems Management, CSIS284 Software Analysis and Design, CSIS270 Databases, and EDUC253 Instructional Computer Applications in Education.'),
	(78, 'what is moodle?', 'Moodle is UOB\'s e-learning platform where you find course materials, submit assignments, and take quizzes.'),
	(79, 'link to moodle', 'You can access Moodle here: https://moodle.balamand.edu.lb/'),
	(80, 'how to log into moodle', 'Use your UOB email username and password to log in.'),
	(81, 'what is SIS?', 'SIS (Student Information System) is where you register for courses, view grades, and check your tuition balance.'),
	(82, 'link to SIS', 'Access SIS here: https://sis.balamand.edu.lb/'),
	(83, 'how to check my grades', 'Log in to SIS, go to \'Student Records\', and select \'View Grades\'.'),
	(84, 'how to check my schedule', 'Log in to SIS and check \'Student Schedule\' under the Registration tab.'),
	(85, 'what is the passing grade?', 'For undergraduate courses, a passing grade is usually 60/100 or \'D\'. Graduate passing grades vary (usually 70+).'),
	(86, 'what is the dean\'s list?', 'The Dean\'s Honor List recognizes students with a semester GPA of 85.00 or higher with no failing grades.'),
	(87, 'how to calculate GPA', 'GPA is calculated by multiplying the grade of each course by its credits, summing them up, and dividing by the total credits attempted.'),
	(88, 'what is academic probation?', 'Students are placed on probation if their cumulative average (CA) drops below 70.00.'),
	(89, 'how to remove probation', 'You must raise your cumulative average (CA) to 70.00 or above in the following semester.'),
	(90, 'can I repeat a course?', 'Yes, you can repeat a course to improve your grade. The new grade will replace the old one in GPA calculation.'),
	(91, 'what is the drop add period?', 'It is the first week of the semester where you can add or drop courses without financial penalty.'),
	(92, 'is there a bus service?', 'Yes, UOB provides bus transportation from various regions to the Koura campus.'),
	(93, 'how much is the bus subscription?', 'Bus fees vary by route. Please check with the Student Affairs Office or the Comptroller for current rates.'),
	(94, 'are there study rooms?', 'Yes, the library offers private study rooms that students can book.'),
	(95, 'where can I eat?', 'You can eat at the main cafeteria, the student center, or various kiosks around campus.'),
	(96, 'is there a gym?', 'Yes, the Philip Saliba Sports Complex offers a gym, indoor courts, and other facilities.'),
	(97, 'is the gym free for students?', 'Yes, current UOB students can use the gym facilities for free or a nominal yearly fee.'),
	(98, 'can I pay in installments?', 'Yes, UOB usually allows tuition payments in multiple installments per semester.'),
	(99, 'what is the NSSF fee?', 'NSSF is the National Social Security Fund. Lebanese students must pay it unless they have proof of other coverage.'),
	(100, 'do I need medical insurance?', 'Yes, all students are required to have medical insurance, either through UOB or a private provider.'),
	(101, 'how to get a transcript', 'You can request an official transcript from the Registrar\'s Office via SIS or in person.'),
	(102, 'cost of a transcript', 'There is a standard fee per transcript copy, payable at the Comptroller.'),
	(103, 'hello', 'Hello! How can I assist you with your university inquiries today?'),
	(104, 'hi', 'Hi there! I am the UOB AI Assistant. What do you need help with?'),
	(105, 'good morning', 'Good morning! Hope you have a great day at UOB.'),
	(106, 'good evening', 'Good evening! How can I help you?'),
	(107, 'thank you', 'You\'re welcome! Let me know if you need anything else.'),
	(108, 'thanks', 'Anytime! Happy to help.'),
	(109, 'bye', 'Goodbye! Have a successful semester.'),
	(110, 'help', 'I can help with instructor info, campus facilities, moodle, SIS, and general university FAQs. Just ask!'),
	(111, 'who are you?', 'I am a chatbot designed to help UOB students find information quickly.'),
	(112, 'are you a real person?', 'No, I am an AI assistant created by Oday Aridi.'),
	(113, 'where is souk el gharb campus?', 'The Souk El Gharb (SEG) campus is located in the Aley district, Mount Lebanon.'),
	(114, 'Who teaches CSIS284 Software Analysis and design in SEG campus?', 'The course CSIS284 Software Analysis and design is taught by Dr. Ferial Malaeb at the SEG campus.');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
