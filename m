Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC46606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 10:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nenWqktA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D37480A92;
	Mon, 21 Dec 2026 10:45:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F5bPgv3c--SK; Mon, 21 Dec 2026 10:45:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 41BDE80A9A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797849913;
	b=aKmAulTnh1Xs9+FdbX3MXX5jectgbWRbZiHo7pmh3tgaoPraZjz75Id6ZAnl1smAJTZo
	 Q3/NXE4Zqjh6nyn75Gak6Q14aIZ1vjuoZ26rUVgzdJJoAPD+wkr0/S83CzNMxzcmAKrP+
	 HkwtCM9VWhpaxrNGDCfSXCykFYgIwZAKY+4K/oQtvderJTFwCpi7H6LCCjpcc5uFWInjE
	 lVTt0GkP54OJBWMpwWU5dnmkVs40bKnWrldQIhWDaGeRMR7TTwAYFYMzSxV3HvM6v5b0H
	 o4bALxhNxhMh15VmHeNtcPA3wUoHWFypla/mB0xf0Z3ufqXZRn36SpuR7TZdFil7NIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849913;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WxyxRp1C33nKxIOgHvfYUMGM7QTt+N8rzU2R95TyIIs=;
	b=l5AyFqLIxs52+iOR72zVIaK6T6OSWve7+uBOKLzsCDeClOTlEnkVllG4VnzGvGgMMkeD
	 mYhG/zmRk9pOlgzL5kELgtXnNDUyXq59FJ3+LdxoY1KElw9SmnhSqiFiTTHfck+yjYgwJ
	 0up8ixO83H9DhQqkocTH5oOvvIvIcuchZusjg3Zs3nx2e0NQp8ZVa1UBPw9ghU0C7p4qg
	 8YgzhYQxgzkdHk70p/+Fc3e2PH+xwJAqcXhVkA62+MVP4M1H0S+01XZsZq5Jf9pRa2XVN
	 SEnYQ+aQfWTJw8PPBem02BBJ0ACOAA7veJ1Af8rBY66q1c+xGMlgGkwOkYW46gP90UQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797849913;
	bh=WxyxRp1C33nKxIOgHvfYUMGM7QTt+N8rzU2R95TyIIs=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=nenWqktA1HT96HXhiTxSALVKEyhhsZO3WIHVG7KF6+23W+KKVq4RwzwsboNtnb2K3
	 ChFbX+vwzcevxyNLjk3W2EjAYkSQoUTz7NhKakGdGn6p0uwkniTgsZi7ciD7FTIti2
	 FRwbGlLTp7lh7Tg1qggcmKxt6H5aWL9FTZM5shOhdtJ1KDujAAScqSH0Q6GYCNte6+
	 zgdcK7J1iFFYQKEBgO6LisZZ2r478I8wKqO5U62SArDJDY6yV7epXx61+D6IFb+LTW
	 SVT7nHWS1YrnlviRrkMLeWPc13nXVzB3SoD86JiVrKzk2bxdiswNKcsTDPU2vcumJh
	 VyOzlRRbysO0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 41BDE80A9A;
	Mon, 21 Dec 2026 10:45:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CC9BCD3
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 10:45:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BD70A60609
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 10:45:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GAaeatrEgWG7 for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 10:45:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 714FB605EF
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=titouan.christophe@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 714FB605EF
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 10:45:08 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so75624f8f.0
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 02:45:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797849907; x=1798454707;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=I57RqFSTsOAIVOWH8zKoxr9A7cTy3pNHKGlhISewlOs=;
 b=uMwLbaTQTwt5cj2xzz/zL7ihe61x7naF0W6OOeq+DBfoLXJqD+MnBv4hKnde0NO1hQ
 ereKlHvch9Af/jfU2IuScR+7EY5OUYQ3Hu1ei8vfOLpZTxoM76XOre1F1VW5lf7nndW5
 oAGgoYn1JGLr4zce4looT0aOtf4P8wtnPYGpk1PkWoxAMad/rl7Trjy0gCzXwXWEOjm4
 NBuuxKuG54lE4NSR2aZvruuMqk32Z1rniI9+nRpmk35zbJiCdoUrNpkyKLaTlNHa8oze
 Ir3O0MHPzKs8SVOie1XkqfJKr7Cpm+jjdY6nmwFHBzXOhcABdyOuglcn0ht7phqi5INy
 3IXw==
X-Gm-Message-State: AB4q+uGAAb+ghelgZBj757vzrz3HapwPGor3afSsk9HYbTdgoKBrm2GT
 5DK1psY1/iuMOlE7MthV3S4/zGILXDJjYslun6IjfszURsmgJ/K9mKTK8RpawW0AjzVfZYUL1N8
 ed4XP
X-Gm-Gg: AZFdTZdqc+Sr44sZqGyGM8IdV6PA9JONxs3Hb+DI2mPOEh3/iJi8354GYuILPTgPteW
 9DxD2634/k86vDPTKvjhBTQTOvtDARDAkKqNWtmvjJWf3m3BuzMAyOokwO8tmOjlRbTn9X4lUcW
 Hx/olU1VSC9mHO+7hwG0eQaqYfxRAGOia4emUwbQciDSeX+50NFhawtIq/MR6CaNwRkmXbsQUXR
 GBoKr2BPPD+TbRgcIYJSFPLTZLBM36JgOltQva1RYcWGXhpI5wIwD357u4foYSHyIQ0YzoZrmtX
 M0fCWmjzZct/Bj4nlJYnmrRuQJkTMr6Pwdfy28kUqZbZkjafafcDAG7ajkq1sy265yYa/EDHxG/
 +iOfVo8/D4+6a0I11UFR8MYUNFsMHtflxUaIWmCCMZTFulaeBzUjzDael1KCrsh8EzlD7fDBVgy
 Af7kgBT+bFCf64gkUfMAQlPLE5ru3+RNv7aAMI/di9jAdcCTRBBaqKdtf5chdF98sK1XZJrRoke
 JYExJQH8NPkoX0GeYDAEEbWiydWFRyYTRCveGH8JyIFOrsI27evldAqCneIbyTVuziPuD9oK/vs
 K0SvzCxgp3lUK0g0Il+N28NoV6pKPQzXGajq+Nc28uuyi1XH0VJQ6FLltHQ0tSg=
X-Received: by 2002:a05:6000:2306:b0:4ef:a41f:c178 with SMTP id
 ffacd0b85a97d-4efa41fc217mr5727429f8f.50.1797849906803; 
 Mon, 21 Dec 2026 02:45:06 -0800 (PST)
Received: from dragon.home ([2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm10506582f8f.12.2026.12.21.02.45.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:45:06 -0800 (PST)
To: buildroot@buildroot.org
Cc: Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, thomas.perale@mind.be,
 raphael.melotte@mind.be, Titouan Christophe <titouan.christophe@mind.be>
Date: Mon, 21 Dec 2026 11:44:40 +0100
Message-ID: <20261221104440.179033-1-titouan.christophe@mind.be>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH for 2025.02.x] package/{glibc,
 localedef}: security bump to v2.41-194-ge9c59a2443
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Titouan Christophe via buildroot <buildroot@buildroot.org>
Reply-To: Titouan Christophe <titouan.christophe@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes the following vulnerabilities:

- CVE-2026-121757
- CVE-2026-136270
- CVE-2026-145112
- CVE-2026-146837
- CVE-2026-148716

As well as a few other bugfixes.

See https://gitlab.com/gnutools/glibc/-/compare/43be9fab8ec71b445bc4889a2a66d9c5509d8582...e9c59a2443274c9745ec8fee847601ceba682b8d

(alternative to commit 8932654382d98420c7f17bdaf5b7d3ca8693259a)
Signed-off-by: Titouan Christophe <titouan.christophe@mind.be>
---
 package/glibc/glibc.hash       |  2 +-
 package/glibc/glibc.mk         | 18 +++++++++++++++++-
 package/localedef/localedef.mk |  2 +-
 3 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/package/glibc/glibc.hash b/package/glibc/glibc.hash
index 3ec8fd7d7b..a82d65bdf6 100644
--- a/package/glibc/glibc.hash
+++ b/package/glibc/glibc.hash
@@ -1,5 +1,5 @@
 # Locally calculated (fetched from git)
-sha256  42e6c6bb1bc92c39c97dca4679924a59deedc6e8525ab4a2c6f5445cd26dbbc6  glibc-2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582-git4.tar.gz
+sha256  806075facd14404713f6caa6001a18819c2c12302b7b016dcee34b4b3c7db177  glibc-2.41-194-ge9c59a2443274c9745ec8fee847601ceba682b8d-git4.tar.gz
 
 # Hashes for license files
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
diff --git a/package/glibc/glibc.mk b/package/glibc/glibc.mk
index 15d3100aea..3f133d1ab4 100644
--- a/package/glibc/glibc.mk
+++ b/package/glibc/glibc.mk
@@ -7,7 +7,7 @@
 # Generate version string using:
 #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
 # When updating the version, please also update localedef
-GLIBC_VERSION = 2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582
+GLIBC_VERSION = 2.41-194-ge9c59a2443274c9745ec8fee847601ceba682b8d
 GLIBC_SITE = https://gitlab.com/gnutools/glibc.git
 GLIBC_SITE_METHOD = git
 
@@ -108,6 +108,22 @@ GLIBC_IGNORE_CVES += CVE-2026-121758
 # Fixed by glibc-2.41-180-g8ce0d03441c00092fb8388be62a9f0138d7ec86a
 GLIBC_IGNORE_CVES += CVE-2026-126765
 
+# Fixed by glibc-2.41-183-gcc68b2840b1db99ea520f8a59232d854eb4ba28e
+GLIBC_IGNORE_CVES += CVE-2026-121757
+
+# Fixed by glibc-2.41-186-gd9087f90b8422f76ce07aec025668fb15b3e519b
+# and glibc-2.41-187-ge54d25883d80ecd66515fbbaeb6d64cf215d08eb
+GLIBC_IGNORE_CVES += CVE-2026-136270
+
+# Fixed by glibc-2.41-188-ge54d25883d80ecd66515fbbaeb6d64cf215d08eb
+GLIBC_IGNORE_CVES += CVE-2026-145112
+
+# Fixed by glibc-2.41-193-gb79b2b10f115556533021a9aa31e8bf9752e0d30
+GLIBC_IGNORE_CVES += CVE-2026-148716
+
+# Fixed by glibc-2.41-194-ge9c59a2443274c9745ec8fee847601ceba682b8d
+GLIBC_IGNORE_CVES += CVE-2026-146837
+
 # glibc is part of the toolchain so disable the toolchain dependency
 GLIBC_ADD_TOOLCHAIN_DEPENDENCY = NO
 
diff --git a/package/localedef/localedef.mk b/package/localedef/localedef.mk
index d58658a78a..c0ee9b6556 100644
--- a/package/localedef/localedef.mk
+++ b/package/localedef/localedef.mk
@@ -7,7 +7,7 @@
 # Use the same VERSION, SITE and LICENSE as target glibc
 # As in glibc.mk, generate version string using:
 #   git describe --match 'glibc-*' --abbrev=40 origin/release/MAJOR.MINOR/master | cut -d '-' -f 2-
-LOCALEDEF_VERSION = 2.41-182-g43be9fab8ec71b445bc4889a2a66d9c5509d8582
+LOCALEDEF_VERSION = 2.41-194-ge9c59a2443274c9745ec8fee847601ceba682b8d
 LOCALEDEF_SOURCE = glibc-$(LOCALEDEF_VERSION)$(BR_FMT_VERSION_git).tar.gz
 LOCALEDEF_SITE = https://gitlab.com/gnutools/glibc.git
 LOCALEDEF_SITE_METHOD = git
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
