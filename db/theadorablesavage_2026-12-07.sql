-- MySQL dump 10.13  Distrib 8.4.8, for Linux (x86_64)
--
-- Host: localhost    Database: theadorablesavage
-- ------------------------------------------------------
-- Server version	8.4.8-0ubuntu0.25.10.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `about_posts`
--

DROP TABLE IF EXISTS `about_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `about_posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slogan_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `ticker_text` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `about_posts_slug_unique` (`slug`),
  KEY `about_posts_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `about_posts`
--

LOCK TABLES `about_posts` WRITE;
/*!40000 ALTER TABLE `about_posts` DISABLE KEYS */;
INSERT INTO `about_posts` VALUES (1,'ADORABLY HUMAN','adorably-human','Healing • Addiction • Grief • Health','/storage/about-posts/p5248H4hEQOdRCJIgnjIqBfr86PFyNOSSO9ksT17.jpg','<p>Adorably Human is my healing space: a tender, judgment-free place for anyone facing addiction, grief, or health struggles. Here, you\'re not fixed or broken. You\'re human, and that\'s more than enough.</p>',NULL,'published',0,NULL,NULL,'2026-11-10 23:38:54','2026-11-13 13:44:02',NULL),(2,'UNFILTERED WELLNESS','unfiltered-wellness','Essential Oils • Sound • Crystals • Self-Care','/images/7947796-pexels-photo-7947796.jpeg','<p>Unfiltered Wellness is where self-care goes deeper. Using essential oils, sound frequencies, and crystals, we help you tap into life-changing tools for balance, energy, and self-empowerment; no masks, no filters, just real self-care that works with your body and spirit.</p>',NULL,'published',0,NULL,NULL,'2026-11-10 23:38:54','2026-11-12 14:44:00',NULL),(3,'VERSES AND VIBES','verses-and-vibes','Music • Artists • Songwriters • Care','/images/36092411-pexels-photo-36092411.jpeg','Verses and Vibes is where we care for the creators behind the music: the artists and songwriters who pour themselves into every note. Because those who give us so much through their art deserve care in return.','YOU\'RE THE BEAT.\nYOU\'RE THE CHORUS.\nYOU\'RE OFF-KEY AND STILL BEAUTIFUL.\nYOU\'RE LOUDER THAN YOUR DOUBTS.\nYOU\'RE THE VIBE.\nYOU\'RE A REMIX, NOT A MISTAKE.\nWHAT SONG WOULD YOUR HEART PLAY RIGHT NOW?\nPLAY IT.\nPLAY IT TWICE.\nYOU\'RE THE SONG STUCK IN SOMEONE\'S HEAD.\nYOU\'RE SAVAGE.\nYOU\'RE ADORABLE.','published',0,NULL,NULL,'2026-11-10 23:38:54','2026-11-10 23:38:54',NULL);
/*!40000 ALTER TABLE `about_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blogs`
--

DROP TABLE IF EXISTS `blogs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blogs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `published_at` timestamp NULL DEFAULT NULL,
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blogs_slug_unique` (`slug`),
  KEY `blogs_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blogs`
--

LOCK TABLES `blogs` WRITE;
/*!40000 ALTER TABLE `blogs` DISABLE KEYS */;
INSERT INTO `blogs` VALUES (1,'What I Was Facing in That Room','what-i-was-facing-in-that-room','A gentle note: this post talks about alcohol, self-harm, and recovery','/storage/blogs/awf0y7Sg24nhiMD1yKXFgBDGXwd6lo2Ghg7c0xXk.jpg','<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">If you\'ve read my About Me page, you know the moment The Adorable Savage was born: my friend Mike yelling \"SAVAGE!\" from the back of the room. But there\'s more to that day than one word. There\'s what I was facing.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">The program was part of Missing Peace Solutions, LLC, a weekend of [finish this: what the program was about or why you went].</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">When the exercise started, I honestly thought I could do it painlessly and move on to the next thing. I couldn\'t.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">The version of me holding me back was the little girl inside, scared, fearful, and hopeless. She reminded me that I had been silent about my truth for years. I wanted change, but I was afraid that even with change, I still wouldn\'t be enough. Still wouldn\'t be good enough. Still would feel alone. I wanted the change to make my pain go away, the pain of hearing my own voice repeat what I\'d heard before: <i>you are not good enough, you don’t matter.&nbsp; </i>But as I kept going, something else rose up. I wanted to be heard. I wanted to share my voice, not just with that room, but with my community and the world.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">And that\'s when I realized the savage wasn\'t new. She had been there all along.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">Twenty-five years ago, I was lying on the floor in my own alcohol-induced vomit, and I knew that if I kept going, I was going to die. Drinking, cutting, self-sabotage: all of it was taking me to an ending place. I couldn\'t get out of my head.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">I had been in that place before. Every time, I kept drinking or kept cutting, and I was starting to accept that this was just my life. But this time was different. It felt like someone said to me, <b>\"TRUST ME!\"</b></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">I didn\'t trust myself. I had completely abandoned myself. So, I said okay.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">That was my turning point. Looking back, I see her clearly: the fighter who said yes when everything in me wanted to give up. I didn\'t have a name for her yet. Now I do.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">What\'s different today is that I have so much respect for myself and for what I\'ve been through. With respect came some liking, and then some loving. I\'ve learned to love all of me: the good, the not-so-good, and of course, the ugly.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">That deep love is savage love. No love I get from anyone else is like it.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">I didn\'t walk out of that room a new person. I walked out knowing who had been carrying me the whole time. <span style=\"font-family:&quot;Segoe UI Emoji&quot;,sans-serif\">🔥</span></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">So, let me ask you: if you looked back at your hardest moments, who would you find? Maybe your savage has been there all along.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\"><i>\"If you\'re struggling right now, you\'re not alone. In the U.S., you can call or text 988 anytime.</i></span></span></p>','published',1,'2026-11-11 20:41:00',NULL,NULL,'2026-11-11 20:41:30','2026-12-01 21:45:19',NULL),(2,'Test','test','test',NULL,'<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">If you\'ve read my About Me page, you know the moment The Adorable Savage was born: my friend Mike yelling \"SAVAGE!\" from the back of the room. But there\'s more to that day than one word. There\'s what I was facing.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">The program was part of Missing Peace Solutions, LLC, a weekend of [finish this: what the program was about or why you went].</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">When the exercise started, I honestly thought I could do it painlessly and move on to the next thing. I couldn\'t.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">The version of me holding me back was the little girl inside, scared, fearful, and hopeless. She reminded me that I had been silent about my truth for years. I wanted change, but I was afraid that even with change, I still wouldn\'t be enough. Still wouldn\'t be good enough. Still would feel alone. I wanted the change to make my pain go away, the pain of hearing my own voice repeat what I\'d heard before: <i>you are not good enough, you don’t matter.&nbsp; </i>But as I kept going, something else rose up. I wanted to be heard. I wanted to share my voice, not just with that room, but with my community and the world.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">And that\'s when I realized the savage wasn\'t new. She had been there all along.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">Twenty-five years ago, I was lying on the floor in my own alcohol-induced vomit, and I knew that if I kept going, I was going to die. Drinking, cutting, self-sabotage: all of it was taking me to an ending place. I couldn\'t get out of my head.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">I had been in that place before. Every time, I kept drinking or kept cutting, and I was starting to accept that this was just my life. But this time was different. It felt like someone said to me, <b>\"TRUST ME!\"</b></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">I didn\'t trust myself. I had completely abandoned myself. So, I said okay.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">That was my turning point. Looking back, I see her clearly: the fighter who said yes when everything in me wanted to give up. I didn\'t have a name for her yet. Now I do.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">What\'s different today is that I have so much respect for myself and for what I\'ve been through. With respect came some liking, and then some loving. I\'ve learned to love all of me: the good, the not-so-good, and of course, the ugly.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">That deep love is savage love. No love I get from anyone else is like it.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">I didn\'t walk out of that room a new person. I walked out knowing who had been carrying me the whole time. <span style=\"font-family:&quot;Segoe UI Emoji&quot;,sans-serif\">🔥</span></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">So, let me ask you: if you looked back at your hardest moments, who would you find? Maybe your savage has been there all along.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"></p>\r\n\r\n<p class=\"MsoNoSpacing\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\"><i>\"If you\'re struggling right now, you\'re not alone. In the U.S., you can call or text 988 anytime.</i></span></span></p>','published',2,'2026-11-11 20:49:21',NULL,NULL,'2026-11-11 20:49:21','2026-11-11 20:49:43','2026-11-11 20:49:43'),(3,'Feel Deeply. Rise Gently.','test-2','test','/storage/blogs/6bYIzYeAVh9OsGHQRCw97IP9RIeokdXFo4JI79dY.jpg','<p class=\"MsoNoSpacing\"></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\"><i>A gentle note: this post mentions addiction, self-harm, and a health diagnosis.</i></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">These four words sit at the top of my home page. I didn\'t write them. I read them one day, and when I said them out loud, I thought about myself. They describe how I live now.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\"><b>Feel deeply.</b></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">I have always felt deeply. As a little girl, I thought that was what made me special. But my parents told me I didn\'t matter, and I started to believe them.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">During my addiction, I didn\'t want to feel anything. I drank mostly to stop thinking, to get out of my head and not face reality.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">Today, feeling deeply means <i>truth</i>. I feel deeply about humanity. I feel deeply about love. I don\'t run from it anymore.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\"><b>Rise gently.</b></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">For years, I loathed myself. Self-hatred ran through me like my air and blood. I was always thinking of ways to self-harm, self-medicate, and cause myself pain, and none of it was gentle.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">I had risen before, but always quickly, and there was no truth to it. I had no intention of staying sober or of stopping the cutting. I just wanted out of the moment.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">Rising gently is different. It means I can rise by myself, and I can do it <i>for</i> me. It means that by trusting the process, I won\'t only rise, I\'ll stay up and keep moving.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">On a hard day, rising gently looks like this: my hand over my heart, grateful for where I am today. I remember the woman who lived in despair and hopelessness, and I honor how far she\'s come.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\"><b>A real moment.</b></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">Recently I was diagnosed with Sarcoidosis. I could feel my body changing on its own, and I knew the outcome was out of my hands.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">So I got on my knees, gave it to God, and started trusting the process again. It was scary at first. But it has been smoother than I expected, with some real wins along the way.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\"><b>The music that lifts me.</b></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">Music plays a huge part in my life. One song can change my thoughts instantly and help me rise above all the negative that comes.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">When I first heard \"Because You Loved Me\" by Celine Dion, I blew it off. I didn\'t feel loved by my family, and I had no close friends to speak of. But as I grew closer to God, I started singing it to Him. It just made sense. He helped me. He held my head up. He woke me up again and again, because He loved me.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">With new glasses, I began to see myself in a different light. Now I sing that song to myself, for myself, and sometimes to my higher power too.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\"><b>There is no perfect rising.</b></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">I haven\'t found a single book about rising fast or perfectly, and I don\'t think one exists. Rise gently reminds me that this doesn\'t happen on my schedule. There is no hurry.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">To me, <i>gently</i> means with compassion, with love, and with understanding.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">Feeling deeply is my adorable heart. Rising gently is my savage strength. I need both. <span style=\"font-family:&quot;Segoe UI Emoji&quot;,sans-serif\">🔥</span></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\">So wherever you are today, you don\'t have to rise all at once. Put your hand over your heart and rise gently.</span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"></p>\r\n\r\n<p class=\"MsoNoSpacing\" style=\"margin-left:48px\"><span style=\"font-size:12pt\"><span style=\"font-family:Aptos,sans-serif\"><i>\"If you\'re struggling right now, you\'re not alone. In the U.S., you can call or text 988 anytime.\"</i></span></span></p>\r\n\r\n<p class=\"MsoNoSpacing\"></p>','published',2,'2026-11-11 20:55:00',NULL,NULL,'2026-11-11 20:52:00','2026-12-01 21:45:01',NULL),(4,'Why Real Self-Care Starts from the Inside Out (and Why You Must Put Your Own Mask on First)','why-real-self-care-starts-from-the-inside-out-and-why-you-must-put-your-own-mask-on-first',NULL,'/storage/blogs/moiSi4Eo5dLGhsYJaTMJbC2sdhBuOo4M2BgTJFFf.jpg','<h1>We live in a culture that often glorifies exhaustion. Sacrificing your own well-being for family, work, or community is frequently treated as a badge of honor. But when you constantly pour from an empty cup, you eventually run out of anything meaningful to give.</h1>\r\n\r\n<p>Before you can show up effectively, compassionately, and consistently for anyone else, you have to attend to your own foundation. True self-care is not an indulgence or an afterthought—it is the prerequisite for sustainable generosity.</p>\r\n\r\n<hr />\r\n<h2>The Airline Metaphor We Keep Forgetting</h2>\r\n\r\n<p>Every time you board a flight, the safety demonstration repeats the same golden rule: <em>Secure your own oxygen mask before assisting others.</em></p>\r\n\r\n<p>This is not a suggestion born out of selfishness; it is a calculation of survival. If you lose consciousness from lack of oxygen while trying to help the person next to you, neither of you makes it.</p>\r\n\r\n<p>The same principle applies to daily life. When you neglect your health, emotional capacity, or mental clarity to rescue everyone around you, you risk burning out to the point where you become ineffective, irritable, or physically unwell. Taking care of yourself first ensures you remain capable of showing up for the people who rely on you.</p>\r\n\r\n<hr />\r\n<h2>Internal Care: Nurturing What Cannot Be Seen</h2>\r\n\r\n<p>Most discussions about self-care lean heavily toward external rituals, but the real work happens internally. Your inner state dictates how you perceive stress, navigate conflict, and connect with others.</p>\r\n\r\n<h3>1. Emotional Boundaries</h3>\r\n\r\n<p>Saying \"yes\" to someone else often means saying \"no\" to your own peace. Healthy boundaries are not walls designed to keep people out; they are gates designed to preserve your energy. Learning to say no without guilt is one of the most profound acts of internal self-care.</p>\r\n\r\n<h3>2. Mental Decompression</h3>\r\n\r\n<p>A crowded mind cannot offer genuine presence. Taking time each day for silence—whether through meditation, journaling, reading, or simply sitting without a screen—allows your nervous system to downshift. When your inner world feels calm, your external interactions follow suit.</p>\r\n\r\n<h3>3. Self-Compassion and Self-Talk</h3>\r\n\r\n<p>Pay attention to the tone you use with yourself when things go wrong. If your inner dialogue is harsh, critical, or unforgiving, you will project that tension outward. Cultivating a patient, realistic voice internally softens your edges and builds resilience.</p>\r\n\r\n<hr />\r\n<h2>External Care: Respecting the Vessel</h2>\r\n\r\n<p>Your physical body is the vehicle through which you experience life and help others. When you ignore its basic biological needs, your emotional and mental stamina deteriorate rapidly.</p>\r\n\r\n<h3>1. The Non-Negotiables: Sleep and Fuel</h3>\r\n\r\n<p>No amount of positive thinking can compensate for chronic sleep deprivation or poor nutrition. Prioritizing seven to eight hours of rest and feeding your body nutritious, sustaining meals is the most pragmatic form of self-respect. When your biological baseline is stable, your patience, empathy, and focus naturally expand.</p>\r\n\r\n<h3>2. Movement as Medicine</h3>\r\n\r\n<p>Exercise does not have to be an intense, punishing workout. Gentle movement—a walk outside, stretching, swimming, or dancing—helps discharge accumulated stress hormones and reconnects you to physical sensations. Movement clears stagnant energy and restores mental clarity.</p>\r\n\r\n<h3>3. Creating a Restorative Environment</h3>\r\n\r\n<p>Your physical surroundings affect your mood. Tidying your living space, stepping into natural sunlight, or carving out a quiet, comfortable corner for yourself signals to your brain that your comfort and peace matter.</p>\r\n\r\n<hr />\r\n<h2>Shift from \"Selfish\" to \"Sustainable\"</h2>\r\n\r\n<p>The greatest obstacle to self-care is often the voice that whispers, <em>You have too much to do for other people to focus on yourself right now.</em></p>\r\n\r\n<p>To overcome this, reframe self-care as an act of stewardship rather than self-indulgence. When you eat well, sleep deeply, honor your boundaries, and quiet your mind, you do not take anything away from those you love. Instead, you offer them the best version of yourself, rather than whatever depleted scraps remain at the end of the day.</p>\r\n\r\n<p>Take ten minutes today to check in with your internal and external needs. What is one small, necessary thing your body or mind has been asking for? Start there.</p>','published',3,'2026-11-13 13:53:00',NULL,NULL,'2026-11-13 13:53:06','2026-11-13 13:54:02',NULL),(5,'From Self-Sabotage to Self-Love: The Road I Didn\'t Think I\'d Survive','from-self-sabotage-to-self-love-the-road-i-didnt-think-id-survive',NULL,'/storage/blogs/JVEI6rSrMVYKdKKaOrEkDp0nKYpqvmSq92JZEW7J.jpg','<p>There was a time when I wasn\'t my own friend. I was my harshest critic, my most reliable saboteur, and the voice in my head that whispered <em>you don\'t deserve this</em> every time something good came close.</p>\r\n\r\n<p>If you\'re reading this from that place, I want you to know something first: I see you. And I\'m not writing this from a mountaintop of perfect healing. I\'m writing it from a little further down the road, looking back and waving you forward.</p>\r\n\r\n<h2>The Quiet Ways I Worked Against Myself</h2>\r\n\r\n<p>Self-sabotage rarely announces itself. For me, it looked like:</p>\r\n\r\n<ul>\r\n	<li><strong>Pulling away</strong> from people who genuinely cared, because I was convinced they\'d leave eventually anyway</li>\r\n	<li><strong>Procrastinating</strong> on things that mattered, then using the failure as proof I was never good enough</li>\r\n	<li><strong>Neglecting my body</strong>: skipping meals, staying up until 3 a.m., ignoring every signal that I needed rest</li>\r\n	<li><strong>Talking to myself</strong> in a way I would never speak to another human being</li>\r\n</ul>\r\n\r\n<p>The cruel thing about self-loathing is that it builds its own evidence. You believe you\'re unworthy, so you act in ways that create chaos, and then the chaos confirms what you already believed. It\'s a closed loop, and from the inside, it feels like the truth.</p>\r\n\r\n<h2>The Crack Where the Light Got In</h2>\r\n\r\n<p>I wish I could say there was one dramatic moment that changed everything. Honestly, it was smaller than that.</p>\r\n\r\n<p><em>[This is a great place to share your specific turning point: a conversation, a rock-bottom moment, a realization, a person, or even an ordinary day when something shifted.]</em></p>\r\n\r\n<p>What I remember most is asking myself a question I\'d never really considered: <strong>What if I\'m not the problem I think I am? What if I\'m just a person who\'s been hurting for a long time?</strong></p>\r\n\r\n<p>That question didn\'t fix anything. But it cracked the loop open just enough.</p>\r\n\r\n<h2>Self-Care Wasn\'t Bubble Baths (At First)</h2>\r\n\r\n<p>When people talk about self-care, they often picture face masks and candles. Those are lovely, but my early self-care looked a lot less glamorous:</p>\r\n\r\n<ul>\r\n	<li>Drinking a glass of water when I didn\'t feel like I deserved to take care of myself</li>\r\n	<li>Going to bed at a reasonable hour, even when the old voice said <em>what\'s the point?</em></li>\r\n	<li>Saying \"no\" to something and sitting with the guilt instead of caving</li>\r\n	<li>Reaching out to one person when every instinct told me to isolate</li>\r\n</ul>\r\n\r\n<p>Here\'s what I learned: <strong>self-care is often an act of defiance before it becomes an act of love.</strong> You do the caring thing <em>before</em> you feel worthy of it. You act your way into a new way of believing, not the other way around.</p>\r\n\r\n<h2>How Self-Loathing Became the Soil for Self-Love</h2>\r\n\r\n<p>This is the part I really want you to hear: my darkest years weren\'t wasted.</p>\r\n\r\n<p>The same intensity I once turned against myself, I slowly learned to turn toward myself. The voice that was so skilled at finding my flaws became, with practice, a voice that could notice my effort. The person who knew exactly how deep the pain went became the person who could offer myself, and eventually others, real compassion.</p>\r\n\r\n<p>Self-loathing taught me exactly what I needed. Every harsh word showed me where I was craving gentleness. Every act of sabotage pointed to a fear that needed tending, not punishing.</p>\r\n\r\n<p>Negative doesn\'t magically flip to positive. But it can <em>transform</em>, the way compost becomes the soil where something new grows.</p>\r\n\r\n<h2>What Self-Love Looks Like for Me Now</h2>\r\n\r\n<p>It\'s not constant confidence. Some days the old voice still shows up. The difference is that now I recognize it. I can say, <em>\"I hear you, but you don\'t get to drive anymore.\"</em></p>\r\n\r\n<p>Self-love today means:</p>\r\n\r\n<ul>\r\n	<li><strong>Forgiving myself</strong> faster when I fall into old patterns</li>\r\n	<li><strong>Celebrating small wins</strong> without immediately minimizing them</li>\r\n	<li><strong>Protecting my peace</strong>, even when it disappoints someone</li>\r\n	<li><strong>Treating my needs as valid</strong>, not as burdens</li>\r\n	<li><strong>Speaking to myself</strong> like someone I\'m rooting for</li>\r\n</ul>\r\n\r\n<h2>If You\'re Still in the Dark</h2>\r\n\r\n<p>I won\'t tell you it\'s easy, and I won\'t tell you it\'s quick. But I will tell you it\'s possible.</p>\r\n\r\n<p>Start smaller than you think you need to. One kind thought. One glass of water. One honest conversation. You don\'t have to love yourself today. You just have to be a little less cruel than yesterday.</p>\r\n\r\n<p>And if the weight feels too heavy to carry alone, please reach out to a friend, a counselor, or a support line. Asking for help isn\'t weakness. It was one of the bravest, most self-loving things I ever did.</p>\r\n\r\n<p>The person you are becoming is worth fighting for. I promise. I\'m living proof.</p>\r\n\r\n<p><em>With love, from someone who\'s been there,</em><br />\r\n<em>The Adorable Savage&nbsp;</em></p>','published',4,'2026-11-23 17:05:15',NULL,NULL,'2026-11-23 17:05:15','2026-11-23 17:05:15',NULL),(6,'Real. Raw. Relatable.','real-raw-relatable',NULL,'/storage/blogs/y04tMu2x6usSyu3e3FUHyKGJmvegQZUPPg6Rgfeu.jpg','<h1><em>Some days, one word does all the heavy lifting.</em></h1>\r\n\r\n<p>Some days I wake up ready to take on the world. Some days I move the same load of laundry from the bed to the chair and call it a system.</p>\r\n\r\n<p>Both days count.</p>\r\n\r\n<p>That’s the heart of <strong>The Adorable Savage</strong>. I can be sweet and still tell you no. I can know better and still text my best friend, “So… guess what I did.” And I can have a good life and still have a Tuesday that gets on my last damn nerve.</p>\r\n\r\n<p>Real, raw, and relatable are the words I come back to because they give me room to be all of that. But they don’t always show up together. Sometimes one defines a day. Sometimes it takes a whole year to understand what one of them was trying to tell me.</p>\r\n\r\n<h2>Real is admitting what kind of day it is</h2>\r\n\r\n<p>Some days, being real is as simple as answering “How are you?” without saying “Good!” before I’ve even checked.</p>\r\n\r\n<p>Maybe I’m good. Maybe I’m hungry and one group text away from turning my phone off. Maybe something wonderful happened this morning and something hurt my feelings by lunch. One doesn’t cancel out the other.</p>\r\n\r\n<p>The older I get, the less interested I am in giving a day a single grade. I’d rather notice what was actually in it. Sometimes the best part of a lousy day is sitting in the car with a friend for forty minutes after we both said we had to go.</p>\r\n\r\n<h2>Raw is living through the year before you know what to call it</h2>\r\n\r\n<p>You know how people say, “That was the year I learned to trust myself”? I love that for them. In the middle of the year, though, it probably sounded more like, “Can I call you? I know we already talked about this.”</p>\r\n\r\n<p>Raw is the part before the story makes sense. Maybe you miss something you chose to leave. Maybe you get exactly what you wanted and need a minute to admit it doesn’t feel the way you thought it would.</p>\r\n\r\n<p>And raw doesn’t mean everybody gets a front-row seat. Some things I can write about. Some things belong in a conversation with someone who knows when to give advice and when to just slide the fries a little closer.</p>\r\n\r\n<h2>Relatable is how we find each other</h2>\r\n\r\n<p>There’s a particular kind of relief in telling someone a thing you were sure made you weird and hearing them say, “Wait. You do that too?”</p>\r\n\r\n<p>I think about how many friendships started because somebody went first. Somebody admitted they were lonely, or overwhelmed, or had been sitting in the driveway for ten minutes because nobody in the car was asking them for anything. And the other person laughed—not because it was ridiculous, but because they’d done it on Thursday.</p>\r\n\r\n<p>Over a lifetime, those little <em>me too</em> moments add up. They’re how an acquaintance becomes the person you call from the grocery store because something funny happened in aisle six and it can’t wait.</p>\r\n\r\n<p>That’s what I want this corner of the internet to feel like. I’ll tell you what happened in aisle six. I’ll tell you when I’m still figuring out the bigger stuff. And if you’ve got a clean load of laundry on the chair right now, pull up a different chair. We’ve got plenty to talk about.</p>\r\n\r\n<p><strong>So what’s defining life for you right now: a real day, a raw year, or a moment that made you say, “Oh, thank God it’s not just me”?</strong></p>','published',5,'2026-12-02 22:30:00',NULL,NULL,'2026-12-02 22:30:22','2026-12-02 22:31:44',NULL),(7,'Back to the Simple Things: A Faith-Inspired Look at Essential Oils','back-to-the-simple-things-a-faith-inspired-look-at-essential-oils',NULL,'/storage/blogs/S5mAt9AiIRh2y5tiT9gx0WxLXUjpBUUZbWZi2iQR.jpg','<h1>Sometimes the best way to learn about an essential oil is to smell it for yourself. You might love the bright scent of orange, prefer something woodsy, or decide that fragrance just isn’t your thing. That’s why, as a doTERRA Wellness Advocate, I like to start with an <strong>essential oil experience</strong>, not a shopping list.</h1>\r\n\r\n<h2>Why natural options appeal to so many people</h2>\r\n\r\n<p>There’s a renewed interest in simple, plant-based choices, though what feels like a rediscovery to some people is a tradition others never left behind. Think of the herbs someone grew in their grandmother’s garden or the citrus peels they simmered on the stove to make the house smell inviting. Scent has long been part of how people make a home feel like home.</p>\r\n\r\n<p>For me, that interest is also rooted in faith. I see the variety of plants and scents in creation as a God-given gift, and taking a moment to notice them is one small way I practice gratitude. That doesn’t mean everything natural is automatically safe or that an oil should replace medical care. It means I can appreciate what comes from nature while still being thoughtful about how I use it.</p>\r\n\r\n<h2>Not everyone experiences oils the same way</h2>\r\n\r\n<p>Some people enjoy lavender as part of their evening routine because they like the way it marks the end of the day. Others would rather open a window than run a diffuser. Some are curious but skeptical of the health claims they’ve heard, and others avoid fragrance altogether because it bothers them. Those are all valid perspectives.</p>\r\n\r\n<p>When I share an oil, my favorite question isn’t “Can you feel it working?” It’s <strong>“What do you think of the scent?”</strong> That leaves room for an honest answer without turning a personal preference into a health promise.</p>\r\n\r\n<h2>What might the future hold for essential oils?</h2>\r\n\r\n<p>I hope the next chapter is less about bigger claims and more about better information: clearer labels, more transparency about where oils come from, and practical guidance on safe use. Essential oils are concentrated, and it matters how they’re used, especially around children, pets, and people sensitive to fragrance.</p>\r\n\r\n<p>I also hope we get more comfortable saying, “I just like how it smells.” An oil doesn’t have to solve a problem to earn a place in someone’s routine.</p>\r\n\r\n<p>If you’re curious, I’d love to share a few scents and let you decide what you enjoy. If you’d like to purchase something afterward, I can help with that as a doTERRA Wellness Advocate. And if all you take away is the discovery that you like orange more than lavender, that’s a perfectly good essential oil experience.</p>','published',6,'2026-12-03 01:57:54',NULL,NULL,'2026-12-03 01:57:54','2026-12-03 01:57:54',NULL);
/*!40000 ALTER TABLE `blogs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('adorable-savage-cache-admn@admin.com|119.73.104.217','i:2;',1796078056),('adorable-savage-cache-admn@admin.com|119.73.104.217:timer','i:1796078056;',1796078056),('adorable-savage-cache-app.settings','a:13:{s:10:\"site_title\";s:19:\"The Adorable Savage\";s:9:\"site_logo\";s:62:\"/storage/branding/5nmbT1zL22oXw5UQcUsAEHqzjeWEUzz4vidtHa50.png\";s:11:\"footer_logo\";N;s:12:\"site_favicon\";N;s:9:\"copyright\";s:55:\"© 2026 The Adorable Savage • Made with Love and Joy!\";s:11:\"mail_mailer\";s:4:\"smtp\";s:9:\"mail_host\";s:0:\"\";s:9:\"mail_port\";s:3:\"587\";s:13:\"mail_username\";s:0:\"\";s:13:\"mail_password\";s:0:\"\";s:15:\"mail_encryption\";s:3:\"tls\";s:17:\"mail_from_address\";s:0:\"\";s:14:\"mail_from_name\";s:19:\"The Adorable Savage\";}',2111622216);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_category`
--

DROP TABLE IF EXISTS `event_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `heading` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `event_category_slug_unique` (`slug`),
  KEY `event_category_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_category`
--

LOCK TABLES `event_category` WRITE;
/*!40000 ALTER TABLE `event_category` DISABLE KEYS */;
INSERT INTO `event_category` VALUES (1,'MUSIC','Music Highlights','music',NULL,'Music highlights, local venues, upcoming shows, and announcements.','published',NULL,NULL,'2026-11-10 23:38:54','2026-11-10 23:38:54',NULL),(2,'WELLNESS','Wellness','wellness',NULL,'Wellness-related information, updates, and announcements.','published',NULL,NULL,'2026-11-10 23:38:54','2026-11-23 17:06:55','2026-11-23 17:06:55'),(3,'COMMUNITY','Community','community',NULL,'Community activities, updates, and announcements.','published',NULL,NULL,'2026-11-10 23:38:54','2026-11-10 23:38:54',NULL),(4,'WELLNESS','Wellness','education',NULL,'<p>Educational information, resources, updates, and announcements.</p>','published',NULL,NULL,'2026-11-10 23:38:54','2026-12-03 01:37:43',NULL);
/*!40000 ALTER TABLE `event_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_category_posts`
--

DROP TABLE IF EXISTS `event_category_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_category_posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_category_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `video_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `event_category_posts_slug_unique` (`slug`),
  KEY `event_category_posts_event_category_id_foreign` (`event_category_id`),
  KEY `event_category_posts_status_index` (`status`),
  CONSTRAINT `event_category_posts_event_category_id_foreign` FOREIGN KEY (`event_category_id`) REFERENCES `event_category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_category_posts`
--

LOCK TABLES `event_category_posts` WRITE;
/*!40000 ALTER TABLE `event_category_posts` DISABLE KEYS */;
INSERT INTO `event_category_posts` VALUES (1,3,'Be Kind.','be-kind',NULL,NULL,'<p>Just Be Kind.</p>','published',0,NULL,NULL,'2026-12-03 01:45:24','2026-12-03 01:46:44','2026-12-03 01:46:44');
/*!40000 ALTER TABLE `event_category_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_category_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_date` date DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `venue` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `events_slug_unique` (`slug`),
  KEY `events_event_category_id_foreign` (`event_category_id`),
  KEY `events_event_date_index` (`event_date`),
  KEY `events_status_index` (`status`),
  CONSTRAINT `events_event_category_id_foreign` FOREIGN KEY (`event_category_id`) REFERENCES `event_category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (1,1,'Verses & Vibes Presents \"Every Lyric Has a Story\" Singer/Songwriter Circle','verses-vibes-open-mic-night','2027-01-01','Florida',NULL,'/storage/events/uNxJPayZKEpp4KqmcyQELTyNMyRVrU0osjsTKqr1.jpg','<p><span style=\"font-size:12px;\">Every month, I will sponsor a singer/songwriter circle called Verses and Vibes with The Adorable Savage presents \"Every Lyric has a Story\".</span></p>\r\n\r\n<p><span style=\"font-size:12px;\">This will be an amazing time with 3 different singer/songwriters in a local venue.&nbsp; Sharing their stories of songwriting, music, craft, etc.&nbsp; Because, every lyric has a story!</span></p>','published',NULL,NULL,'2026-11-10 23:38:54','2026-12-04 16:20:48',NULL),(2,2,'Unapologetic Wellness Circle','unapologetic-wellness-circle','2026-11-19',NULL,NULL,'/images/5046356-pexels-photo-5046356.jpeg','Breathwork, boundary-setting, and joy as practice.','published',NULL,NULL,'2026-11-10 23:38:54','2026-11-14 22:18:57','2026-11-14 22:18:57'),(3,4,'Essential Oils and Crystals 101 and then some...','oils-crystals-101','2027-01-01','Florida',NULL,'/storage/events/0sWhCMv2ubSGtw7x2Guve2xnxHuEkjwcdAnxr4cx.jpg','<p><span style=\"font-size:11px;\">My love for doTERRA Essential Oils, I truly want to share with others. If you hadn\'t had an essential oil experience, send me a message and I will have free samples for you.&nbsp;&nbsp;Over the past few years, my interest in crystals has been let\'s say Abundant!&nbsp; There are so many crystals, shapes, colors, benefits...&nbsp; what\'s not to love?</span></p>\r\n\r\n<p></p>','published',NULL,NULL,'2026-11-10 23:38:54','2026-12-04 16:20:54',NULL),(4,3,'Community Social: Game Night','sobriety-social-game-night','2026-12-02',NULL,NULL,'/images/4880405-pexels-photo-4880405.jpeg','Laughter is the best medicine, but we have snacks too.','published',NULL,NULL,'2026-11-10 23:38:54','2026-11-14 22:18:41','2026-11-14 22:18:41'),(5,3,'So Much To Do, So Little Time...','community-market','2027-01-01','Florida',NULL,'/images/16934835-pexels-photo-16934835.jpeg','<p>So much around Pinellas County, Florida to do, I can never make up my mind...&nbsp; &nbsp;If you have a favorite place and you would like to share, please drop me a note on here...&nbsp;</p>','published',NULL,NULL,'2026-11-10 23:38:54','2026-12-04 16:21:16',NULL),(6,1,'Verses and Vibes Presents \"TBD\"','verses-and-vibes-presents-tbd','2027-01-01','Florida',NULL,NULL,'<p>Verses and Vibes Presents \"TBD\" Name TBD soon.&nbsp; this will be an event where&nbsp; multiple artists will share the stage and sing only original songs.&nbsp; An bi-annual concert of musicians, singers, songwriters,&nbsp;</p>','published',NULL,NULL,'2026-12-03 01:42:36','2026-12-04 16:20:34',NULL);
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gallery`
--

DROP TABLE IF EXISTS `gallery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gallery` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `gallery_category_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gallery_slug_unique` (`slug`),
  KEY `gallery_gallery_category_id_foreign` (`gallery_category_id`),
  KEY `gallery_status_index` (`status`),
  CONSTRAINT `gallery_gallery_category_id_foreign` FOREIGN KEY (`gallery_category_id`) REFERENCES `gallery_category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gallery`
--

LOCK TABLES `gallery` WRITE;
/*!40000 ALTER TABLE `gallery` DISABLE KEYS */;
INSERT INTO `gallery` VALUES (1,2,'joy is a practice.','joy-is-a-practice','/images/5046356-pexels-photo-5046356.jpeg','<p>joy is a practice.</p>','draft','joy is a practice.','joy is a practice.','2026-11-10 23:38:54','2026-11-11 22:55:18',NULL),(2,1,'soft power is real.','soft-power-is-real','/images/16934835-pexels-photo-16934835.jpeg','<p>soft power is real.</p>','published','soft power is real.','soft power is real.','2026-11-10 23:38:54','2026-11-11 22:57:54',NULL),(3,2,'joy is a practice.','joy-is-a-practice-2','/images/4880405-pexels-photo-4880405.jpeg','<p>joy is a practice.</p>','draft','joy is a practice.','joy is a practice.','2026-11-10 23:38:54','2026-11-11 22:55:28',NULL),(4,4,'soft power is real.','soft-power-is-real-2','/images/20169846-pexels-photo-20169846.jpeg','<p>soft power is real.</p>','published','soft power is real.','soft power is real.','2026-11-10 23:38:54','2026-11-11 22:58:06',NULL),(5,2,'joy is a practice.','joy-is-a-practice-3','/images/36092411-pexels-photo-36092411.jpeg','<p>joy is a practice.</p>','draft','joy is a practice.','joy is a practice.','2026-11-10 23:38:54','2026-11-11 22:55:35',NULL),(6,1,'soft power is real.','soft-power-is-real-3','/images/29072916-pexels-photo-29072916.jpeg','<p>soft power is real.</p>','draft','soft power is real.','soft power is real.','2026-11-10 23:38:54','2026-11-11 22:58:34',NULL),(7,2,'joy is a practice.','joy-is-a-practice-4','/images/11435367-pexels-photo-11435367.jpeg','<p>joy is a practice.</p>','draft','joy is a practice.','joy is a practice.','2026-11-10 23:38:54','2026-11-11 22:56:01',NULL),(8,3,'soft power is real.','soft-power-is-real-4','/images/5046356-pexels-photo-5046356.jpeg','<p>soft power is real.</p>','published','soft power is real.','soft power is real.','2026-11-10 23:38:54','2026-11-11 22:58:44',NULL);
/*!40000 ALTER TABLE `gallery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gallery_category`
--

DROP TABLE IF EXISTS `gallery_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gallery_category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `gallery_category_slug_unique` (`slug`),
  KEY `gallery_category_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gallery_category`
--

LOCK TABLES `gallery_category` WRITE;
/*!40000 ALTER TABLE `gallery_category` DISABLE KEYS */;
INSERT INTO `gallery_category` VALUES (1,'IG','ig',NULL,'Instagram gallery posts.','published','Instagram','Instagram moments from The Adorable Savage.','2026-11-10 23:38:54','2026-11-10 23:38:54',NULL),(2,'TT','tt',NULL,'TikTok gallery posts.','published','TikTok','TikTok moments from The Adorable Savage.','2026-11-10 23:38:54','2026-11-11 22:57:11','2026-11-11 22:57:11'),(3,'YT','yt',NULL,NULL,'published',NULL,NULL,'2026-11-11 22:56:47','2026-11-11 22:56:47',NULL),(4,'FB','fb','/storage/gallery-categories/HkUo0iqSli3Xk8xuewxfDhyPTV98Ow6kSBFBGBRj.png',NULL,'published',NULL,NULL,'2026-11-11 22:56:57','2026-11-23 17:17:09',NULL);
/*!40000 ALTER TABLE `gallery_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_09_01_000001_create_settings_table',1),(5,'2026_09_03_000001_add_profile_image_to_users_table',1),(6,'2026_09_03_000002_create_pages_table',1),(7,'2026_09_04_000001_add_custom_fields_to_pages_table',1),(8,'2026_09_04_000001_create_about_posts_table',1),(9,'2026_09_05_000001_create_program_category_table',1),(10,'2026_09_05_000002_create_program_posts_table',1),(11,'2026_09_08_000001_create_event_category_table',1),(12,'2026_09_08_000002_create_events_table',1),(13,'2026_09_08_000003_create_gallery_category_table',1),(14,'2026_09_08_000004_create_gallery_table',1),(15,'2026_09_08_000005_add_seo_fields_to_about_posts_table',1),(16,'2026_09_08_000006_add_seo_fields_to_event_category_table',1),(17,'2026_09_08_000007_add_seo_fields_to_events_table',1),(18,'2026_10_17_000001_add_sort_order_to_about_posts_table',1),(19,'2026_10_19_000001_create_blogs_table',1),(20,'2026_10_20_000001_add_ticker_text_to_pages_and_about_posts',1),(21,'2026_11_10_000001_add_heading_to_event_category_table',1),(22,'2026_11_10_000002_create_event_category_posts_table',1),(23,'2026_12_04_000001_add_location_and_venue_to_events_table',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `page_template` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `ticker_text` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` text COLLATE utf8mb4_unicode_ci,
  `custom_fields` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pages_slug_unique` (`slug`),
  KEY `pages_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages`
--

LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES (1,'Home','home','home','/storage/pages/PTXz9oFx4ONB09W0kqUlEOLb9p4NoOJInEQrCctq.jpg','<h2>Feel deeply. Rise gently.</h2>\r\n\r\n<h2><em>Adorable heart. Savage strength.</em></h2>\r\n\r\n<p><strong>Welcome</strong></p>\r\n\r\n<p>Come as you are. You are welcome here.</p>\r\n\r\n<p>This is a space for honest stories, meaningful music, healing, hope, and the courage to keep moving forward. Here, a tender heart and fierce strength can live side by side.</p>','YOU\'RE SOFT.\r\nYOU\'RE WILD.\r\nYOU\'RE THE VIBE.\r\nYOU\'RE ALLOWED TO REST.\r\nYOU\'RE STILL HERE. THAT COUNTS.\r\nWHAT IF YOU\'RE ALREADY ENOUGH?\r\nYOU\'RE WONDERFUL.\r\nYOU\'RE SAVAGE.\r\nYOU\'RE ADORABLE.','published','Home','A culture platform for authentic voices, unapologetic wellness, and community connection.','[]','2026-11-10 23:38:53','2026-11-11 16:56:15',NULL),(2,'About Us','about','about-us',NULL,'<p>— WHAT WE DO</p>\n<h2>About The <em>Adorable Savage</em></h2>\n<p>We\'re Adorably Savage: a place where healing, honesty, and resilience come together, no matter what you\'re walking through. Real. Raw. Relatable. We believe self-love and self-empowerment aren\'t one size fits all. That\'s why we built three spaces, each meeting you exactly where you are:</p>',NULL,'published','About — The Adorable Savage','Learn about The Adorable Savage community, programs, and philosophy.',NULL,'2026-11-10 23:38:53','2026-11-10 23:38:53',NULL),(3,'Programs','programs','programs',NULL,NULL,NULL,'published','Programs — The Adorable Savage','Explore Unfiltered Wellness and Adorably Human programs.',NULL,'2026-11-10 23:38:53','2026-11-13 13:41:41','2026-11-13 13:41:41'),(4,'Come Find Me!','events','events',NULL,'<p>See where The Adorable Savage is showing up next — from community gatherings and wellness experiences to music and special events.</p>',NULL,'published','Events — The Adorable Savage','See where The Adorable Savage is showing up next.','[]','2026-11-10 23:38:53','2026-11-20 18:38:38',NULL),(5,'Stay in the vibe','stay-vibe','stay-vibe',NULL,'<p>Follow The Adorable Savage for inspiration, wellness conversations, music, events, community moments, and everyday doses of joy.</p>',NULL,'published','Stay Vibe — The Adorable Savage','Follow The Adorable Savage for inspiration, wellness, music, and community.','[]','2026-11-10 23:38:53','2026-11-20 18:38:52',NULL),(6,'Get in touch','contact','contact',NULL,'<p>Questions, partnerships, press, or just saying hi — we\'d love to hear from you. Real humans. Real replies.</p>','YOU\'RE SOFT.\r\nYOU\'RE WILD.\r\nYOU\'RE ADORABLE.\r\nREACH OUT ANYTIME.','published','Contact — The Adorable Savage','Get in touch with The Adorable Savage. Reach out about programs, events, partnerships, or community.','[{\"name\": \"eyebrow\", \"value\": \"SAY HELLO\"}, {\"name\": \"email\", \"value\": \"theadorablesavage143@gmail.com\"}, {\"name\": \"phone\", \"value\": \"\"}, {\"name\": \"location\", \"value\": \"Saint Petersburg, Florida\"}, {\"name\": \"form_heading\", \"value\": \"Send a note\"}, {\"name\": \"form_button\", \"value\": \"SEND MESSAGE\"}, {\"name\": \"form_note\", \"value\": \"No spam. Just real humans reading real messages.\"}, {\"name\": \"instagram\", \"value\": \"\"}]','2026-11-10 23:38:53','2026-11-14 22:10:58',NULL),(7,'Get Involved','get-involved','get-involved',NULL,'<p>The Adorable Savage is the belief that every person walks into this life already carrying what they need to live it — the tenderness and the grit, the tears and the fight. Most of us were taught to pick one. We don\'t. Through music, natural wellness, and the honest work of learning to love yourself, we help people meet the whole of who they already are.</p>','GIVE.\nHELP.\nPARTNER.\nCREATE.\nYOU BELONG HERE.','published','Get Involved — The Adorable Savage','Donate, volunteer, sponsor, or share your craft with The Adorable Savage community.','[{\"name\": \"eyebrow\", \"value\": \"BE PART OF IT\"}, {\"name\": \"closing\", \"value\": \"No perfect entry — just you, showing up.\"}, {\"name\": \"pillar_1_name\", \"value\": \"Real, Raw, Relatable\"}, {\"name\": \"pillar_1_tagline\", \"value\": \"Where truth hits the pavement.\"}, {\"name\": \"pillar_2_name\", \"value\": \"Verses And Vibes\"}, {\"name\": \"pillar_2_tagline\", \"value\": \"Every lyric holds a story.\"}, {\"name\": \"pillar_3_name\", \"value\": \"Unapologetic Wellness\"}, {\"name\": \"pillar_3_tagline\", \"value\": \"You just needed someone to go first.\"}, {\"name\": \"donate_title\", \"value\": \"Donate\"}, {\"name\": \"donate_text\", \"value\": \"Your gift keeps the mic on, the classes free or low-cost, and the door open for someone who\'s ready to change.\"}, {\"name\": \"donate_cta\", \"value\": \"DONATE TODAY\"}, {\"name\": \"donate_url\", \"value\": \"/donate\"}, {\"name\": \"donate_note\", \"value\": \"Every donation is tax-deductible to the extent allowed by law — 501(c)(3) is pending.\"}, {\"name\": \"volunteer_title\", \"value\": \"Volunteer\"}, {\"name\": \"volunteer_text\", \"value\": \"Help run events, host a circle, teach a class, or share a skill. If you have a gift, we have a place for it.\"}, {\"name\": \"volunteer_cta\", \"value\": \"APPLY TO VOLUNTEER\"}, {\"name\": \"volunteer_url\", \"value\": \"/contact\"}, {\"name\": \"sponsor_title\", \"value\": \"Sponsor or Partner\"}, {\"name\": \"sponsor_text\", \"value\": \"Local businesses and venues: partner with us on an open mic, a wellness event, or a yoga series and put your name behind something that matters.\"}, {\"name\": \"sponsor_cta\", \"value\": \"PARTNER WITH US\"}, {\"name\": \"sponsor_url\", \"value\": \"/contact\"}, {\"name\": \"artists_title\", \"value\": \"Artists & Practitioners\"}, {\"name\": \"artists_text\", \"value\": \"Want to be interviewed, perform, or lead a workshop? Reach out.\"}, {\"name\": \"artists_cta\", \"value\": \"GET IN TOUCH\"}, {\"name\": \"artists_url\", \"value\": \"/contact\"}]','2026-11-10 23:38:53','2026-11-13 13:42:20','2026-11-13 13:42:20'),(8,'The Adorable Savage','the-adorable-savage','adorable-savage',NULL,'<h2>What part of you has been waiting to be seen?</h2>\r\n\r\n<p>I\'m not here to tell you healing is pretty.</p>\r\n\r\n<p>I survived abuse. I did the therapy. I\'m now in my 25th year of recovery. It was raw, messy, and worth every second. And I\'m still soft.</p>\r\n\r\n<p>A puppy is cute. A baby is cute. But a survivor who stayed tender, who still feels everything and still loves?</p>\r\n\r\n<p class=\"intro-signature\"><strong>That\'s not cute. That\'s Adorable.</strong></p>\r\n\r\n<p>And it took a Savage to get here.</p>\r\n\r\n<p>I\'m The Adorable Savage, and I\'m living proof that you can walk through the fire and stay tender on purpose.</p>\r\n\r\n<p>So let me ask you:</p>\r\n\r\n<p><strong>What truth about yourself are you ready to say out loud?</strong></p>\r\n\r\n<p class=\"intro-cta\"><a href=\"#meet-section\">Come on in. Let\'s get real.</a></p>','CUTE IS GIVEN.\r\nADORABLE IS EARNED.\r\nSOFT ON PURPOSE.\r\nSAVAGE ENOUGH TO RISE.\r\nBOTH. ALWAYS.','published','About Me','Cute is given. Adorable is earned. Meet Lyann Noe — The Adorable Savage. Soft enough to feel it all. Savage enough to keep going.','[{\"name\": \"eyebrow\", \"value\": \"ABOUT ME\"}, {\"name\": \"tagline\", \"value\": \"Cute is given. Adorable is earned.\"}, {\"name\": \"meet_heading\", \"value\": \"Meet The Adorable Savage\"}, {\"name\": \"meet_body\", \"value\": \"<p>I\'ve worn a lot of glasses in my life. The ones that told me I was too much. The ones that told me I wasn\'t enough.</p>\\n<p>Then I found a clearer pair.</p>\\n<p>Through these, I could finally see that Adorable is something you earn. It\'s the woman who survived what should have hardened her and chose to stay soft anyway. Adorable isn\'t just the outside; it\'s the inside. It\'s the part that feels everything, that cares, that stays open when shutting down would be so much easier.</p>\\n<p>After 25 years of continuous recovery, years of therapy, and more than my share of being hurt, I\'ll say it plainly: I\'ve risen to the top of Adorable. Not despite what I\'ve been through. Because of it.</p>\\n<p>Savage came later, from a friend who saw it in me in a single moment. The Savage is the part that gets back up. The part that sets the boundary and does the hard thing anyway.</p>\\n<p>I know the ground I\'m standing on. Twenty-five years of recovery from addiction. A survivor of abuse in just about every form it comes in: sexual, physical, emotional, mental, verbal. People have asked me how I made it through all of that.</p>\\n<p>That\'s the Savage.</p>\\n<p>But here\'s what I\'ve learned: what I have isn\'t a secret. I was given exactly what I needed; I just had to learn to see it. Somewhere in the mess, I started looking through those clearer glasses, and with a little reassurance, I began to trust what I saw. I started to truly, honestly, freely love myself. Not the polished version. The whole being. Flaws and strengths, grit and tears, inside and out.</p>\\n<p>That\'s the Adorable.</p>\\n<p>And once that happened, the rest started to move. I could grieve. I could heal. I went from victim to victor. I could live without the things that used to run my life. Eventually I loved myself as much as I loved the people around me. I\'d always been able to love others without loving myself, but it wasn\'t real. It couldn\'t be.</p>\\n<p>Now it is.</p>\\n<p>It was slow. It was Adorable. And it was deeply, stubbornly Savage.</p>\\n<p>My friends know me, but not all of me. This is my way of opening up the rest, because I want you to see that if I could do this, you can do anything.</p>\"}, {\"name\": \"pull_quote\", \"value\": \"Adorable Savage. Both. Always.\"}, {\"name\": \"origin_heading\", \"value\": \"How I Became The Adorable Savage\"}, {\"name\": \"origin_body\", \"value\": \"<p><strong>Adorable</strong> has always been a word I\'ve used for myself.</p>\\n<p><strong>Savage</strong> came later, during a self-awareness program. In the middle of one exercise, I realized I wasn\'t only adorable. I was also facing the version of myself that had been holding me back from becoming the woman I wanted to be.</p>\\n<p>I said the word \\\"Adorable\\\" out loud. And from the back of the room, my friend Mike yelled:</p>\\n<p><strong>\\\"SAVAGE!\\\"</strong></p>\\n<p>And it hit. 🔥</p>\\n<p>It went right past my surface and deeper, like it went into my cells. I yelled back, <strong>\\\"YEAH! YEAH! I am The Adorable Savage!\\\"</strong></p>\\n<p><strong>In that moment, The Adorable Savage was born.</strong></p>\\n<p>Since then, some of my friends call me The Adorable Savage, and some have no idea. Now you know.</p>\\n<p>When I look back at the trials and tribulations I\'ve been through, I see that <strong>the savage part of me is the fighter.</strong> She\'s the one who refused to give up, kept getting back up, and did the hard thing anyway, even when I didn\'t know she was there.</p>\\n<p>Adorable is the soft part of me. She feels everything, cries, cares, and stays open when it would be easier to shut down.</p>\\n<p>I used to think I had to choose. Now I carry both, and that\'s who I am. My life is proof of what can happen when you believe in yourself, love yourself, and keep showing up, all at the same time.</p>\\n<p><strong>What could you do if you truly believed in yourself?</strong></p>\"}, {\"name\": \"today_heading\", \"value\": \"Who I Am Today\"}, {\"name\": \"today_body\", \"value\": \"<p>Today I live in Florida, the place I came back home to.</p>\\n<p>My faith is my foundation. My strength is rooted in truth. And I live by the same words I\'ve always lived by: <strong>do the next right thing and trust the process.</strong></p>\\n<p>Music has always been where I go to be lifted, or to calm down when I need it most. Sometimes I hear a song and it\'s saying the exact words I\'ve been wanting to say. That feeling is where <strong>Verses and Vibes with The Adorable Savage</strong> came from. 🎶</p>\\n<p>Essential oils and recovery are part of my everyday life. They\'re not things I do once in a while. They\'re how I take care of myself, one day at a time. 🌿</p>\\n<p>And what I\'m most proud of? <strong>Twenty-five years of continued sobriety.</strong> 💪 Every one of those days counts, and I\'m grateful for every single one.</p>\\n<p><strong>I am.</strong></p>\\n<p><strong>I am The Adorable Savage.</strong></p>\\n<p><strong>And I\'m just getting started.</strong> 🔥</p>\"}]','2026-11-10 23:38:54','2026-11-11 16:58:15',NULL),(9,'Community','community','community',NULL,NULL,NULL,'published',NULL,NULL,'[]','2026-11-11 23:14:57','2026-11-11 23:30:38',NULL),(10,'Merch','merch','merch',NULL,NULL,NULL,'published',NULL,NULL,'[]','2026-11-11 23:15:17','2026-11-11 23:30:25',NULL);
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `program_category`
--

DROP TABLE IF EXISTS `program_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `program_category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `program_category_slug_unique` (`slug`),
  KEY `program_category_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `program_category`
--

LOCK TABLES `program_category` WRITE;
/*!40000 ALTER TABLE `program_category` DISABLE KEYS */;
INSERT INTO `program_category` VALUES (1,'MUSIC & CULTURE','music-culture','/images/36092411-pexels-photo-36092411.jpeg','<p>Open mics, artist spotlights, and soulful gatherings where every voice matters.</p>','draft','MUSIC & CULTURE','Music and culture programs from The Adorable Savage.','2026-11-10 23:38:54','2026-11-23 17:08:48',NULL),(2,'WELLNESS LAB','wellness-lab','/images/5046356-pexels-photo-5046356.jpeg','<p>Workshops that reclaim wellness as joyful, accessible, and radically inclusive.</p>','draft','WELLNESS LAB','Wellness lab programs from The Adorable Savage.','2026-11-10 23:38:54','2026-11-23 17:08:56',NULL),(3,'EDUCATION','education','/images/11435367-pexels-photo-11435367.jpeg','<p>Learn the stories, science, and sensory ritual of plants and minerals.</p>','draft','EDUCATION','Education programs from The Adorable Savage.','2026-11-10 23:38:54','2026-11-23 17:09:03',NULL),(4,'COMMUNITY','community','/images/4880405-pexels-photo-4880405.jpeg','<p>Support circles, sober socials, and creative outlets for clear living.</p>','draft','COMMUNITY','Community programs from The Adorable Savage.','2026-11-10 23:38:54','2026-11-23 17:09:10',NULL),(5,'MAGIC','irl-magic','/images/16934835-pexels-photo-16934835.jpeg','<p>Pop-ups, markets, retreats — real-life moments of weird, wonderful connection.</p>','draft','IRL MAGIC','IRL magic experiences from The Adorable Savage.','2026-11-10 23:38:54','2026-11-23 17:09:17',NULL);
/*!40000 ALTER TABLE `program_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `program_posts`
--

DROP TABLE IF EXISTS `program_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `program_posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `program_category_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `program_posts_slug_unique` (`slug`),
  KEY `program_posts_program_category_id_foreign` (`program_category_id`),
  KEY `program_posts_status_index` (`status`),
  CONSTRAINT `program_posts_program_category_id_foreign` FOREIGN KEY (`program_category_id`) REFERENCES `program_category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `program_posts`
--

LOCK TABLES `program_posts` WRITE;
/*!40000 ALTER TABLE `program_posts` DISABLE KEYS */;
INSERT INTO `program_posts` VALUES (1,1,'Verses & Vibes','verses-vibes','/storage/program-posts/Dy7I0qE0JNOAmUCM0M6DcAvPl7ZQunHew6ivzB3L.png','<p>Open mics, artist spotlights, and soulful gatherings where every voice matters.</p>','published','Verses & Vibes','Open mics, artist spotlights, and soulful gatherings.','2026-11-10 23:38:54','2026-11-14 22:13:29',NULL),(2,2,'Unapologetic Wellness','unapologetic-wellness','/images/5046356-pexels-photo-5046356.jpeg','Workshops that reclaim wellness as joyful, accessible, and radically inclusive.','published','Unapologetic Wellness','Workshops that reclaim wellness as joyful and inclusive.','2026-11-10 23:38:54','2026-11-10 23:38:54',NULL),(3,3,'Oils & Crystals','oils-crystals','/images/11435367-pexels-photo-11435367.jpeg','Learn the stories, science, and sensory ritual of plants and minerals.','published','Oils & Crystals','Learn the stories, science, and sensory ritual of plants and minerals.','2026-11-10 23:38:54','2026-11-13 13:47:11','2026-11-13 13:47:11'),(4,4,'Sobriety Interconnect','sobriety-interconnect','/images/4880405-pexels-photo-4880405.jpeg','Support circles, sober socials, and creative outlets for clear living.','published','Sobriety Interconnect','Support circles, sober socials, and creative outlets.','2026-11-10 23:38:54','2026-11-13 13:46:45','2026-11-13 13:46:45'),(5,5,'Community Experiences','community-experiences','/images/16934835-pexels-photo-16934835.jpeg','Pop-ups, markets, retreats — real-life moments of weird, wonderful connection.','published','Community Experiences','Pop-ups, markets, retreats and real-life connection.','2026-11-10 23:38:54','2026-11-10 23:38:54',NULL);
/*!40000 ALTER TABLE `program_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`),
  KEY `settings_group_index` (`group`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'branding','site_title','The Adorable Savage','2026-11-10 23:38:53','2026-11-10 23:38:53'),(2,'branding','site_logo','/storage/branding/5nmbT1zL22oXw5UQcUsAEHqzjeWEUzz4vidtHa50.png','2026-11-10 23:38:53','2026-11-12 14:43:18'),(3,'branding','footer_logo',NULL,'2026-11-10 23:38:53','2026-11-10 23:38:53'),(4,'branding','site_favicon',NULL,'2026-11-10 23:38:53','2026-11-10 23:38:53'),(5,'branding','copyright','© 2026 The Adorable Savage • Made with Love and Joy!','2026-11-10 23:38:53','2026-11-24 00:01:26'),(6,'mail','mail_mailer','smtp','2026-11-10 23:38:53','2026-11-10 23:38:53'),(7,'mail','mail_host','','2026-11-10 23:38:53','2026-11-10 23:38:53'),(8,'mail','mail_port','587','2026-11-10 23:38:53','2026-11-10 23:38:53'),(9,'mail','mail_username','','2026-11-10 23:38:53','2026-11-10 23:38:53'),(10,'mail','mail_password','','2026-11-10 23:38:53','2026-11-10 23:38:53'),(11,'mail','mail_encryption','tls','2026-11-10 23:38:53','2026-11-10 23:38:53'),(12,'mail','mail_from_address','','2026-11-10 23:38:53','2026-11-10 23:38:53'),(13,'mail','mail_from_name','The Adorable Savage','2026-11-10 23:38:53','2026-11-10 23:38:53');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `profile_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_role_index` (`role`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin','admin@admin.com','2026-11-10 23:38:53','$2y$12$FxH2zOlIgWaD.eck.coI9uVlU95jfmvcGlYJr7nzlm1dr5sDEcwH2','admin','/storage/profiles/U2zDCk3hyHxjua2SC7aJ7dgcisB4T5ZSKR63SDOB.png','EDyxHvqzsKfjvG2V4IkWCAfOutRmrmyMJ6msBdW1UXsM1b5ig7kHGQZ4KdZX','2026-11-10 23:38:53','2026-12-01 21:40:25');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 18:01:04
