Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A791606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 19:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=scU54C+w;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=IbWUPpDs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 498E6607F2;
	Fri,  4 Dec 2026 19:13:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rYVweioEaeTl; Fri,  4 Dec 2026 19:13:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 46D13607FE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796411607;
	b=hfwwfgBsF1shxuxSBaynwBOCrwl+09+g3bp5+DR+nA61rL6fb9z44xInv3otQdxmGoS4
	 hfIhb96wLXpGZYv5/dWCoPuti4KHYQrGxFR6JzvkHY2llOjPxjQYIghlbiyd5yN2mo65q
	 vslTqe2jXQ+hwYgM8wJKcaCbj6A5KDyHqRHIlCpjwlG3WtSfsNtP1D4WMfjUwLAl5MTh4
	 oMLOTbxPXdyzQNpSRJthKTZvLOAQWaXOpuNWuJLKi4PRJ58/PSOehVPYR45H0RSY+QWjH
	 LqsZ2VtJgp6KCiMm44OOCa5f9hg8dvVrWvzX8bDg0qNU/J4iDz3exVjqT62FXNyuE+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796411607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-MIME-Autoconverted:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=6AIycpx703EHY7ILqv+25VMihYwK/LCEwz+insZsclY=;
	b=dZzvlbGtnQpP0B5XFTYf1CrkkpwlPPhd+NOWZo/tjNtG9ErPPElm5C+xg1oAVspPUJeq
	 8NXqpH3kGUj6sr+3X6UjFNtSjsnSwrRLLrb976wF8ptl7dzuWtGcZgmiAw8MR+aE8HNqS
	 i4hAJdSwPxL9QdXrZOdtAD9XQ7PREaTlUNboFSKDvYmt8z3OFRqLWMmQzk1YPghew9nbz
	 hAVb1nh8pKBflb4kedRI5WHzyXsA6cxKfl8ecKEpgO3DoW7lOcs7f0TONK3VKiKVBtBD/
	 1Py+kYHzJ3Vx80p1UAGZJvUthu/K66XCzZY89VsdLXqOTVF+X9eVaznXQs20HIcJaQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=IbWUPpDs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796411607;
	bh=6AIycpx703EHY7ILqv+25VMihYwK/LCEwz+insZsclY=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=scU54C+w/OecVOtDMHOrH0Rhecx3kLjmKfzB3BQSztGl1OgrRHLsNnr+4E59dlZ+0
	 svGsa3VZRuhZVV7NeE7SFx00Hbg+bofc6kmNsz/Tn5Qdou5iag2j+YLy2DKbX6PaLw
	 on+n4Q5o8Kwl/K17Yt7Mik/LmBk8HKGJ35bAglAvmlv6zoag9RBFqQHJ0et8KmAxJW
	 KEua0pUGHQHL358nRsB936qF5TL0z/5tGnNDieUz7V+H73og4WKgB37mwc3aQZRl1B
	 BcJaGXu2YIM7PQaGfdr6qFaEQ2j18RV6I2pJq70SO22mllczTZJyg0NZP6dTU/kh7Q
	 /n1DlglhfkVYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 46D13607FE;
	Fri,  4 Dec 2026 19:13:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 33367E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 19:13:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2E88F607FE
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 19:13:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z3ChlZysMjNX for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 19:13:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB79B607F2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peko@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=IbWUPpDs
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EB79B607F2
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 19:13:22 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=IbWUPpDs+IizcKB4swR6Lpokmaxe76/avKP8j/fS7RVYcY+7V5t71kBRwamcx5ftgbwhzrXPw6qReBTFfLJyqAalOWi4Di+ctyVrQdiLqKFTie443n4oE6WvhLHjO4pwBVIZZxBmqWIBr2WyBWj++XaRPbwJvsGpXQREYZNb59taK7RjOk3C66ZmeOkBvgbe44wwfVuYcIYCIC+Z2Op+f03zTrQYJKLc3dgzrijT9SWhfcz2lyYxzu8ysIx7jwXJxFDHD3kaxZ8FQ1fiSSS5XGOsu0TVX+QymKKx+KkvnihcdNTf4ZPhlOvBY+lt8U3tXNncRYtW+lyggyE1hud9PA==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=iZznhQ23WPiQ2rbnS+7SCPrRPnsCe1ktnVOc9ZK5xwU=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1866008339; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 19:13:16 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peko@dell.be.48ers.dk>) id 1xZYiP-0000000A4yu-1dif;
 Fri, 04 Dec 2026 20:13:05 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: buildroot@buildroot.org
Date: Fri,  4 Dec 2026 20:13:03 +0100
Message-ID: <20261204191304.2402413-1-peter@korsgaard.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Subject: [Buildroot] [PATCH] package/nginx: security bump to version 1.30.8
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following vulnerability:

CVE-2026-132779: Excessive CPU usage in TLS 1.3 with ssl_early_data
https://my.f5.com/manage/s/article/K000163947

Changelog: https://nginx.org/en/CHANGES-1.30

Signed-off-by: Peter Korsgaard <peter@korsgaard.com>
---
 package/nginx/nginx.hash | 2 +-
 package/nginx/nginx.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/nginx/nginx.hash b/package/nginx/nginx.hash
index 63aeb66766..37ecd2e4eb 100644
--- a/package/nginx/nginx.hash
+++ b/package/nginx/nginx.hash
@@ -1,4 +1,4 @@
 # Locally calculated after checking pgp signature
-sha256  2565b5c837050e958f70fb0f73c48e2bca4542ad349fd356f46fb0c72610bc6e  nginx-1.30.7.tar.gz
+sha256  f867314ada32e717b949930859656c48a72dc6657aec598db58af2f98a40e1c1  nginx-1.30.8.tar.gz
 # License files, locally calculated
 sha256  08845fe39e06b51dad7685c28140ab49577a86e947523e16b536a46caf89ad5c  LICENSE
diff --git a/package/nginx/nginx.mk b/package/nginx/nginx.mk
index 187fb17eb5..e851bc48f6 100644
--- a/package/nginx/nginx.mk
+++ b/package/nginx/nginx.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-NGINX_VERSION = 1.30.7
+NGINX_VERSION = 1.30.8
 NGINX_SITE = https://nginx.org/download
 NGINX_LICENSE = BSD-2-Clause
 NGINX_LICENSE_FILES = LICENSE
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
