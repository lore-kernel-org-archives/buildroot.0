Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B231606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RkXM4Om+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QWFQyEMl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D92060AAA;
	Wed, 23 Dec 2026 20:34:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OC3kV59aHik3; Wed, 23 Dec 2026 20:34:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 24C9F60884
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058091;
	b=ZHwShxvlDq0O4/euZSl6JTtpIs8JFqIb49tb5+5WvBDh3DFYZGpKfaRpoCDDDwht+MNR
	 XVMe4eVaZbeAGUefUgFn6k4YN5GqZIojCqbw9KLqr55lJeK+knK0ev54qi90jGcxZm1Lq
	 5jNXUgE/+m10kI2IP/gcA7EnkDRK/r9+ZkvST56VxeWEkTr8/n87W/yYX6AavbG2zYR7i
	 A5KhiJArAc6X1MbnDpFk0jDNreQQOguCTc50bCS+cG7qx6DvtqQpwyuJnNjgJEwqEd8xR
	 wFnIptEuRVcIsTk99OqvRCaiM49TNWn94uX8Riop8WzILP2uOHCJ3HmVckKyeoTNSjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=HvBcELWUUGR/e/v6ccGSCiF4GyE62kMG/sGMORIpvvQ=;
	b=jbKqKXtiBdbq85a7SZ8JUpemwO+UqgeZRsDNF1Rt4JGExV5jXN07FNDj9AN6n+C5u0X1
	 sgdccjJtEleL08eeO4Ol2gA8EfjOn/FzRYyiOb7Rd4DtyCzMHqKAgDMtKrwXN4cyHXSyy
	 u7Wwlsm0ClLSqsbO1Vhho3clCTA7hjTeiYZjAPWntBEt2WT4dd82CEqysWzBfqPDrLHkG
	 CEoo2tfTloKnTwefgNVj5E0eJ2cn8xUoLpVDoM5Ynkrh97x9WQ2BB6KkRS6/3snpkiMWa
	 EMt+ZSa71NDu7TS/C4Jp0u+31GEXm3IuQsItpqoPtKFN9eL3m2h8bRFRx67pL7Ekl8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058091;
	bh=HvBcELWUUGR/e/v6ccGSCiF4GyE62kMG/sGMORIpvvQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RkXM4Om+NN+GfBJV5Vv0HGG1seR8DeKZJ9Au/snmHyfScJhmRN+3GM+fnnuqjP84b
	 iSNRLn1upA39nv6MmYIjEqWNMHGK4cCB5Hxd4Fwzx0FfRkd5ldT82UEkd2DZ+zJXOl
	 luqFixswTl8kT362bQ2RBSEjwsTEOrpjvWePcZ7D4sKHRTBpfypLYe7k0cO5+2fmzc
	 851xJvj5PiJewkZyp/IMEDtBnFRGrZ6mq6lX7jFfIuFL8vp8TCyUbVm4EbBlQI/RTg
	 Lz/FekfaJROjizY2kHYleCBd+HMwAPpT5xEfYrA4ehFGOpQ9ngrrps6AyqZXw0wiml
	 7sLviHoM6+hoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 24C9F60884;
	Wed, 23 Dec 2026 20:34:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2301A3F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 124C5403D9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jKEZbMbmwOND for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:34:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C57B540149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=QWFQyEMl
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C57B540149
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:44 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gT2oxpLaGkTaPgT2oxQe3P; Wed, 23 Dec 2026 21:34:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798058083; bh=HYScmyztG8b+Zv7YLHmi9zcoj6uaJDixaQnJcZyeys4=;
 h=From:To:Subject:Date:MIME-Version;
 b=QWFQyEMlqn+qbCLA3s2RcdQ42okr//aFib3QUaHcF52DDSPpW+It0VCmgNBMU05EG
 Cy7i1/JrmsfMHe1bvFAyfP/sHp6St2FOT5rXPtyE+s5OjJmltqVV/makqNWgTwIE13
 DXW3LTm6eMyj4oZeEPB+z0lAjQIWjbLJJPqrnm3vVTT19nTclH835S70w6VbYJiMka
 6ZTT61db3FO93SGavbcHcJyuwNDUNYR5NNW0o2leQ2i4lr7OhxAwSPzo03Id79vrJE
 LV2Hjb/M1Ywo8XfYW5wE/fYXl+BxMuUZ5uOvMchK0OY6KEc3Zj4mJ9VTgvTfkpmynE
 h4z6Z7e8kKQUA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 21:34:37 +0100
Message-ID: <27b7562d0afde9ae37092f1c524f7c68df2c0f9e.1798058051.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHt2r9cDkvLaBu1yI6s5smIQeu8jXgbwRTTPXXLbvJ6ddaFq/X8XQl7oQolFmTuogp72NHJVHRGA5mp2mUUHIQj71N8OgrD27aJKQqe1dEjmM+oVl/Wa
 iQHztTQ/f7iNX8mZnvMa9K1cV/KbrM3uTZy2aEdhhK2YcSwRW747+ce88755xYtcjMwQTgIrdjPhej2WEqpO1UvOwIW3vDUmMvoZdoMQOAxLExPJy7U71Vus
Subject: [Buildroot] [PATCH 02/10] package/passt: fix build on 32-bit x86
 with AVX2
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AVX2 checksum implementation uses _mm_extract_epi64, which is
unavailable in 32-bit mode. Fall back to the generic implementation
on i386, including when targeting CPUs such as Cascade Lake.

Fixes:
https://autobuild.buildroot.org/results/627135c00d1ce984831868f22d3c52f9b5d99d84

Fixes: d038cc47cdf8 ("package/passt: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../0002-checksum-limit-AVX2-to-x86-64.patch  | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 package/passt/0002-checksum-limit-AVX2-to-x86-64.patch

diff --git a/package/passt/0002-checksum-limit-AVX2-to-x86-64.patch b/package/passt/0002-checksum-limit-AVX2-to-x86-64.patch
new file mode 100644
index 0000000000..2cf7599935
--- /dev/null
+++ b/package/passt/0002-checksum-limit-AVX2-to-x86-64.patch
@@ -0,0 +1,49 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 13:12:44 +0100
+Subject: [PATCH] checksum: limit the AVX2 implementation to x86-64
+
+The AVX2 implementation uses _mm_extract_epi64(), which is only
+available in 64-bit mode. Use the existing generic checksum code
+on 32-bit x86 even when the target supports AVX2.
+
+Upstream: Sent to passt-dev@passt.top on 2026-12-23, Message-ID <20261223203113.3771982-1-giulio.benetti@benettiengineering.com>
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ checksum.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/checksum.c b/checksum.c
+index 7c62e42..27b739d 100644
+--- a/checksum.c
++++ b/checksum.c
+@@ -282,7 +282,7 @@ void csum_icmp6(struct icmp6hdr *icmp6hr,
+ 	icmp6hr->icmp6_cksum = csum(payload, dlen, psum);
+ }
+ 
+-#if defined(__AVX2__)
++#if defined(__AVX2__) && defined(__x86_64__)
+ #include <immintrin.h>
+ 
+ /**
+@@ -584,7 +584,7 @@ uint32_t csum_unfolded(const void *buf, size_t len, uint32_t init)
+ {
+ 	return csum_vsx(buf, len, init);
+ }
+-#else /* !__AVX2__ && !__POWER9_VECTOR__ && !__POWER8_VECTOR__ */
++#else /* generic implementation */
+ /**
+  * csum_unfolded() - Calculate the unfolded checksum of a data buffer.
+  *
+@@ -600,7 +600,7 @@ uint32_t csum_unfolded(const void *buf, size_t len, uint32_t init)
+ {
+ 	return sum_16b(buf, len) + init;
+ }
+-#endif /* !__AVX2__ && !__POWER9_VECTOR__ && !__POWER8_VECTOR__ */
++#endif /* checksum implementation */
+ 
+ /**
+  * csum_iov_tail() - Calculate unfolded checksum for the tail of an IO vector
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
