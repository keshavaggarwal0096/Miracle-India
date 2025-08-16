<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduMaster - Your Path to Success</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            overflow-x: hidden;
        }

        .hero-gradient {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .card-hover {
            transition: all 0.3s ease;
            transform: translateY(0);
        }

        .card-hover:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        .course-card {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
        }

        .course-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 30px rgba(0,0,0,0.15);
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 12px 30px;
            border-radius: 50px;
            color: white;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-block;
            text-decoration: none;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: transparent;
            border: 2px solid #667eea;
            padding: 10px 28px;
            border-radius: 50px;
            color: #667eea;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-block;
            text-decoration: none;
        }

        .btn-secondary:hover {
            background: #667eea;
            color: white;
        }

        .stats-counter {
            font-size: 3rem;
            font-weight: bold;
            color: #667eea;
        }

        .testimonial-card {
            background: white;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            margin: 20px;
            position: relative;
        }

        .testimonial-card::before {
            content: '"';
            font-size: 4rem;
            color: #667eea;
            position: absolute;
            top: -10px;
            left: 20px;
            font-family: serif;
        }

        .price-tag {
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a24 100%);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: bold;
            position: absolute;
            top: 15px;
            right: 15px;
        }

        .feature-icon {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin: 0 auto 20px;
        }

        .navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }

        .navbar.scrolled {
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        }

        .mobile-menu {
            display: none;
        }

        @media (max-width: 768px) {
            .mobile-menu.active {
                display: block;
            }
            
            .stats-counter {
                font-size: 2rem;
            }
            
            .hero-gradient h1 {
                font-size: 2.5rem;
            }
        }

        .floating-elements {
            position: absolute;
            width: 100%;
            height: 100%;
            overflow: hidden;
            pointer-events: none;
        }

        .floating-elements::before,
        .floating-elements::after {
            content: '';
            position: absolute;
            width: 200px;
            height: 200px;
            background: rgba(255,255,255,0.1);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }

        .floating-elements::before {
            top: 20%;
            left: 10%;
            animation-delay: 0s;
        }

        .floating-elements::after {
            bottom: 20%;
            right: 10%;
            animation-delay: 3s;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(180deg); }
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar fixed w-full top-0 z-50 px-4 py-3">
        <div class="container mx-auto flex justify-between items-center">
            <div class="flex items-center space-x-2">
                <i class="fas fa-graduation-cap text-3xl text-purple-600"></i>
                <span class="text-2xl font-bold text-gray-800">EduMaster</span>
            </div>
            
            <div class="hidden md:flex items-center space-x-8">
                <a href="#home" class="text-gray-700 hover:text-purple-600 transition">Home</a>
                <a href="#courses" class="text-gray-700 hover:text-purple-600 transition">Courses</a>
                <a href="#features" class="text-gray-700 hover:text-purple-600 transition">Features</a>
                <a href="#testimonials" class="text-gray-700 hover:text-purple-600 transition">Reviews</a>
                <a href="#contact" class="text-gray-700 hover:text-purple-600 transition">Contact</a>
                <button class="btn-primary">Login</button>
            </div>
            
            <button class="md:hidden text-gray-700" onclick="toggleMobileMenu()">
                <i class="fas fa-bars text-xl"></i>
            </button>
        </div>
        
        <div id="mobile-menu" class="mobile-menu md:hidden bg-white mt-4 rounded-lg shadow-lg">
            <div class="flex flex-col space-y-4 p-4">
                <a href="#home" class="text-gray-700 hover:text-purple-600">Home</a>
                <a href="#courses" class="text-gray-700 hover:text-purple-600">Courses</a>
                <a href="#features" class="text-gray-700 hover:text-purple-600">Features</a>
                <a href="#testimonials" class="text-gray-700 hover:text-purple-600">Reviews</a>
                <a href="#contact" class="text-gray-700 hover:text-purple-600">Contact</a>
                <button class="btn-primary w-full">Login</button>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section id="home" class="hero-gradient min-h-screen flex items-center relative overflow-hidden">
        <div class="floating-elements"></div>
        <div class="container mx-auto px-4 text-center text-white relative z-10">
            <h1 class="text-6xl md:text-7xl font-bold mb-6 leading-tight">
                Master Your Future with
                <span class="block text-yellow-300">Expert Courses</span>
            </h1>
            <p class="text-xl md:text-2xl mb-8 max-w-3xl mx-auto opacity-90">
                Join millions of students worldwide and learn from industry experts. 
                Transform your career with our comprehensive online courses.
            </p>
            <div class="flex flex-col md:flex-row gap-4 justify-center items-center mb-12">
                <button class="btn-primary text-lg px-8 py-4">Start Learning Today</button>
                <button class="btn-secondary text-lg px-8 py-4">Browse Courses</button>
            </div>
            
            <!-- Stats -->
            <div class="grid grid-cols-2 md:grid-cols-4 gap-8 mt-16">
                <div class="text-center">
                    <div class="stats-counter" data-target="50000">0</div>
                    <p class="text-lg opacity-80">Students Enrolled</p>
                </div>
                <div class="text-center">
                    <div class="stats-counter" data-target="500">0</div>
                    <p class="text-lg opacity-80">Expert Instructors</p>
                </div>
                <div class="text-center">
                    <div class="stats-counter" data-target="1000">0</div>
                    <p class="text-lg opacity-80">Courses Available</p>
                </div>
                <div class="text-center">
                    <div class="stats-counter" data-target="95">0</div>
                    <p class="text-lg opacity-80">Success Rate %</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="py-20 bg-gray-50">
        <div class="container mx-auto px-4">
            <div class="text-center mb-16">
                <h2 class="text-5xl font-bold text-gray-800 mb-4">Why Choose EduMaster?</h2>
                <p class="text-xl text-gray-600 max-w-3xl mx-auto">
                    Experience the best online learning platform with cutting-edge features designed for your success
                </p>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                <div class="card-hover bg-white p-8 rounded-2xl text-center">
                    <div class="feature-icon">
                        <i class="fas fa-play-circle"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-800 mb-4">HD Video Lectures</h3>
                    <p class="text-gray-600">High-quality video content with crystal clear audio and interactive elements for better understanding.</p>
                </div>
                
                <div class="card-hover bg-white p-8 rounded-2xl text-center">
                    <div class="feature-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-800 mb-4">Expert Instructors</h3>
                    <p class="text-gray-600">Learn from industry professionals and certified experts with years of practical experience.</p>
                </div>
                
                <div class="card-hover bg-white p-8 rounded-2xl text-center">
                    <div class="feature-icon">
                        <i class="fas fa-certificate"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-800 mb-4">Verified Certificates</h3>
                    <p class="text-gray-600">Earn recognized certificates upon course completion to boost your professional credentials.</p>
                </div>
                
                <div class="card-hover bg-white p-8 rounded-2xl text-center">
                    <div class="feature-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-800 mb-4">Mobile Learning</h3>
                    <p class="text-gray-600">Access your courses anywhere, anytime with our mobile-responsive platform and offline downloads.</p>
                </div>
                
                <div class="card-hover bg-white p-8 rounded-2xl text-center">
                    <div class="feature-icon">
                        <i class="fas fa-comments"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-800 mb-4">Live Q&A Sessions</h3>
                    <p class="text-gray-600">Interactive doubt-clearing sessions with instructors and peer-to-peer learning communities.</p>
                </div>
                
                <div class="card-hover bg-white p-8 rounded-2xl text-center">
                    <div class="feature-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <h3 class="text-2xl font-bold text-gray-800 mb-4">Lifetime Access</h3>
                    <p class="text-gray-600">Once enrolled, access your courses forever with regular updates and new content additions.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Courses Section -->
    <section id="courses" class="py-20 bg-white">
        <div class="container mx-auto px-4">
            <div class="text-center mb-16">
                <h2 class="text-5xl font-bold text-gray-800 mb-4">Popular Courses</h2>
                <p class="text-xl text-gray-600 max-w-3xl mx-auto">
                    Discover our most popular courses designed to help you achieve your career goals
                </p>
            </div>
            
            <!-- Course Categories -->
            <div class="flex flex-wrap justify-center gap-4 mb-12">
                <button class="category-btn bg-purple-600 text-white px-6 py-2 rounded-full" onclick="filterCourses('all')">All Courses</button>
                <button class="category-btn bg-gray-200 text-gray-700 px-6 py-2 rounded-full" onclick="filterCourses('programming')">Programming</button>
                <button class="category-btn bg-gray-200 text-gray-700 px-6 py-2 rounded-full" onclick="filterCourses('design')">Design</button>
                <button class="category-btn bg-gray-200 text-gray-700 px-6 py-2 rounded-full" onclick="filterCourses('business')">Business</button>
                <button class="category-btn bg-gray-200 text-gray-700 px-6 py-2 rounded-full" onclick="filterCourses('marketing')">Marketing</button>
            </div>
            
            <div id="courses-grid" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                <!-- Course Card 1 -->
                <div class="course-card course-item" data-category="programming">
                    <div class="relative">
                        <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/7d16a819-b3b9-4920-9410-e1a3ab9eabbe.png" alt="Modern coding workspace with multiple monitors displaying colorful code syntax highlighting and development tools" class="w-full h-48 object-cover" />
                        <div class="price-tag">$99</div>
                    </div>
                    <div class="p-6">
                        <div class="flex items-center mb-3">
                            <span class="bg-blue-100 text-blue-800 text-xs px-3 py-1 rounded-full">Programming</span>
                            <div class="flex items-center ml-auto">
                                <i class="fas fa-star text-yellow-400"></i>
                                <span class="ml-1 text-sm text-gray-600">4.9</span>
                            </div>
                        </div>
                        <h3 class="text-xl font-bold text-gray-800 mb-3">Complete Web Development Bootcamp</h3>
                        <p class="text-gray-600 mb-4">Master HTML, CSS, JavaScript, React, and Node.js in this comprehensive full-stack development course.</p>
                        <div class="flex items-center justify-between">
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-clock mr-1"></i>
                                <span>40 hours</span>
                            </div>
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-users mr-1"></i>
                                <span>15,420 students</span>
                            </div>
                        </div>
                        <button class="btn-primary w-full mt-4">Enroll Now</button>
                    </div>
                </div>

                <!-- Course Card 2 -->
                <div class="course-card course-item" data-category="design">
                    <div class="relative">
                        <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/76a0fd85-9f25-4303-819f-4d7387c45f3a.png" alt="Creative design studio with tablet displaying colorful UI mockups, design tools, and inspiration boards on wall" class="w-full h-48 object-cover" />
                        <div class="price-tag">$79</div>
                    </div>
                    <div class="p-6">
                        <div class="flex items-center mb-3">
                            <span class="bg-pink-100 text-pink-800 text-xs px-3 py-1 rounded-full">Design</span>
                            <div class="flex items-center ml-auto">
                                <i class="fas fa-star text-yellow-400"></i>
                                <span class="ml-1 text-sm text-gray-600">4.8</span>
                            </div>
                        </div>
                        <h3 class="text-xl font-bold text-gray-800 mb-3">UI/UX Design Masterclass</h3>
                        <p class="text-gray-600 mb-4">Learn user interface and experience design principles with hands-on projects using Figma and Adobe XD.</p>
                        <div class="flex items-center justify-between">
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-clock mr-1"></i>
                                <span>35 hours</span>
                            </div>
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-users mr-1"></i>
                                <span>12,890 students</span>
                            </div>
                        </div>
                        <button class="btn-primary w-full mt-4">Enroll Now</button>
                    </div>
                </div>

                <!-- Course Card 3 -->
                <div class="course-card course-item" data-category="business">
                    <div class="relative">
                        <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/c4432ca5-3617-4a98-9ef5-463b428220d3.png" alt="Professional business meeting room with charts and graphs on wall, laptop with analytics dashboard, and team collaboration" class="w-full h-48 object-cover" />
                        <div class="price-tag">$89</div>
                    </div>
                    <div class="p-6">
                        <div class="flex items-center mb-3">
                            <span class="bg-green-100 text-green-800 text-xs px-3 py-1 rounded-full">Business</span>
                            <div class="flex items-center ml-auto">
                                <i class="fas fa-star text-yellow-400"></i>
                                <span class="ml-1 text-sm text-gray-600">4.7</span>
                            </div>
                        </div>
                        <h3 class="text-xl font-bold text-gray-800 mb-3">Digital Marketing Strategy</h3>
                        <p class="text-gray-600 mb-4">Build comprehensive digital marketing campaigns using SEO, social media, and content marketing strategies.</p>
                        <div class="flex items-center justify-between">
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-clock mr-1"></i>
                                <span>28 hours</span>
                            </div>
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-users mr-1"></i>
                                <span>18,650 students</span>
                            </div>
                        </div>
                        <button class="btn-primary w-full mt-4">Enroll Now</button>
                    </div>
                </div>

                <!-- Course Card 4 -->
                <div class="course-card course-item" data-category="programming">
                    <div class="relative">
                        <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/52724a29-2b82-4d4b-a37c-7634e11a392e.png" alt="Data science workspace with Python code on screen, statistical charts, machine learning models, and data visualization dashboards" class="w-full h-48 object-cover" />
                        <div class="price-tag">$129</div>
                    </div>
                    <div class="p-6">
                        <div class="flex items-center mb-3">
                            <span class="bg-blue-100 text-blue-800 text-xs px-3 py-1 rounded-full">Programming</span>
                            <div class="flex items-center ml-auto">
                                <i class="fas fa-star text-yellow-400"></i>
                                <span class="ml-1 text-sm text-gray-600">4.9</span>
                            </div>
                        </div>
                        <h3 class="text-xl font-bold text-gray-800 mb-3">Data Science & Machine Learning</h3>
                        <p class="text-gray-600 mb-4">Master Python, statistics, and ML algorithms to become a professional data scientist.</p>
                        <div class="flex items-center justify-between">
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-clock mr-1"></i>
                                <span>60 hours</span>
                            </div>
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-users mr-1"></i>
                                <span>9,840 students</span>
                            </div>
                        </div>
                        <button class="btn-primary w-full mt-4">Enroll Now</button>
                    </div>
                </div>

                <!-- Course Card 5 -->
                <div class="course-card course-item" data-category="marketing">
                    <div class="relative">
                        <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/45cc5786-06de-451c-abeb-354a2243d017.png" alt="Social media marketing dashboard with engagement metrics, content calendar, and mobile devices showing various social platforms" class="w-full h-48 object-cover" />
                        <div class="price-tag">$69</div>
                    </div>
                    <div class="p-6">
                        <div class="flex items-center mb-3">
                            <span class="bg-purple-100 text-purple-800 text-xs px-3 py-1 rounded-full">Marketing</span>
                            <div class="flex items-center ml-auto">
                                <i class="fas fa-star text-yellow-400"></i>
                                <span class="ml-1 text-sm text-gray-600">4.6</span>
                            </div>
                        </div>
                        <h3 class="text-xl font-bold text-gray-800 mb-3">Social Media Marketing</h3>
                        <p class="text-gray-600 mb-4">Grow your brand and increase engagement across all social media platforms with proven strategies.</p>
                        <div class="flex items-center justify-between">
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-clock mr-1"></i>
                                <span>25 hours</span>
                            </div>
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-users mr-1"></i>
                                <span>22,100 students</span>
                            </div>
                        </div>
                        <button class="btn-primary w-full mt-4">Enroll Now</button>
                    </div>
                </div>

                <!-- Course Card 6 -->
                <div class="course-card course-item" data-category="design">
                    <div class="relative">
                        <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/b89cdc21-f194-4d92-9023-ff81640d2bbf.png" alt="Graphic design workspace with Adobe Creative Suite open, colorful logos, typography samples, and brand identity materials" class="w-full h-48 object-cover" />
                        <div class="price-tag">$85</div>
                    </div>
                    <div class="p-6">
                        <div class="flex items-center mb-3">
                            <span class="bg-pink-100 text-pink-800 text-xs px-3 py-1 rounded-full">Design</span>
                            <div class="flex items-center ml-auto">
                                <i class="fas fa-star text-yellow-400"></i>
                                <span class="ml-1 text-sm text-gray-600">4.8</span>
                            </div>
                        </div>
                        <h3 class="text-xl font-bold text-gray-800 mb-3">Graphic Design Fundamentals</h3>
                        <p class="text-gray-600 mb-4">Learn the principles of visual design, typography, and branding using industry-standard tools.</p>
                        <div class="flex items-center justify-between">
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-clock mr-1"></i>
                                <span>32 hours</span>
                            </div>
                            <div class="flex items-center text-sm text-gray-500">
                                <i class="fas fa-users mr-1"></i>
                                <span>16,750 students</span>
                            </div>
                        </div>
                        <button class="btn-primary w-full mt-4">Enroll Now</button>
                    </div>
                </div>
            </div>
            
            <div class="text-center mt-12">
                <button class="btn-secondary text-lg px-8 py-3">View All Courses</button>
            </div>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section id="testimonials" class="py-20 bg-gray-50">
        <div class="container mx-auto px-4">
            <div class="text-center mb-16">
                <h2 class="text-5xl font-bold text-gray-800 mb-4">What Our Students Say</h2>
                <p class="text-xl text-gray-600 max-w-3xl mx-auto">
                    Join thousands of satisfied learners who have transformed their careers with our courses
                </p>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                <div class="testimonial-card">
                    <div class="flex items-center mb-4">
                        <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/1956e176-9aac-481b-bd1b-825e76abb7ae.png" alt="Professional headshot of Sarah Chen, a young woman with shoulder-length black hair wearing business attire" class="w-12 h-12 rounded-full mr-4" />
                        <div>
                            <h4 class="font-bold text-gray-800">Sarah Chen</h4>
                            <p class="text-sm text-gray-600">Software Developer</p>
                        </div>
                    </div>
                    <p class="text-gray-700 mb-4">
                        The web development course completely changed my career path. The instructors were amazing and the hands-on projects helped me build a strong portfolio.
                    </p>
                    <div class="flex text-yellow-400">
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                    </div>
                </div>
                
                <div class="testimonial-card">
                    <div class="flex items-center mb-4">
                        <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/de37eb63-c2f1-43a4-a77e-79c6955b43c4.png" alt="Professional headshot of Michael Johnson, a middle-aged man with short brown hair and a warm smile wearing a collared shirt" class="w-12 h-12 rounded-full mr-4" />
                        <div>
                            <h4 class="font-bold text-gray-800">Michael Johnson</h4>
                            <p class="text-sm text-gray-600">Marketing Manager</p>
                        </div>
                    </div>
                    <p class="text-gray-700 mb-4">
                        I gained practical marketing skills that I immediately applied at my job. The course content was up-to-date and very relevant to current market trends.
                    </p>
                    <div class="flex text-yellow-400">
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                    </div>
                </div>
                
                <div class="testimonial-card">
                    <div class="flex items-center mb-4">
                        <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/53168944-ee77-406c-88d2-e9e9fcadc9a0.png" alt="Professional headshot of Emily Rodriguez, a young woman with curly hair wearing glasses and a bright sweater" class="w-12 h-12 rounded-full mr-4" />
                        <div>
                            <h4 class="font-bold text-gray-800">Emily Rodriguez</h4>
                            <p class="text-sm text-gray-600">UX Designer</p>
                        </div>
                    </div>
                    <p class="text-gray-700 mb-4">
                        The UI/UX design course was incredibly comprehensive. I learned both theory and practical skills, and now I'm working at my dream company!
                    </p>
                    <div class="flex text-yellow-400">
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Newsletter Section -->
    <section class="py-20 hero-gradient">
        <div class="container mx-auto px-4 text-center text-white">
            <div class="max-w-3xl mx-auto">
                <h2 class="text-4xl font-bold mb-4">Stay Updated with Latest Courses</h2>
                <p class="text-xl mb-8 opacity-90">
                    Subscribe to our newsletter and be the first to know about new courses, special offers, and learning tips.
                </p>
                <div class="flex flex-col md:flex-row gap-4 justify-center max-w-md mx-auto">
                    <input type="email" placeholder="Enter your email address" 
                           class="flex-1 px-6 py-3 rounded-full text-gray-800 focus:outline-none focus:ring-2 focus:ring-yellow-300">
                    <button class="btn-primary bg-yellow-400 text-gray-800 hover:bg-yellow-300">Subscribe</button>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer id="contact" class="bg-gray-800 text-white py-16">
        <div class="container mx-auto px-4">
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8">
                <div>
                    <div class="flex items-center space-x-2 mb-6">
                        <i class="fas fa-graduation-cap text-3xl text-purple-400"></i>
                        <span class="text-2xl font-bold">EduMaster</span>
                    </div>
                    <p class="text-gray-400 mb-6">
                        Empowering learners worldwide with high-quality online education and professional development courses.
                    </p>
                    <div class="flex space-x-4">
                        <a href="#" class="text-gray-400 hover:text-purple-400 transition">
                            <i class="fab fa-facebook-f text-xl"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-purple-400 transition">
                            <i class="fab fa-twitter text-xl"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-purple-400 transition">
                            <i class="fab fa-instagram text-xl"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-purple-400 transition">
                            <i class="fab fa-linkedin-in text-xl"></i>
                        </a>
                    </div>
                </div>
                
                <div>
                    <h3 class="text-lg font-bold mb-6">Quick Links</h3>
                    <ul class="space-y-3">
                        <li><a href="#" class="text-gray-400 hover:text-white transition">About Us</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">All Courses</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Instructors</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Student Reviews</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Career Guidance</a></li>
                    </ul>
                </div>
                
                <div>
                    <h3 class="text-lg font-bold mb-6">Support</h3>
                    <ul class="space-y-3">
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Help Center</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Contact Support</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Privacy Policy</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Terms of Service</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white transition">Refund Policy</a></li>
                    </ul>
                </div>
                
                <div>
                    <h3 class="text-lg font-bold mb-6">Contact Info</h3>
                    <div class="space-y-4">
                        <div class="flex items-center space-x-3">
                            <i class="fas fa-envelope text-purple-400"></i>
                            <span class="text-gray-400">support@edumaster.com</span>
                        </div>
                        <div class="flex items-center space-x-3">
                            <i class="fas fa-phone text-purple-400"></i>
                            <span class="text-gray-400">+1 (555) 123-4567</span>
                        </div>
                        <div class="flex items-center space-x-3">
                            <i class="fas fa-map-marker-alt text-purple-400"></i>
                            <span class="text-gray-400">123 Education St, Learning City</span>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="border-t border-gray-700 mt-12 pt-8 text-center">
                <p class="text-gray-400">
                    © 2024 EduMaster. All rights reserved. | Transforming Education, One Student at a Time.
                </p>
            </div>
        </div>
    </footer>

    <!-- Back to Top Button -->
    <button id="back-to-top" class="fixed bottom-6 right-6 bg-purple-600 text-white p-3 rounded-full shadow-lg hover:bg-purple-700 transition transform scale-0 opacity-0">
        <i class="fas fa-arrow-up"></i>
    </button>

    <script>
        // Mobile menu toggle
        function toggleMobileMenu() {
            const mobileMenu = document.getElementById('mobile-menu');
            mobileMenu.classList.toggle('active');
        }

        // Smooth scrolling for navigation links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
                // Close mobile menu if open
                document.getElementById('mobile-menu').classList.remove('active');
            });
        });

        // Navbar scroll effect
        window.addEventListener('scroll', function() {
            const navbar = document.querySelector('.navbar');
            const backToTop = document.getElementById('back-to-top');
            
            if (window.scrollY > 100) {
                navbar.classList.add('scrolled');
                backToTop.classList.add('scale-100', 'opacity-100');
                backToTop.classList.remove('scale-0', 'opacity-0');
            } else {
                navbar.classList.remove('scrolled');
                backToTop.classList.remove('scale-100', 'opacity-100');
                backToTop.classList.add('scale-0', 'opacity-0');
            }
        });

        // Back to top functionality
        document.getElementById('back-to-top').addEventListener('click', function() {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        });

        // Counter animation
        function animateCounters() {
            const counters = document.querySelectorAll('.stats-counter');
            counters.forEach(counter => {
                const target = parseInt(counter.getAttribute('data-target'));
                const increment = target / 100;
                let current = 0;
                
                const updateCounter = () => {
                    if (current < target) {
                        current += increment;
                        counter.textContent = Math.floor(current).toLocaleString();
                        requestAnimationFrame(updateCounter);
                    } else {
                        counter.textContent = target.toLocaleString();
                    }
                };
                
                updateCounter();
            });
        }

        // Trigger counter animation when in viewport
        const observerOptions = {
            threshold: 0.5,
            rootMargin: '0px 0px -100px 0px'
        };

        const observer = new IntersectionObserver(function(entries) {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    animateCounters();
                    observer.unobserve(entry.target);
                }
            });
        }, observerOptions);

        observer.observe(document.querySelector('.stats-counter'));

        // Course filtering
        function filterCourses(category) {
            const courseItems = document.querySelectorAll('.course-item');
            const categoryBtns = document.querySelectorAll('.category-btn');
            
            // Update button styles
            categoryBtns.forEach(btn => {
                btn.classList.remove('bg-purple-600', 'text-white');
                btn.classList.add('bg-gray-200', 'text-gray-700');
            });
            
            event.target.classList.remove('bg-gray-200', 'text-gray-700');
            event.target.classList.add('bg-purple-600', 'text-white');
            
            // Filter courses
            courseItems.forEach(item => {
                if (category === 'all' || item.getAttribute('data-category') === category) {
                    item.style.display = 'block';
                    item.style.animation = 'fadeIn 0.5s ease-in';
                } else {
                    item.style.display = 'none';
                }
            });
        }

        // Newsletter subscription
        document.querySelector('input[type="email"]').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                const email = this.value;
                if (email) {
                    alert('Thank you for subscribing! You will receive updates about new courses and offers.');
                    this.value = '';
                }
            }
        });

        // Course enrollment
        document.querySelectorAll('.course-card .btn-primary').forEach(btn => {
            btn.addEventListener('click', function() {
                const courseTitle = this.closest('.course-card').querySelector('h3').textContent;
                alert(`Enrollment process started for: ${courseTitle}\n\nYou will be redirected to the payment page.`);
            });
        });

        // Add fade-in animation CSS
        const style = document.createElement('style');
        style.textContent = `
            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(20px); }
                to { opacity: 1; transform: translateY(0); }
            }
            
            .course-item {
                animation: fadeIn 0.5s ease-in;
            }
        `;
        document.head.appendChild(style);

        // Initialize page
        document.addEventListener('DOMContentLoaded', function() {
            // Trigger animations for elements in viewport
            const animatedElements = document.querySelectorAll('.card-hover, .course-card');
            
            const fadeInObserver = new IntersectionObserver(function(entries) {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, { threshold: 0.1 });

            animatedElements.forEach(el => {
                el.style.opacity = '0';
                el.style.transform = 'translateY(30px)';
                el.style.transition = 'all 0.6s ease';
                fadeInObserver.observe(el);
            });
        });
    </script>
</body>
</html>

