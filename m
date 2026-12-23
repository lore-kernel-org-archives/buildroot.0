Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882CC606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Wh2vgWop;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSpsSvyk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 66E4F40B08;
	Wed, 23 Dec 2026 10:26:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J5kc6oHuBBco; Wed, 23 Dec 2026 10:26:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B8B440B1E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798021601;
	b=hBuNqyYBbw5wVZXZS+r1Dh5redEW94GP1G1pAICYChgkkY8hM5G8ykXu8r7xpNgCmcDT
	 dLxGEY1Vhfwmz9/ZzjPxmnDG13Y7hEO8WGmjARjx983nDciMRud7Ieorv94TjnoW6+Zzt
	 GKEEXWD+pOGEM2rHaobK/R+hUq202MBIx68iY5/mdz+RIcTCUukxh4HF5/0cvvjesC6Up
	 MVO6YDIZ0joVlMXA+ySkZ2UtgpWGuQpklOJgq/Af/EXAtrfciZDfAhG52rQbD+HDNbHOR
	 ooz9FzojX40u7e+CbvmP21dyFOvI6+nKBHIL+6Y6JQ3kIrefaXBU3tqYZV2BOWbpYKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798021601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Y7zs5sNgxeKQNqRHHFCFXYA7Zc9FCKOUuzI8d8+NjH0=;
	b=LHGaozNwmWc8g7KetfqBEo0rKBqM+i1EGxixxsl2D6Vm5RM/h0mjohHXSZE4ra1ynAfJ
	 vqykHdYas2FFiSGT7sX8QhWH/zh9he7PqaWoWxSTOJkHusIZLwMz2c2+0dVSpNjpBY0iN
	 lhKsd+OGUybbSv+ZnV44Kb3DRwCKaq1ePHODW+KLu90ee+PRUUqzqNp0+Oma/KsGOOfya
	 rO7BmVPt+dcWo0f+ASZixXEApBHmd6C+J8NQmSkKyMozBHotzawsFkOiwP0PiPDiwiN2T
	 6AyWc0ypmr6OEERSmO2qx0jxVtIe/E/FuE574IQnlxacilXro7Y8JmciEF9vUlSIwMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798021601;
	bh=Y7zs5sNgxeKQNqRHHFCFXYA7Zc9FCKOUuzI8d8+NjH0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wh2vgWopqbt6v6MYww+iZL+eICXkij+B0vqCH/hbNNlGbr+vCpHtFQq/gmO+htoZs
	 02+vab6otIdN6jOgjft66od2kW7f3N08AMxSRDx8Py5JB7p4MTzyTJo7R1J+etY7KF
	 gW3M1ewcO9PunZ3T1KOvxHmdZAya88fr+4M+eqYAT+ZDes9KfBeYJfGrSNR614inQQ
	 5xdGMWZQwweHlYpxiTgyOAXyfFbs0x4+H5XdcwXB6t91tAyoheQpE+7skBw8lEyf9o
	 ySD2oQkHHXX5xFHsCcacgNBOc343fezEUQdf6Bc6uaXyPzbGHwj3Kugx/HDUcKH0Wg
	 aWemBEe0/DZGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B8B440B1E;
	Wed, 23 Dec 2026 10:26:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0202422D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:26:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E774360AC3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:26:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mh9t5HIdRUfQ for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:26:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DE0136063E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kSpsSvyk
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com
 [IPv6:2607:f8b0:4864:20::1336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DE0136063E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:26:38 +0000 (UTC)
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38acbc73b74so1933488eec.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798021597; x=1798626397; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OlSyD2fSDPUzjwTEaeVslpHYhOIAC/cVsdT7q6uJH0I=;
 b=kSpsSvykXVYyKVwh7hXMAjZF0YvgL2RZTMKkKHXiorHO7ksrUJtJWRSh9tYpBZa2Nu
 SuhaYk44DAp5tHIf4FoSWy54GLmaWyuAiTjJoEfgk5DQIihPOnJdv7ijMx1DrKxbjSLv
 KuHnkhqaGRqsJa6iI2yx4ejkL3zuIiFuOZU8nnQ5zWeH5FoRfHDvWcGtwKPXKgBC9xrV
 cdrYJ9cq80Dbc8+8KV7Us7uKhhFjcQ31ty7htFZpbpFh0oLXzkCsV5YWDKhdW5mdS5pb
 cFk1nwGiqqN5lnt85542XJiIQYXOgbzR3N33ODevz1dCT6qvVd1hu/3SHQfJ8mQ9DV9M
 wWpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798021597; x=1798626397;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OlSyD2fSDPUzjwTEaeVslpHYhOIAC/cVsdT7q6uJH0I=;
 b=uX6UFwUNAktp9gir/DJ+mSFD4wzRXtuzs2BFxdreOVCCx5g02TRPIKkZAtXDMFLtUe
 ZGguPIPyc/eI17lRNziH60cTtF7T3K3XY7doPz6JwiQnmBZycwxUZWv4OQhf5dpSEF9K
 Kxh/TT38lPYXPCVJS/ctPg14M3ErFILo+trhpbYWvTZPHWUoyYhs6qfwgP9T0EbHEqek
 A8NXs8za2TlWxuKnwQJyptVE0nPzz9VdJiIYMsAHUvUpGwDE/R+jWNlJjy+3C+1Na3LK
 zhGcvaWa4q+8ij9KbvANxSogD2i1tySQnLIMJDqbbK0MeUuiCNkQW8stgUQuTp6O/P2n
 5UWg==
X-Gm-Message-State: AB4q+uEKZCtgix1MYNqr40ZsIlDgKJQ+tPbyerg9Blw8dSGjIx/jGoYr
 LUPcvbwTh5cLkQ2yuwmnc57K3jq/t7aFz+FmTVXt4F/Kuxg9lYRM/rMUK0mA7A==
X-Gm-Gg: AZFdTZeswYV+cDJ9fsuPuRLU+tqP05v2Tw8vH7CQAV8IFehxlHI2HdKhzGgVJHsOzyv
 6ZorXTlg7Vgc02+vw/VGkAKGyAqALI5Ds5zgCuQ+ezN+idOWiWeE2/X8mohk2FD7njISvlj9E7x
 Nw2lFb3lK4uRD5tqSOJKEfbTrfFvspI+wPcMmEhszctPw5uvzYNoaKThSROCNXqCfpxD66BOeOC
 7iIRkkhNfdO1tWqqTuqACmjn8AR3bOFoTdxILPj7ivtavRBgZfEBOh/96kCnM6Ya111bqsZ1FLO
 Ncwxvb9QiMwPJncdV4xUCJKgi+2GORbbGfDf7A+AQkdkHo7PPt4DSrwu0gEyaDUcobzBRVRdnHN
 pReGZR+ehjwiWWLcJiaY8Revtw+bi7mhQGborD/B8AtGOPiPKc71RdQz/owD+ykFIzCEgRWzPsf
 sCpKvdV5b3ilLAAP4O5dYItgRE7rqpHOKVAxTYCHi3bhqpj7WNFbDUkl9MqRyKLC6pqynZw/lUx
 W94ms33nuNjoqtLDEg1kgD+iKsj0rvhEgK6cfRpY82xFmtdP0A6Y2jJSgmCTmu9q92I61KwBKVI
 YVhKManfRoMdfTn/5KyeYfskb5EfWaeYiLwaoV4VGx27bIdteUOlZSC5yadPJEZr+U3+2LPkJGT
 JLXU0jW3l
X-Received: by 2002:a05:7301:1484:b0:38a:4653:4fd5 with SMTP id
 5a478bee46e88-38b27ad3efamr7964914eec.14.1798021597366; 
 Wed, 23 Dec 2026 02:26:37 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:1a:75ce:6823:84c8:16d0:5938])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d153e04ddsm1155293eec.1.2026.12.23.02.26.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:26:36 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Wed, 23 Dec 2026 15:56:31 +0530
Message-ID: <20261223102632.2511391-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260508075302.159793-1-chakrabortyshubham66@gmail.com>
References: <20260508075302.159793-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/ace: bump to version 8.0.5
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For change log, see:
https://github.com/DOCGroup/ACE_TAO/blob/ACE%2BTAO-8_0_5/ACE/NEWS

Switched ACE_SITE to the upstream GitHub release URL derived from
ACE_VERSION because the Vanderbilt URL redirects to HTTPS with an
expired certificate and Buildroot mirrors returned 404 for 8.0.5.

Switched ACE_CPPFLAGS from -std=c++14 to -std=c++17 and raised
BR2_TOOLCHAIN_GCC_AT_LEAST_4_9 to BR2_TOOLCHAIN_GCC_AT_LEAST_7:
ACE 8.0.5 requires C++17 or newer (NEWS and
include/makeinclude/platform_g++_common.GNU lines 75-87 list
GCC 7 as the minimum version with c++17). Removed the old
Vanderbilt md5 hash line from ace.hash; COPYING hash is unchanged.

Tested using:
 utils/test-pkg -p ace
 (Result: 6 builds, 5 skipped, 0 build failed)

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v1 -> v2:
  - Switched ACE_SITE to
    https://github.com/DOCGroup/ACE_TAO/releases/download/ACE%2BTAO-$(subst .,_,$(ACE_VERSION))
    derived from ACE_VERSION.
  - Documented the upstream C++17 / GCC >= 7 requirement from NEWS
    and include/makeinclude/platform_g++_common.GNU.
  - Changed "# Locally Computed:" to "# Locally calculated" in
    ace.hash, added the NEWS changelog URL, and added utils/test-pkg
    results.
---
 package/ace/Config.in | 6 +++---
 package/ace/ace.hash  | 7 ++-----
 package/ace/ace.mk    | 6 +++---
 3 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/package/ace/Config.in b/package/ace/Config.in
index cf3819284b..5475577d49 100644
--- a/package/ace/Config.in
+++ b/package/ace/Config.in
@@ -3,14 +3,14 @@ config BR2_PACKAGE_ACE
 	depends on BR2_TOOLCHAIN_USES_GLIBC
 	depends on !BR2_STATIC_LIBS
 	depends on BR2_INSTALL_LIBSTDCPP
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_9 # C++14
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_7 # C++17
 	help
 	  The ADAPTIVE Communication Environment (ACE(TM))
 	  An OO Network Programming Toolkit in C++.
 
 	  http://www.dre.vanderbilt.edu/~schmidt/ACE.html
 
-comment "ACE needs a glibc toolchain, dynamic library, C++, gcc >= 4.9"
+comment "ACE needs a glibc toolchain, dynamic library, C++, gcc >= 7"
 	depends on !BR2_TOOLCHAIN_USES_GLIBC || BR2_STATIC_LIBS || \
 		!BR2_INSTALL_LIBSTDCPP || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_4_9
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_7
diff --git a/package/ace/ace.hash b/package/ace/ace.hash
index 0c5ed12c97..b2f073d76f 100644
--- a/package/ace/ace.hash
+++ b/package/ace/ace.hash
@@ -1,6 +1,3 @@
-# From https://download.dre.vanderbilt.edu/previous_versions/ACE-7.1.1.tar.bz2.md5:
-md5  6c86ec6c7879703783b9749d5409a67f  ACE-7.1.1.tar.bz2
-
-# Locally Computed:
-sha256  fe5fdeab1dddf4fdd99f73c59420886cf61ca2ce92adf2cc6b612b752986df62  ACE-7.1.1.tar.bz2
+# Locally calculated
+sha256  2c40ecdbbd04c79fd5a815666e14654e71ab82d4335cdb3aa8669def250c3444  ACE-8.0.5.tar.bz2
 sha256  687bf9d16119e0caf6fb5c18214928fd6ea0da10df91e906255b7613af8061d8  COPYING
diff --git a/package/ace/ace.mk b/package/ace/ace.mk
index 1f79508629..8d02132bc0 100644
--- a/package/ace/ace.mk
+++ b/package/ace/ace.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-ACE_VERSION = 7.1.1
+ACE_VERSION = 8.0.5
 ACE_SOURCE = ACE-$(ACE_VERSION).tar.bz2
-ACE_SITE = http://download.dre.vanderbilt.edu/previous_versions
+ACE_SITE = https://github.com/DOCGroup/ACE_TAO/releases/download/ACE%2BTAO-$(subst .,_,$(ACE_VERSION))
 ACE_LICENSE = DOC
 ACE_LICENSE_FILES = COPYING
 ACE_INSTALL_STAGING = YES
@@ -17,7 +17,7 @@ ACE_CPE_ID_PRODUCT = adaptive_communication_environment
 # Only compiling ACE libraries (no TAO)
 ACE_LIBRARIES = ace ACEXML Kokyu netsvcs protocols/ace
 
-ACE_CPPFLAGS = $(TARGET_CPPFLAGS) -std=c++14
+ACE_CPPFLAGS = $(TARGET_CPPFLAGS) -std=c++17
 
 ifeq ($(BR2_TOOLCHAIN_HAS_GCC_BUG_101915),y)
 ACE_CPPFLAGS += -O0
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
