Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C51606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 12:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eMNt5zxT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=fc5HB8zB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB3D660741;
	Mon, 30 Nov 2026 12:04:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8gEFiTVxvQZ9; Mon, 30 Nov 2026 12:04:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B1C056071E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796040248;
	b=jmfzLN1fypR25rOkc/U1POXJhUSJZ9TCXbJDC/427BLvyjwty6wmNV/hOfhUP/5dY8ax
	 TulvNCtbX33e/8FEpIHPagh8vCTt5yJ9wYaNrGqIiz3CnfjhmN6H2FTibNbiX22fGW+8I
	 69QuuzdSBsfYAVGAdNbuahk62wgtlZGb2vSanumA/N7LMPL9If3FeUPdRqLEBmYKSPwL5
	 uVsJwl5SD0IUvHMh7BoB8ucNXmyfKzXkgYrFEudTxl8RGjV5cZF6EZdSAkd6HEkpC0cqp
	 VfdyQcb+pdWTGVglO7sN1NMudyM1CynS5NoKh82nniGHyH7Y8kOoSsv5HjDR37YlPsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796040248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5NGEATqD78xcq9yWmY12SBBdgKgnUbSpnH6EmQCZNjo=;
	b=XFcCLnqVM3J2w7aGBTsUrGVeHpWZS4RL9AFR7oct7CksqQVWTVKgU3Pq34/MaxYSy8lZ
	 Xt4H8cu4vcw5q4L1xrxtGLtsw+a+KsGvJVN952VkJ4G/AHR20sP/kUeTObxhF6+ozFunI
	 Vurwj/PK6JL7tI16xftiAPBLk7ig7o5GBBM1LFBllJOU/KOk5fwXMxOyIr1El/GZ/3tKw
	 RF0iCqrT6j5eVfs10wos7UKatGou3bbQDg5fyPEkh57XF4UvU6PeFom4ubEcgDvM94EZA
	 vh8nO3cOZ2VOlXlx6OEeExcRubP9GqbLkBcFk/sLf3gbNWptUCPgzA9iHCSNSxLEyoA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796040248;
	bh=5NGEATqD78xcq9yWmY12SBBdgKgnUbSpnH6EmQCZNjo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=eMNt5zxTpwqMQ8uvKTUy+4QVGiOc+7mpAmc0J6jyidjKc0SlVD+5SCLy3xUXv7tDR
	 ulnkjpmSlD8wer8jLeEwW4tt318UUh3gcGCp92JUEMPU9+kLfbK4WG5LpH+YrCY/Fi
	 xv0HDmnYvM2QcRp/RSghIpNr7v5dR2h0JFeWuJwRmlI9TFbcvXzuZfYu2qqxTgc32d
	 usR71/1xumrPRqZQVFkLIgmsnNgRoCB8Jo7ee/UV4G+elRSzRPavzOVQXCTwXjesNL
	 JU5QcF+3Kx7vN/GrQQvtfEqUw66sxXiU1b02XwAk0mygv4Qf95PdcDgdw8BOcq+d4S
	 0wiRYpNGZqDTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B1C056071E;
	Mon, 30 Nov 2026 12:04:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B4B0D1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8CC1780AA1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hs9dij7W-RNR for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 12:04:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B9E79809B0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fc5HB8zB
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B9E79809B0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:02 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c51373ae637so690244666b.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 04:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796040241; x=1796645041; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YwmCR5qGpd9eSc5oPytQ8GmAFJXtxRS3EOjjJx9sbmQ=;
 b=fc5HB8zB6la7BgFi4FU3z9WdYT9zLZsGkKvMNFdFRGzn49dFyH7qkknXv/Tfy19x8C
 q7sbHGdRUQXuTkkgCp+wF3FbXAY8NKirmW2O0m69k6JbOqZ/2w/C+6F3ztg81E8a2ywA
 +DAwjPpjyp1PzHL70GSvuQedBrRprf2G/nrDR4nIuZDLjDP7mPC5pmW+9uS/BSsIRWcO
 gB6lB9GN18JLfnab2aTI74Tl1amEuB7EsbVrW77fjTMTTXnJgbxHS3jER8jxSo7lxlBV
 pMaEpXD3iO3feU78OFsXmzLzxrAzryJbUHxcYKlQPWO9KDpAGMy705G0tYyNvaW8MDZM
 htmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796040241; x=1796645041;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YwmCR5qGpd9eSc5oPytQ8GmAFJXtxRS3EOjjJx9sbmQ=;
 b=PDVpYZpbrWlF709zHUr41ttPturigtcsf+TY/TvwqpqMB66CsZb2Hovq76UwX4Nd/u
 keIOdKxjY9StJR4TKr6uVSgJz+H7x3A25E5RKR8bH+O9cW6CAayj4rJLyilqKysB+tDX
 7KWlvFnRfbmRPudQ3hsfpG+V7bzOTzUk5BwnR8q7iffJWyJUx1JKrNBNhcam6I4ZkCdI
 8XMDk5C9Zzg1mw2zWwTyhOUuay5Dy9ttL8/YOg41NQ+LUkYMPeot32PPWrI/rjjNwFqs
 uSLnD6aWdUTCTQSxIFQDxDqXIl4Z+BW5VlXa2AbHhBpWkIhY3R+cJ+CbAUkgTa4WKODD
 dXLg==
X-Gm-Message-State: APuU4Z/X15yao/8lJv0JhZe4KymG6Ocf8ANlHP4mCD0tDF/hKYYqQpZH
 L8CCdsF6zOr0aYRKS/HsETrKPdiUVDe9xX1zgqeQHwnlIvqp5DNv8lqEj8Xpww==
X-Gm-Gg: AZFdTZcc/GhEdO2R1JNfRU4D3x9o/kxuB7OmUP9cJUVtgLoJtMo36eEnywjxofROzaM
 WJjm3XZ83bQDONSLNtzn7o1ZL1xH1u3y4WGJYsgqzMUyNHY160bpRWRsIBx2UO0gzbxyHw4sVG6
 e+i/l+U1Zu1U7XJP2IUS/xz2QbOHsCtLvvjRRZAoFU5U9Zszzuq8BPOTrw9dgbGStYYZGARnkeE
 rANpomdAYFnvLAP9mSeuQ6ca3lrmbV/t6rS7eRhcADB7RIrgmPpXrEXRvGQMX2rolMNMme1PKE3
 yqQUL2j4bapDjooW71QBfwnPaMNWfz2SgvoYYVFQioxEI7mdRoWE6cHNJhZ2x3mFpwU3Tt1Lj/k
 sNCcHwuKLv53UFrLDdG4weby00GwZ8+Ow5qpurRaqj51jkShO90y01j0u/4EOIOwh6yUOL/MflA
 J/f4bwFg5rZwH2jCnC03JiNU0+SFgnLCofQT4NZBSXHJ78/6z7IhOQtKpHUmRPA5iYmM4xyrejq
 zCgyIkaCUMBrDpJF15NeD9CiRjxRiGBeVOupbn8gmkCfdRWnoXutduLMYlCuRh1drgqjDlLNzhc
 Iqga9PjNPpF7MbOrW9bpCssfgOYynGVPNtTpEtmRM+QEv9ruYdJTxrsQs1qyD9oTpUeyvf+YVJS
 XMRkW4jHI
X-Received: by 2002:a17:906:1b15:b0:c40:6ed9:b962 with SMTP id
 a640c23a62f3a-c513a9ab46cmr2044508066b.26.1796040240410; 
 Mon, 30 Nov 2026 04:04:00 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513aea8063sm1140139566b.45.2026.11.30.04.03.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 04:03:59 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 13:03:55 +0100
Message-Id: <20261130120355.2640326-5-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130120355.2640326-1-yegorslists@googlemail.com>
References: <20261130120355.2640326-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 4/4] package/mtd: fix ubihealthd build with
 glibc < 2.25
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Brandon Maier <brandon.maier@collins.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ubihealthd uses getrandom() from <sys/random.h>, which glibc only has
since version 2.25, so the build fails with older toolchains:

  ubi-utils/ubihealthd.c:15:24: fatal error: sys/random.h: No such file or directory

Add a patch, sent upstream, that calls the getrandom syscall directly in
this case. The option already depends on kernel headers >= 3.17 for this
syscall.

This issue has been present since commit 77a0167155c3 ("package/mtd:
add BR2_PACKAGE_MTD_UBIHEALTHD option"), which only depends on the
kernel headers version. Until mtd-utils 2.1.x, configure skipped
ubihealthd without <sys/random.h>, so the target installation failed;
since the bump to 2.2.0 in commit 6c8a7a7bc92f ("package/mtd: bump to
version 2.2.0"), the build fails. It therefore affects 2021.08 and
later, and all maintained branches.

Fixes: 77a0167155c34379079662197874a5f38d49ade8 ("package/mtd: add BR2_PACKAGE_MTD_UBIHEALTHD option")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- New in this series.

 ...d-fall-back-to-the-getrandom-syscall.patch | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 package/mtd/0005-ubihealthd-fall-back-to-the-getrandom-syscall.patch

diff --git a/package/mtd/0005-ubihealthd-fall-back-to-the-getrandom-syscall.patch b/package/mtd/0005-ubihealthd-fall-back-to-the-getrandom-syscall.patch
new file mode 100644
index 0000000000..7e34f31574
--- /dev/null
+++ b/package/mtd/0005-ubihealthd-fall-back-to-the-getrandom-syscall.patch
@@ -0,0 +1,60 @@
+From 0aed19636e5924a8d4f15ab7e90fdf6e1c1cf608 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Mon, 30 Nov 2026 12:40:44 +0100
+Subject: [PATCH] ubihealthd: fall back to the getrandom syscall
+
+C libraries without a getrandom() wrapper, e.g. glibc < 2.25, don't
+have <sys/random.h>, so the build of ubihealthd fails:
+
+  ubi-utils/ubihealthd.c:15:24: fatal error: sys/random.h: No such file or directory
+
+Commit 1312aedbe0a3 ("ubihealthd: Build only if sys/random.h is
+present") made ubihealthd optional in that case, but since the
+rework of the configure switches, configure only warns about the
+missing header and builds ubihealthd anyway.
+
+As the kernel has provided the getrandom syscall since 3.17, call it
+directly if <sys/random.h> is missing, instead of dropping ubihealthd.
+
+Fixes: edc83b61745e ("Unify handling of configure switches")
+Upstream: https://lists.infradead.org/pipermail/linux-mtd/2026-November/117833.html
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ ubi-utils/ubihealthd.c | 12 ++++++++++++
+ 1 file changed, 12 insertions(+)
+
+diff --git a/ubi-utils/ubihealthd.c b/ubi-utils/ubihealthd.c
+index 27799f7..f8dd894 100644
+--- a/ubi-utils/ubihealthd.c
++++ b/ubi-utils/ubihealthd.c
+@@ -12,7 +12,11 @@
+ #include <string.h>
+ #include <sys/ioctl.h>
+ #include <syslog.h>
++#ifdef HAVE_SYS_RANDOM_H
+ #include <sys/random.h>
++#else
++#include <sys/syscall.h>
++#endif
+ #include <sys/signalfd.h>
+ #include <sys/stat.h>
+ #include <sys/timerfd.h>
+@@ -206,6 +210,14 @@ static int get_peb_count(void)
+ 	return dev_info.total_lebs;
+ }
+ 
++#ifndef HAVE_SYS_RANDOM_H
++/* C libraries without getrandom(), e.g. glibc < 2.25 */
++static ssize_t getrandom(void *buf, size_t buflen, unsigned int flags)
++{
++	return syscall(__NR_getrandom, buf, buflen, flags);
++}
++#endif
++
+ static void init_prng(void)
+ {
+ 	int ret, seed;
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
