Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457D4606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 12:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WrrThqOn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=pbbwc9J/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C8BE80C53;
	Mon, 30 Nov 2026 12:04:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i90wZlMGjPXR; Mon, 30 Nov 2026 12:04:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 29E5780A4C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796040247;
	b=aLljbfR0lnvG52iNlWd+4CqXIb/2oViOuTIynqxCFdSwOvqKm1bvV3aG2BvyiI5F+Krq
	 Jh0L/+cEIRvogmchoxBfPWWpVgg5+PLMav8gRu9NGL1IAsppQbtBBvuSNLo+5gOI3Y/Ob
	 PZQxhz9kugzMdmvH73o3UHmJO67kY2seT1pSY7PPnFao9tIZXTEnIIAmTuQfWoH1HnXuN
	 BqECcdv4QX7lQOsYhLLd8OeXniK5ZlQyD4f8O83QoljWYxlJxw2sO94KPwCEUtbNHER+n
	 /zdg6eMuoeXqNxFzSidTNplCLOSO30i1CI/WBeoiFa3VuIMfvMQEXuWbLYDScsLV9eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796040247;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=qCqHS8uAJDogToiXrkhXX1ESY8tGE62R6Tn2T8wJ8BI=;
	b=E1yVe6gbRptltjlXWc3/FpskhdqidanCJcbEeaEOr7SzmqrP+D/HQngKFuWOlGrOHwYR
	 v14MTtGH+ihmP1OE0+0WZnHTxNRWeb8mK4EwRmOMOoJ53eA013i+yZIBS+GrnNMm8eWWD
	 jw1PqHDawCUWR5CBtsVDKWjSSl/zzGUc0myBrGWSD5obJLo4cob9rN5lGgvXIiZGLa5NH
	 vwRmytjEx+wYl80rPRsfVZ1I57MIfyrZgG0gHWWhispXof62HFmMSvyo3EoZEd56o3ZbM
	 L2/OwoSRjrrAsrchtpGdGWs6Y75ZJTQSmpAygcVQEhCVcCnnMlkcLcwlAVcOwrZy/3A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="pbbwc9J/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796040247;
	bh=qCqHS8uAJDogToiXrkhXX1ESY8tGE62R6Tn2T8wJ8BI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=WrrThqOnWAC+THLeeu04CAVF49eS+u+oSY8VOYcorkDEQH/FXJbedr5rDPkkf2vxC
	 IJOPNgT0B2fwuVmmCzfF4eXMF/FsBvlGl5v8v5Ie1A/9Gq33UPSPkC4xuegDW/NJAY
	 GEQ/WVNirOpIaZFWbjsSZbsDUVZNmwagHWBgkArVlGoJXeHY93i+4g+qZrW7xJ3CPD
	 hJMYWSXTBz40eNVs2Ekj1YJDw1ZpfiE0BKY3oz6iMSc09JJ5IXTxfbji3n0QHu76pm
	 dWWtPsh8uXhcp+t7xIk1Z9knHCjrdJcYZ01H/g8pWvop03dxfLrVYnyfxAu2DwHBs0
	 N6b2tafYz9qBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29E5780A4C;
	Mon, 30 Nov 2026 12:04:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id ECE95B6A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB1B080AA1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zw2nKNgYC1u9 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 12:04:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 44C9E809B5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pbbwc9J/
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 44C9E809B5
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 12:04:01 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5127c7abd5so1580824966b.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 04:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796040240; x=1796645040; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VX8Fjtj0+7oNqPDVXJdBJ6bhoD1MTfgqIWp7q00SaYM=;
 b=pbbwc9J/fhYWcIaFEkREtPloPdAFfbAH0ZqdNkSIoAgnD7ex7cCmSx5BFUhR4qMJVH
 uIVKVZcuU54p+BBniGhCubZvPA8gFHG1Yp5ypq/MAJvhEpsPvqEXvKW7WJVJStD2V/nb
 BLzGlmx507m3I1Fa0xEy9LBFq2xmyTXqED9pkqSMv8CzkFrHtGq2yrCqjeSRIwxo3MwJ
 Hx1vGPO/qVXHLw6Vvbx6c7esvRK0A8cxWYkP3Q5C8tGb0czs7cCfudjuDnFbBDhHlp7a
 vWcZgdAVxe5pdDRyiDLUCe8Y0hvTKVOKQ9JaTCX3ZtZc5g8zb2SuckkV+JhOsKiENEMz
 90qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796040240; x=1796645040;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VX8Fjtj0+7oNqPDVXJdBJ6bhoD1MTfgqIWp7q00SaYM=;
 b=jbKo6wZ57gp/ge55w4eb9xMKd6NQZD2NR3C8Y1FllqBkRsuy91K7WpGHwJjeMmlGRJ
 9MR8+iFN44zDZVHca5a+ruOWm35aul0WIKUOTAL5cx14w8gDb65I8yW4XXogmFi9eqIp
 tqmJoHLYOMGqyRdIpaZ8ftzMUjZOhPTjYaueHnsqZzJTJuVOpunehfethgOeiUqNZEuH
 l1nHXGurABH4GxQxCUP4u2BU6dPQEQ59zd2oArs6QhcsxPa3jSpep810b1NhulvIpTrT
 rKMhhuvZd1GjmEBnP5cmVjk4QaiIoSTYdX7TFRBP1t7E2ZGAETnAGYyA6TJ9aacsybt/
 4jjA==
X-Gm-Message-State: APuU4Z8YzmAsrWWJi0bgNxRgmgUNRo9/8/A4xLUqSTqgu3O4NpbTPAY0
 iwIlIh3/WHpQ0JKVvcflChokYyIHQt7l7+rpQSB+lkMRf3NQxExqKWYKyYR+rQ==
X-Gm-Gg: AZFdTZf3xMm9yrpMWzClkjcbz5NybV96Gx2bhzT0MuvvVunElAu0zY9nO0JXKvvsqAn
 H+EaT01HFU58GRcBdWQrv/acLiGj+t2wT4s8Q6vjnU8DaYBGopTqXNdRK6xs7K2VfoCuIs4/uKK
 uvYu84uVcly2PnSEQRiQN9GbNCk1yCSK0EHXWRtneQJqFE7MG7Ifc3xKzB5QjhEJetchZQQXbbg
 GyzBnSaJcZ8uq8xlvqYfyn3G5zWB9zvSN9WlxVD1fflN1UJfcTDNncrO10JdL4OzZUwa193PJ/B
 2R7P16uC/YRnDq4WstaegnsIJcG/NOxwD/zwDImCnzU+9wN9d6idtUznlQvprdEziQQQaEzJKo7
 l0SD1SkUzSX8cxKopsZn6a5yW4pE1C40MYeqo6lJl8OFbq5Tr/9aTbeljcrLqSYlA3ck62I37YI
 ATy06f+9FH1YeO1MdFjqryFxoQCnkKnCzW5dIXH/RbMUQfJUtlC5oclZ7lfxvXlVtnVxfGrbT4W
 /g1OJlK2SpNTKwvX6DiD0uns4JoZD9dC35og7P6HOpiexVR/tpwtMzhhE065lUcgSC/UzfLVs/G
 R6tXlssTy7ROLyE4to5SZbfXe01puD8V6W2S5qED873WrcDKHdKltovC+bh8YXH8gItElXYulR8
 GlgO1HOoNJY2O2CKKCpdilZaDlR2ng00=
X-Received: by 2002:a17:906:15c6:b0:c40:231:6eab with SMTP id
 a640c23a62f3a-c513a5eaa3emr2118727866b.16.1796040239425; 
 Mon, 30 Nov 2026 04:03:59 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513aea8063sm1140139566b.45.2026.11.30.04.03.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 04:03:58 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 13:03:54 +0100
Message-Id: <20261130120355.2640326-4-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130120355.2640326-1-yegorslists@googlemail.com>
References: <20261130120355.2640326-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 3/4] package/mtd: fix mkfs.ubifs/fsck.ubifs
 build with gcc < 7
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtd-utils 2.3.x uses __LONG_WIDTH__ to define BITS_PER_LONG in the UBIFS
utils. GCC only predefines it since version 7, so the build fails with
older compilers:

  ubifs-utils/common/bitops.h:10:25: error: '__LONG_WIDTH__' undeclared (first use in this function)

Add a patch, sent upstream, that uses __SIZEOF_LONG__ instead.

This issue has been present since commit 1124bc4b836a ("package/mtd:
bump to version 2.3.1"), as 2.2.1 did not use __LONG_WIDTH__. It
therefore affects 2026.05 and later, and the 2026.05.x and 2026.08.x
branches.

Fixes: 1124bc4b836a0f16ce46088f0dd7e595a4d1b2ab ("package/mtd: bump to version 2.3.1")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- Sent as part of this series, no changes.

 ...s-utils-don-t-rely-on-__LONG_WIDTH__.patch | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 package/mtd/0004-ubifs-utils-don-t-rely-on-__LONG_WIDTH__.patch

diff --git a/package/mtd/0004-ubifs-utils-don-t-rely-on-__LONG_WIDTH__.patch b/package/mtd/0004-ubifs-utils-don-t-rely-on-__LONG_WIDTH__.patch
new file mode 100644
index 0000000000..749ec3ff55
--- /dev/null
+++ b/package/mtd/0004-ubifs-utils-don-t-rely-on-__LONG_WIDTH__.patch
@@ -0,0 +1,40 @@
+From f704b5039a6704478cb7893dee165a6f465dd18e Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Mon, 30 Nov 2026 11:47:28 +0100
+Subject: [PATCH] ubifs-utils: don't rely on __LONG_WIDTH__
+
+__LONG_WIDTH__ is only predefined since GCC 7, so with older compilers
+the build of mkfs.ubifs and fsck.ubifs fails:
+
+  ubifs-utils/common/bitops.h:10:25: error: '__LONG_WIDTH__' undeclared (first use in this function)
+
+Worse, in "#if BITS_PER_LONG == 64" the undefined macro silently
+evaluates to 0, so __ffs() ignores the upper 32 bits on 64-bit targets.
+
+Use __SIZEOF_LONG__ instead, which GCC has had since 4.3 and which clang
+supports as well.
+
+Fixes: 12b706023468 ("ubifs-utils: Add bit operations implementations")
+Upstream: https://lists.infradead.org/pipermail/linux-mtd/2026-November/117824.html
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ ubifs-utils/common/bitops.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/ubifs-utils/common/bitops.h b/ubifs-utils/common/bitops.h
+index 3a2d3f8..243b361 100644
+--- a/ubifs-utils/common/bitops.h
++++ b/ubifs-utils/common/bitops.h
+@@ -7,7 +7,7 @@
+ 
+ #include <stdbool.h>
+ 
+-#define BITS_PER_LONG			__LONG_WIDTH__
++#define BITS_PER_LONG			(__SIZEOF_LONG__ * 8)
+ #define DIV_ROUND_UP(n, d)		(((n) + (d) - 1) / (d))
+ #define BITS_TO_LONGS(nr)		DIV_ROUND_UP(nr, BITS_PER_LONG)
+ 
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
