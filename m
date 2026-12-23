Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C926A606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I8oS2Jqu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mffIywp5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A814E40A7A;
	Wed, 23 Dec 2026 11:18:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IrtcMwspZKkS; Wed, 23 Dec 2026 11:18:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A6B7A40AA9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024683;
	b=TGhaN1gtyG9FLQYRGO98/5UuspNyLbqlLLjaLtUPAeTz20xWEgU51isWSH2LgpHu4sJd
	 eNP1yoSztBXL3t4nRrQ412Cw5qg5KtymOBLj2RvQDVLpHMnyb0V6RACyBjMsaC2b8CyVP
	 2himrbplKoMiefnXO3rgcO3B3MCSO5AvUvAcrjb6QJQ5OKx63DsoU0H5izC1T7c0btNZ4
	 mtnv0EVD5eZ8TenvGj8DCoYPEpy/Tga3rTmnTMBEk7j0DXzO5vUBJimzsA7wnbnXT9OBl
	 WEBMI8vAIWfWdR17PiQ/byWN1fHrSP5YiQW4W2MiiMbcBvlefls7yUrQchz9zhD4WRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024683;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=WV2d3CZb3Q053ntwtlBL3JrqIkQV7FQT2KzX3ryV93w=;
	b=LqexGaZk7wG9RhHhxONU+q2SqgYj5wB8mnalbo/xOsdAt1O74CdLrSg2RBPYE9hUfmy4
	 epQgHMoOwufymUg26TBIZ0pYKQu8Sz5q7LJRdL2C3vYDF9LFdaoduwCibWw5RnrElQvE/
	 a1E6ih46BoGul0yYvaN3OPVJflnCx1L0KQLtfmaB+8aQjEgw2muK0xmKpsHVh+IuT3j50
	 HB1KkJ/D1nD/m6bz7vF45ipCuPjkHopZ3s7iBnITPuejgG161/wRt72JRUpnJfIfzWz/C
	 M9gziHePgxzgTX+u7Q7ujvUNRUoX8fiV3N8BvQQbQxaB/UGyvy1CzfLhHUj/GyMUvJw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024683;
	bh=WV2d3CZb3Q053ntwtlBL3JrqIkQV7FQT2KzX3ryV93w=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I8oS2Jqur+R/s22Ah7q8gIrXwfljCZsCnkB5ofnNxVBJfsHfO88PHy0QQAOrOl2V+
	 LwdoMZXDbDvkaHyQ4nAHphTGx+4CfUvS7Qt3IOIj8kAVfAbyaWIh0icxFAvEkOZRYm
	 E1+ua70Jyycb941A+odT4eE0pDuwfeGkSwVoC56aEV5k+cOPQYy1all+m1FWKv5Lz3
	 feBnE9Eoh6o8PGEY8LHi59J+PgFApmUKYDqxziZ4u53GD09gcmTh9vDf2793hSjF2l
	 5tM4dN3TT2mf3Er5GsqCLa6i+LiyFe4owPtavak1GGL+5YJBMfYxgxolCMco/Mrg3g
	 J0V8rGhJZyl7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A6B7A40AA9;
	Wed, 23 Dec 2026 11:18:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7404D75
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 70F886063E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9UrMqFbLiKKh for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:18:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3E38E605D3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mffIywp5
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3E38E605D3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKM1xTesiV5J9gKM3xEglO; Wed, 23 Dec 2026 12:17:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024679; bh=rDUtozuGN6yA4rWwqEMoK/2kcF+XLPdBZNFNn1MlvqA=;
 h=From:To:Subject:Date:MIME-Version;
 b=mffIywp5GmW+jJzo7rXhfv8nIpKtbEZjX7TML5NaVPJkEzJqF+jH8Yp9urIR1AE0u
 5zg8XIkxpPlRACtst2esm3BM/6m3hn7HHkroGaORorvREm/993osPZPV2JhCRbl9SK
 lffh1MjNnVKL2tik4/OJ2NBdn7irTvE8eOXZWi6Ov+5VfV9wjOC4HvR8Tz6iIl0yLp
 EQhRHeJQHNbDbO9T3iC4ZP3RUH+Ey4ZEVnength4eObhecIeikaZ5PP4/8XnsI685l
 5YB+xLMgNTe9pZR4MMiBqlGyjERfAdXL+U8DrzX2r4McmbsQ/gfaIjiw3STh+z3x/o
 Xha3e4N6SR8lg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:17:48 +0100
Message-ID: <5028ff9d5f2de16c1c8e8fa2f94e8ec876b501b7.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLkQWUOK1GQalk1bR7j9HKCYqhcK8vRtUMObv5Zr0+MidEurm5W3l60Exy+laXtzrFBJe6kz9TqJU3pkB6RgOuQ4hRrmNL2SBrAWWuUGUeHuueBvKGQA
 qffNGzYJBCXDzfakA+lxjyjlfrl81XlkUL0CD4mG7FusRBmh5DdKRQbHLwKy4Lrg1tWTZbP/MSGie/SIYAuYP9ElXmj7PKc5PcOyk8Xr8u+9qN5fXDVUFrJ5
 Ey7PrEB5o4yrrtiZIBmL7Gm8tWwcIcxzDPpSFJZ0iuw=
Subject: [Buildroot] [PATCH v2 3/9] package/sane-backends: fix gphoto2 build
 with C23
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

If libgphoto2 has been built before sane-backends, its backend is built
too and fails with a C library that provides the const-preserving
strchr() of C23:

gphoto2.c:589:60: error: assignment of read-only location '*(const char *)strchr((const char *)*(folder_list + (sizetype)((long unsigned int)n * 8)), 32)'

Backport upstream patch to fix this.

Fixes:
https://autobuild.buildroot.org/results/448/448abaa1c12a6d68f3fe190ea87128ab64945b70/

Fixes: 227378b5930b ("package/{glibc, localedef}: bump version to 2.43-10-gc3ceb93dc4")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---

Changes in v2 of this subset of series 2682 (originally v3)
- Identify the introducing commit as requested by Thomas Petazzoni.

https://patchwork.buildroot.org/project/buildroot/list/?series=2682&state=*

 ...ix-build-failure-with-GCC-16-and-C23.patch | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch

diff --git a/package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch b/package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch
new file mode 100644
index 0000000000..ea5bb42971
--- /dev/null
+++ b/package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch
@@ -0,0 +1,34 @@
+From d04d17b456d9847021b6df6eb08a3419a75172cf Mon Sep 17 00:00:00 2001
+From: Zdenek Dohnal <zdohnal@redhat.com>
+Date: Wed, 7 Jan 2026 17:11:27 +0100
+Subject: [PATCH] gphoto2.c: Fix build failure with GCC 16 and C23
+
+The function `strchr()` in the standard C23 now returns const pointer if
+const pointer is present as parameter and vice-versa, so if the returned
+string is about to be modified, non-const parameter has to be used.
+
+GCC 16 started to enforce this rule, which made sane-backends to fail
+during build when GCC 16 + C23 standard are used.
+
+Upstream: https://gitlab.com/sane-project/backends/-/commit/d04d17b456d9847021b6df6eb08a3419a75172cf
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ backend/gphoto2.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/backend/gphoto2.c b/backend/gphoto2.c
+index 758829aee..386cecb20 100644
+--- a/backend/gphoto2.c
++++ b/backend/gphoto2.c
+@@ -586,7 +586,7 @@ get_info (void)
+ 	  folder_list[n] = strdup (val);
+ 	  if (strchr ((const char *) folder_list[n], ' '))
+ 	    {
+-	      *strchr ((const char *) folder_list[n], ' ') = '\0';
++	      *strchr (folder_list[n], ' ') = '\0';
+ 	    }
+ 	}
+       if (n == 0)
+-- 
+GitLab
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
