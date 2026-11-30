Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694AD606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YPsvTPMp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4150760697;
	Mon, 30 Nov 2026 09:18:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Byyp52EvBeYL; Mon, 30 Nov 2026 09:18:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 59D2E6068B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796030329;
	b=Syplp4/PvwVeqKoLHlj4tLjVy/Wmth/aIGBCuMfXW5U/bZWvGM0+fOYGaZHq/NVrX690
	 4XD11rq94ohXQ+0XwpzpYgb5QgMljB8vLF3X3+YPAS/1vG4cksemlYSiWUn23z4n6CpJk
	 Z58dnYJKSr7dgefVrEqmuu8vLNNWdb2uZDsw9IiGp6ji5iZdv1UXEb5orK9g2IWbI/Nwc
	 vPqhYpTDDw7bWndDUWWqcqTzD+uRjIXa+jYVYqDafEy1DXVPVeJCi0VPu84K+DZ4Z0DUe
	 1wM3msrmCXstDNSJcxjGdwu/QJ8jABcIacETTJOupRVHdVhJf0JwTAVqOqiRgx5xj0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796030329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OZq0G4XP+9aCvnXWpmHjF+TpOE+hdXeruORlWNheCBU=;
	b=L/pPl9Q4+71dW38DS4kKU+QqYlFoTodKhD9MBOA33vr9JJK5ElhOnOnCktvj3yyUs2Ow
	 /yypi5C42ZKZJrSEE7UObpCp6O928kGsPzBv4Z3X+zOuSkUDkBZnd6vksPUn51vJXyl3r
	 /ltGqKgd/+xV/r/IeTc3FxSVW/dbQVKos3KmFTMxIY3vBxuLBANpL+btVNrwX/waFFTvy
	 7+ax0Ip0hbWiqZpPW6mcS+n+Rrwry//1HKMYpGrhW7pzdL8lcx/xit5z7gBwTGg7VcqUh
	 4AayqXy1dQSvHUOAj6nDQ1eOeEwJt/Uq1BMyD/a6Q/fqkrSwach5cGC5RlR2SEeSfMA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796030329;
	bh=OZq0G4XP+9aCvnXWpmHjF+TpOE+hdXeruORlWNheCBU=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=YPsvTPMpNnwon+8YT7YPaYkqTH2Ab9+n9UZV2KiRKZKoF+C5twErKren4/mIA45KH
	 52rDloiHBsSkYKo0rd7dK+eYeBysH45nf+Umw0QV1pYLuXGt3/7TJtDnteMwqxbOZG
	 EKQl9bS039YSYue6/2fiaZZBTivWImFAAiycXPySk4L7NHMcDUYDXEZKAf4Y4q6Oho
	 4w/XwsuyUQhzL4nRa3o7Z2JH3403BBiei3MR8dTwNdHEKibXUEZchCDShBaVcKixuT
	 zzSz5YnQwA9oA7AxuY1OVt/O1A+TDqTrJa+HEMZBJuzvd1aVF9Rve7cCU4Ziw4tqby
	 GzTLVmKWTT/jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 59D2E6068B;
	Mon, 30 Nov 2026 09:18:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 78A3926D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:18:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6A1856068B
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:18:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TTFrOaiDwT77 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:18:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5CE546067E
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=thomas.perale@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5CE546067E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:18:44 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso656922f8f.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 01:18:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796030322; x=1796635122;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tf+lWt25hzj08l5FkN4svFlM+7qARWRxAhaaSKLcM7M=;
 b=sjQl/yQOHiKrqcTylyt/n+YFoGHk8kRfEMIiIU/draiPB6zpBSrdWbaHSxQnWCaKyE
 TaaHX/0TrVzklbk09IB9vcmwGuiHzriUfojOBTIZOpypk20mscsSiq9LVo3FK9H5CUMl
 6mf/+6oANJdZhxbc/kpLZk3Vhch3zd4vGQ1mtn9q9mJhXCeDklPc8NXgqDPaTpUp3rMS
 ar38vYyFLK5CTYjXAF9pazHcE3s7aEteIRusd2OxZf78HdFeCN6S5wSZDulvl2HRfTbv
 F4aEGWsEj+yaxjRqEiRt5lnT6Uq1ynaQcHbAEiiJfTtJHlUKgSf6OadPsxFua+ZDCNJ5
 gbJQ==
X-Gm-Message-State: APuU4Z+fWIgubb6ik9WBxSkUq45x82sBWxKp6Ku99227igXIursz4fmR
 EHwlar1OtfQdo/1lQWfM+l0kOAGYwTY6SCVTZl9lp9FtB+/V3ACqSuIXUqdHUslGObLU9Qc+6J+
 MJAc7
X-Gm-Gg: AZFdTZeiALIqBY+dTdtUwKn09a8PSUvRI/TP6yFvY2FDDchUICV46OAjBiXP9rTBakT
 Q3/497iLx7zIjALj4EtmKOQAlVbgZ8ArReOKolX29W5lUJ50+SL7GUTcE+q0QFR6WGf64z7BffN
 XfRezr6OdoUYrggWEeZkM9u8ByxItRcZWZLYJlrn96TTq2qKOHc4nEYAeBXdRcpChHRPNy4wiZm
 sIM+0hfFf0aMDQL4pyFpRzJ7PZZkn7cuOeie3GsDswdXniNy9lYoJcuRHybvu4TG3ldYAh2jzJU
 vwyzwOf4DBYXdiKYxUeKXJbUt/i9ZSJgEN31Z1Wfe4lrlddFgYcfOLbgpc0IiifvnNZymTAHayG
 ev6CC4+F/nLEyYqjH3EXKEB9t4+yDW2fCLQgudhczLrjUjxBDW9c0FP0K+Casytdm90aplziDbk
 95ewB527Uens98okcFAvkpTPOeSrHAMBKzmx26BfVstjPazQXpbk3fiM2Kp1JpPh049vcJs501j
 wDvAVwslgC1SdjuOfQMwpWoGsgcv4Om6B46fOdezdF9IY6Ul/og6XG50gBRLc25QLKagZ2PwwRI
 ZPRyNRhbWkD4/rG/+2A6Pg==
X-Received: by 2002:adf:ee47:0:b0:4aa:5396:a792 with SMTP id
 ffacd0b85a97d-4abb514608bmr49496138f8f.23.1796030322506; 
 Mon, 30 Nov 2026 01:18:42 -0800 (PST)
Received: from arch ([79.132.229.115]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ad644140b5sm60195517f8f.17.2026.11.30.01.18.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:18:42 -0800 (PST)
To: buildroot@buildroot.org
Cc: Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Mon, 30 Nov 2026 10:18:41 +0100
Message-ID: <20261130091841.320135-1-thomas.perale@mind.be>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x] package/{glibc,
 localedef}: security bump to version 2.41-182-g43be9fab8
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Perale via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Perale <thomas.perale@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following security vulnerabilities:

CVE-2026-115819: scanf %s and %[ one-byte buffer overflow in wide character
conversion
https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0027

CVE-2026-121758: ISO-2022-CN-EXT decoder may read past input
https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0030

CVE-2026-126765: Double free after allocation failure in glob
https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=advisories/GLIBC-SA-2026-0032

Commit 2.41-165-g629565b0c91dc326ac622b05982f21a374cd03c4 fixes
CVE-2026-86805 and commit
2.41-166-gfa3ea0362354af7370abb5fe8c6f31a32a73af8e fixes CVE-2026-89092
so add an _IGNORE_CVES entry for it.

(alternative to commit 617d752736368050b9a2d9e5dd4e098961a7580e)
Signed-off-by: Thomas Perale <thomas.perale@mind.be>
---
 package/glibc/glibc.hash       |  2 +-
 package/glibc/glibc.mk         | 17 ++++++++++++++++-
 package/localedef/localedef.mk |  2 +-
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/package/glibc/glibc.hash b/package/glibc/glibc.hash
index ef88727f24..3ec8fd7d7b 100644
--- a/package/glibc/glibc.hash
+++ b/package/glibc/glibc.hash
@@ -1,5 +1,5 @@
 # Locally calculated (fetched from git)
-sha256  3b461d3756c69afc8391fcfa34d303631eb64f7ede2d2a04ce37ebd008aff895  glibc-2.41-174-g92b93a3bc26c9f56e8347bc47ec047f9639fc6da-git4.tar.gz
+sha256  42e6c6bb1bc92c39c97dca4679924a59deedc6e8525ab4a2c6f5445cd26dbbc6  glibc-2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582-git4.tar.gz
 
 # Hashes for license files
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
diff --git a/package/glibc/glibc.mk b/package/glibc/glibc.mk
index 3ed1fc1e46..15d3100aea 100644
--- a/package/glibc/glibc.mk
+++ b/package/glibc/glibc.mk
@@ -7,7 +7,7 @@
 # Generate version string using:
 #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
 # When updating the version, please also update localedef
-GLIBC_VERSION = 2.41-174-g92b93a3bc26c9f56e8347bc47ec047f9639fc6da
+GLIBC_VERSION = 2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582
 GLIBC_SITE = https://gitlab.com/gnutools/glibc.git
 GLIBC_SITE_METHOD = git
 
@@ -90,9 +90,24 @@ GLIBC_IGNORE_CVES += CVE-2026-80489
 # Fixed by 2.41-173-gbbdd55995f66a155ac043a49a8084e2414f96cde
 GLIBC_IGNORE_CVES += CVE-2026-84243
 
+# Fixed by 2.41-165-g629565b0c91dc326ac622b05982f21a374cd03c4
+GLIBC_IGNORE_CVES += CVE-2026-86805
+
+# Fixed by 2.41-166-gfa3ea0362354af7370abb5fe8c6f31a32a73af8e
+GLIBC_IGNORE_CVES += CVE-2026-89092
+
 # Fixed by 2.41-174-g92b93a3bc26c9f56e8347bc47ec047f9639fc6da
 GLIBC_IGNORE_CVES += CVE-2026-100290
 
+# Fixed by 2.41-175-g759bf2d1d3d2c3826f315dd88ee4a595d2aa9d88
+GLIBC_IGNORE_CVES += CVE-2026-115819
+
+# Fixed by 2.41-177-ge9a244233876ecaa18f6f7a63400965cad1123e8
+GLIBC_IGNORE_CVES += CVE-2026-121758
+
+# Fixed by glibc-2.41-180-g8ce0d03441c00092fb8388be62a9f0138d7ec86a
+GLIBC_IGNORE_CVES += CVE-2026-126765
+
 # glibc is part of the toolchain so disable the toolchain dependency
 GLIBC_ADD_TOOLCHAIN_DEPENDENCY = NO
 
diff --git a/package/localedef/localedef.mk b/package/localedef/localedef.mk
index 9467ae1b85..d58658a78a 100644
--- a/package/localedef/localedef.mk
+++ b/package/localedef/localedef.mk
@@ -7,7 +7,7 @@
 # Use the same VERSION, SITE and LICENSE as target glibc
 # As in glibc.mk, generate version string using:
 #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
-LOCALEDEF_VERSION = 2.41-174-g92b93a3bc26c9f56e8347bc47ec047f9639fc6da
+LOCALEDEF_VERSION = 2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582
 LOCALEDEF_SOURCE = glibc-$(LOCALEDEF_VERSION)$(BR_FMT_VERSION_git).tar.gz
 LOCALEDEF_SITE = https://gitlab.com/gnutools/glibc.git
 LOCALEDEF_SITE_METHOD = git
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
