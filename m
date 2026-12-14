Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DDD606A327
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 13:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rEky/r7E
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C2A260743;
	Mon, 14 Dec 2026 13:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GRyw7LdIBiJp; Mon, 14 Dec 2026 13:10:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AE31F605F5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797253851;
	b=cYBRDmkuThJfh8mOwbYm4138xK6pqnDA66+GjZ3mchQuaxM7vgoeAw6ZTrlKiTWxByIh
	 SbHAtHw8HJzRKc9c0hdSD6XLRcFa0CwI0utMYsQf1K72hKUzRCdhzHPtkTi2pbWbc41ir
	 LDhAZ0Z2Dq+RIOCnNF0zUwcFtqtZyX++xOotmMkjBjHzDSGwGeqht0rze9KXuDagsaceT
	 EODxEOv+MWA2E4/w4Bc8QkiqQpeXSJDpHbu8d97gVJLb/ZBWYiafos1Xkv89g8cBGO651
	 N9rcqeYonZJeQZ1AVSsZvRS/4DCMcb9kd/H8rhCr41/JrHWz97oONU3hSWPsC04CvUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253851;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+hcAK9dmZFPoPAeCTVRoWYP46Kw+ZnMUmId/AgAcRjM=;
	b=ETaPcr/KthqzKM752ovlAOPORFbF6OQr2754bR6vhijZ4ozOfbMJE/4CmW9rSjy6Ndvj
	 hDYYo3dG167otinMMYAz7wh/yccMpup2kTk85AquaYLw1EuK9OgR0ARHbnBa6UOCIzT91
	 QgJWdOarWTWfQEIexY6chGXRsJ4s6cGO7k1EzK/i3MujVtJCUIb/s6Jj9sEXxN232drKG
	 XDIhZ87/TTcXQ3n52B3wemwotLM0i3VAz+BIgf3irqih4PNjw62BReIdJNvoRSWK6Y+2m
	 oBzra9uGvTKIArd8zkHgreEYg7TESPM3ElMhgT9jqMqbsmw7KMft8RF4glIUSu+Q9lg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797253851;
	bh=+hcAK9dmZFPoPAeCTVRoWYP46Kw+ZnMUmId/AgAcRjM=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=rEky/r7E119CbRoNUVV3EPKtXCRFrwGAEFSPWq7qSpvxaEJIz2LHW2dDnWBNY5w1c
	 N+vdrcbV9wPgxbDB8I3f9rncjUVQd88T+RjhMxiiShvJsoBNHS8jKs+2KBSkWUZl/b
	 G1BQcEJABz8gi3spFLOrq/yy7VKG//U5msdE6ucQf5Aj7Kk7JmdZh+5UdQWgvWOL5k
	 wTpfkdPsXhXgXx+tbS0HemmyCtolylTCXLFxdi9BtAhH22GuxO/E6sFimueTEjHX9G
	 7IJ1Qk30SJ2qgpsFxWbzn3ke8EXVIx16EymTVN6mfjYmmWqeBCBVPgqeSAq+jC6OGz
	 TtvoBflGAMZfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE31F605F5;
	Mon, 14 Dec 2026 13:10:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C7D741BF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:10:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AD528400E2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:10:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eVKGOzBwae_K for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 13:10:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9DE0340130
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9DE0340130
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:10:47 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c559e9bf774so490971266b.2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 05:10:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797253845; x=1797858645;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T18mmqZBPnUfZPbtiyx7r3yDnsacp/RRNWuhnpzH3pQ=;
 b=2U/973paYetxDvuy44EPnJ7yeIYV+HG+Df6g4+TuBM9XvZEWAHXqW3S2cDYO9n23Bb
 f/eIoJNZlXYHHa9iWiHk/B343VB+KQafRfEPe8ShF9xWQNsPrhrVWFgcs14zU8l3Y7kZ
 510W7u5P4O0092mzfWrMb2XXojDJO71OnzxtZwFMsXqVFi5MJdgleyxB7TD83hSBCw7G
 o4/CPsRKkhEmM9JvVkhWw6Kuy+s/MasOEWVqb5jeoaK5gxguiRGDzUC4WH6f0k/48W+Q
 iE5JFbiT2rroojoympThv+SVe9O2vsjaB3H8u0YOViT0vxClWanuLS6KUJN24KDat20q
 TS8g==
X-Gm-Message-State: AB4q+uHmpEPW91hUlvPKkOY0oRnOdkN+ikXvG+TWEFIrfWpVXZfBmOiI
 6cdUgivRno0blSHN3KX/hmkPYQ/zXnOT69/fO3+RfW/F9CVtsqi9JKQLZYzHeg==
X-Gm-Gg: AZFdTZeQSJ1fbmjb6IVYJ6ALOW8y5hE+7v0kz5A3wYJAwpM2aU6Y3ra0jviAYT1fRMp
 YI4+59733v1kI7+rRpZK76cE98qM2q3FApOEI/po3IyXuaNEeMlIxwLW+Prpyzh5hHItT/qrNF1
 jqPx2ZJekA2+1wfFBMRHn2wJ1Vwx562Eikt+2B4ZbCJj/yCAaGiclaX/JKLR2K0xZkqvFfOWqjM
 N8sJf3i2qmLEzgwfck3jIrbEEaBdfeoPEoHZZQvjPYGuUMwF9nnLZCQnuUidLy9F++lpHqJaiws
 1CQemuamC/n6gqkh3PIPp073p+zRUJTJQzIQBcHozSFRvcKgjXUFzUG/cfy/5QEZXXM3wWulUyH
 54/C1TBIj4Qq9LuF8QlHd+GOsAzJvJbK214/Y8Xs1AUJEHhfyJd7UrALbbG/XQDkCokZ2aW2EjT
 i2FrOpaZcrbfgAhW1aDHm/Of/9/XB0QNexB+M2EbEhcl88wQPzWo7TIK4DTBxwfm1cx+fn7NJ4f
 UNvJhETXCagjeXz7pw+SQkNkcsWQnDrHhPzwcvGKldxV1VIe64FUcJCuFLcqb+b7QECKPrhOd6r
 rJiLf+Rs0hTM0oJ/m+dYoKkuQPl7knsbHzk5y1TmdPPV7Nv/xG5n9SPxAPn0jrdtXm1FWXmsyJx
 AE9x2cntG
X-Received: by 2002:a17:907:8511:b0:c50:8ff9:4f40 with SMTP id
 a640c23a62f3a-c55f386442emr393527566b.11.1797253845095; 
 Mon, 14 Dec 2026 05:10:45 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5601788edfsm179269366b.13.2026.12.14.05.10.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:10:44 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 14:10:44 +0100
Message-Id: <20261214131044.2930997-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/cannelloni: security bump to version
 2.1.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For change log, see:

https://github.com/mguentner/cannelloni/releases/tag/v2.1.3

2.1.2 fixed CVE-2026-37539 (an out-of-bounds write via a crafted CAN
frame length) in the UDP/SCTP parser only. The TCP decoder still took
the length byte from the peer without a bound, so a TCP peer could send
a length up to 127 and make decodeFrame() write past the 64 bytes of
canfd_frame.data. 2.1.3 adds the same CANFD_MAX_DLEN check there.

There are no other code changes in 2.1.2..2.1.3.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/cannelloni/cannelloni.hash | 2 +-
 package/cannelloni/cannelloni.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/cannelloni/cannelloni.hash b/package/cannelloni/cannelloni.hash
index 6b45d497e4..6d430aef26 100644
--- a/package/cannelloni/cannelloni.hash
+++ b/package/cannelloni/cannelloni.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  c704707f7dd9f1ed64e9195097809f8882c03b1fa0a79864b8e3bf286521e3d7  cannelloni-2.1.2.tar.gz
+sha256  26835c1ba7ff2f7267ade2652400ca49c1615fdd13e42b1f8c3ac4c33c4ac683  cannelloni-2.1.3.tar.gz
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  gpl-2.0.txt
diff --git a/package/cannelloni/cannelloni.mk b/package/cannelloni/cannelloni.mk
index 2e6a61545e..9f9d69f90a 100644
--- a/package/cannelloni/cannelloni.mk
+++ b/package/cannelloni/cannelloni.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-CANNELLONI_VERSION = 2.1.2
+CANNELLONI_VERSION = 2.1.3
 CANNELLONI_SITE = $(call github,mguentner,cannelloni,v$(CANNELLONI_VERSION))
 CANNELLONI_LICENSE = GPL-2.0
 CANNELLONI_LICENSE_FILES = gpl-2.0.txt
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
