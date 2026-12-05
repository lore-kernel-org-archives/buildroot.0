Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF07606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CcIz8BB5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 220A040AC2;
	Sat,  5 Dec 2026 14:03:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 30gu3sXzpeGK; Sat,  5 Dec 2026 14:03:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ACC85409BF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479414;
	b=cA5FFrutDKS3k+5gKeGgk//3ydRFg5KhO91UTRXuLMPre1SNbXFe+3UraOamgprF2LK6
	 cBwwbPGZ0tFA8pD/waQNvGn8BFGLeWGCZi/p1cXbfDGWiFol7vvGSmeYJkya9SooViQq3
	 Gw8PbtQeQ8yJs7WJ7k8k8BwKT69/bnYEcI8eC1Qhwc5QAK+pLWuC8p9HvkSWWEkqlBkEy
	 jnc3SeN8Q0nLdObGH9mBdAyU3giw4X9snwXDgAhVj8OQeLX5I+/ARX9umBaepxbRM6ORg
	 SE5WOXQrlGEG0kH7q65yD8EKb51f/6qLIzrMa3VusE99uU1+z+2K1WcNVuc7d4o4Lmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479414;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9OfbNDRJ3BBHf8g2ozIFwC+j+CMFJ7RzrtjkB+fkFW4=;
	b=F9602C75kWZr2S2BpXR99YR8ewIlnHdSybOnsyNo36UrQf2HPcCtHAlZ2iCpgTq9y+lx
	 6IPrqP4wQ83tMs3QgaoKmpO0GSWjt18CWV9OIqu6ZbEyHUA5JD2awaG5KdHLJFvBe1qFG
	 gmCPYLPh6dvzSO9WzIgKbJqb8RPIyaNIejnRTljJOsxP+BBhd/J9NmA9s1oqlFPCFGXWl
	 GmwxyZ3SJ2z+3opuFTMaNaY1yKcxFGro31aGr2jQ7U0bhGHdRfEDVD8WG4PvCPU0LFZkE
	 1L2r/GFKWymNzgIfQiRr18jo7CTlOWgQpsM/nN2jdC/DsXepokQg3UvyKO4a77xehOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=devoogdt.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479414;
	bh=9OfbNDRJ3BBHf8g2ozIFwC+j+CMFJ7RzrtjkB+fkFW4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CcIz8BB5vdPK+Hu5XE8Fj8kmcmz3A+TB/5KaXd+ZSWYbIu/K3sG2P9SBMfuyYZ6Wz
	 GxgNEC5R48MMpIYdhdUn8QC3+rKFisGUci7mLucopqKrgdPpONaxbocQgssV3leBQT
	 piA8Lg6Vo4+XxpC1gaLEMQmI++IaWjbrYC4cVZe6V8dXkhLdewDpion8ZZFqazc/hA
	 7f04DQhOpj8wUsAdAouqQcgZGfhsbugs7mH1zOLVUFlJV6CyY7uLW5J+CrKakoFgtT
	 O1N0AAwUKxVps2U85C4e8c++4j73aeWSyuOjOlkhvuhU3Ir4lqVz/jkfKINTduKDzs
	 kcTvLmFR6taFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACC85409BF;
	Sat,  5 Dec 2026 14:03:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 94C1836A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7B2B740A58
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nkMO8RApTlow for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0BE5040A60
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=209.85.221.49
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.221.49;
 helo=mail-wr1-f49.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0BE5040A60
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:28 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so1954992f8f.3
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479407; x=1797084207;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E0b7NHekR258qII5iuv8ZuoHOZhqnpuJ9juAYjwt3Xw=;
 b=SBm7BN1HV05m0HGtu14FYRyzH2bGzu7FNWxSxfCZoqlrlWumg7XSbNWyctVSJGPnJv
 NBuSPVDDCOpy7xOXtEZY7OwoUyPue/FaVwfO4bNvYWgm9991BvgwtvgT+6kETd5VUeJb
 TQ2U5SVL0VCjhncqO3v58P/4h8nV1oKTMoCb7sK+7qucbB8eNtxDYtzoHRzuPSHy/F3E
 uIjSkcVtX7wjGcrCv1iZqX/L7u2/AOiQUL5J/0owLhEnUcuBT+D7kYCSDciA21TKyNAr
 q4Np7Gg6w+XxX8AovJ4yPNMMqQqwlDzKWArXe+cLjukcySNHaGygSW5WjIntM5Rl0zCF
 rjCA==
X-Gm-Message-State: AB4q+uHSfFIKJ9ScYyJ4s6lJxQiYzFyE0wLTy0fF+lR0GxlxBifELHXJ
 3rFAK8ce0c13hHUWHFMPARPbFZSH9yLwroHps7ZEmKxSC1yGvfc8y5hXryKfHv8rthbMNw==
X-Gm-Gg: AZFdTZe8Q/DZvkpeu1VLJa6L5WH7ZUVi0rfxZFIOpOhBbn6Tw0n9cMT91b2dGYCu2DU
 jVJafPWc6dKYmSC5SKS4gwLREnYUXhoGO2pGY+YJ7Weap92OgKJni7zvs9S+qXZOB6up7+KI+xY
 Za4veOvze/KRugW45OpNwfGxqGmVZ2R+mRkBt3RyFELtyHZJ1l0nf0snmOfQNfuI6FQ/V1Tsr6q
 CH32CXd+h5jaA/uczjJx3lbuEd/fD3AyLJOQOkCylZgPSAJFYgRVA+sGED9LfVv6c15AY1CyscO
 EiuNZPgICnMQojqHE6AECXR3BKi+oAZC/jqEChU3/QGFoHncqNaUkUtIuhJcKfuS+KVbSdiGixd
 S4tg/RhuofGfuczd4VNzyk4dybHJsP5vQpALwwwj39YOXWniEaufvm+WiLsv7cACMWU0k+YRJwh
 B1KSaefkzDai40pY10tO4vmNewZ0ETsV1FgJEv6gZD9i0eiGmT35UbvtV4QLbhzc7ELWnzOb9FF
 i5i507/tRFKN5er/B69I7IbsCUF1k4MCBX8qV9I1cdQz5eQnHANQCEhRUFOBnMT1IbCFc57CLFk
 nOxib9sphDQI+x9xWzCM36OdPYZfVcgSbaGIP4hrSjkqQbQtfN1ZaS4Nd+SJ06GATWbZYj3bATo
 cHUeNP6RyzfV5MuqhfmUQ0BP4ua4xvHfiHOkuLz43ClUN/DDRAvFOAtMfFZ6StKs8
X-Received: by 2002:a05:6000:619:b0:4a7:1fca:e52e with SMTP id
 ffacd0b85a97d-4d1ec91ba67mr10797477f8f.50.1796479406968; 
 Sat, 05 Dec 2026 06:03:26 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:26 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:03:06 +0100
Message-ID: <20261205140310.2400263-8-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 08/11] package/syslog-ng: bump to version
 4.13.0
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release:
https://github.com/syslog-ng/syslog-ng/releases/tag/syslog-ng-4.13.0

Update the installed configuration header to match the new version.

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 package/syslog-ng/syslog-ng.conf | 2 +-
 package/syslog-ng/syslog-ng.hash | 4 ++--
 package/syslog-ng/syslog-ng.mk   | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/syslog-ng/syslog-ng.conf b/package/syslog-ng/syslog-ng.conf
index ae6f190c922..4dc4baffd47 100644
--- a/package/syslog-ng/syslog-ng.conf
+++ b/package/syslog-ng/syslog-ng.conf
@@ -1,4 +1,4 @@
-@version: 4.12
+@version: 4.13
 
 source s_sys {
 	file("/proc/kmsg" program_override("kernel"));
diff --git a/package/syslog-ng/syslog-ng.hash b/package/syslog-ng/syslog-ng.hash
index 95621bde262..050d20bc167 100644
--- a/package/syslog-ng/syslog-ng.hash
+++ b/package/syslog-ng/syslog-ng.hash
@@ -1,5 +1,5 @@
-# From https://github.com/syslog-ng/syslog-ng/releases/tag/syslog-ng-4.12.0
-sha256  03a03d19ac203dca53c7ec79a7005c8a850665a95ff4cd0f1e7bb4c497c64d46  syslog-ng-4.12.0.tar.gz
+# From https://github.com/syslog-ng/syslog-ng/releases/tag/syslog-ng-4.13.0
+sha256  e82daa3139d1cd790f2d8f2699c70b56a521d8e5218f7e52633dfad1b1f63297  syslog-ng-4.13.0.tar.gz
 # Locally computed
 sha256  d7d51f8d0f6ee9757a371080e7f5fa19ac73afbef14db6e981705cf1ec813d6b  COPYING
 sha256  ce3324c9f22299cfc7c281e5a6ab40fbe9c2ea1a67cee87226cb8cd39db1e1d2  GPL.txt
diff --git a/package/syslog-ng/syslog-ng.mk b/package/syslog-ng/syslog-ng.mk
index 12c305b9cdb..6a790705e41 100644
--- a/package/syslog-ng/syslog-ng.mk
+++ b/package/syslog-ng/syslog-ng.mk
@@ -6,7 +6,7 @@
 
 # When updating the version, please check at runtime if the version in
 # syslog-ng.conf header needs to be updated
-SYSLOG_NG_VERSION = 4.12.0
+SYSLOG_NG_VERSION = 4.13.0
 SYSLOG_NG_SITE = https://github.com/balabit/syslog-ng/releases/download/syslog-ng-$(SYSLOG_NG_VERSION)
 SYSLOG_NG_LICENSE = LGPL-2.1+ (syslog-ng core), GPL-2.0+ (modules)
 SYSLOG_NG_LICENSE_FILES = COPYING GPL.txt LGPL.txt
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
