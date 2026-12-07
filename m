Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140AE606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 08:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qujJghn3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJM0uLYY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC9634056E;
	Mon,  7 Dec 2026 08:04:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M76eVJLRPz-z; Mon,  7 Dec 2026 08:04:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 10A8040586
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796630662;
	b=n+epL8MOtgAoCkCdziKRpMptQQBG9hUd59lp9yAzMaI1LEdaUr3cI+/nhIrXCDMLuXTM
	 4eFcX5SplaAkptBhLZmbmmnGsBAe/dgVOsRBOlhyA1IjL3Pw9HHIZZ2jm26MEC8jSwJGq
	 ItwKtToIBZlesdPZgll0MKPbonGQxtvLyD+elW4KXu59dZl9B9hx/oOSg5RpaW0pgCgld
	 xOHG9Iqem1zHWFcKjfoaqHIlbZbsMt5kn8eHDmeUh76GeVNGqo7e0rDvMu2C3t5HU4KQI
	 4EuQB+WLuFGoiyyv/3n29MKkKuryNVkKepqT5yVxcvdIOMiKgyeCCoThma+CvmoEYeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630662;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lz2zlvMOfCxG7/KnLvAp3noMR2nSKaEwQg14QSUsGhs=;
	b=LGsqdHz+x1PhiTfrhV0WGyFPWFtzm3ulWRYl/rLO9jY71jRnP0jrJc/5hPsQpRk5ib1H
	 dgGA6lWPCu6uPjQID4esoqPGqcJiv6CB8eQD+HhN+qlmGaft5jP/te/b1QYN1+XUf4cPn
	 htAr/7JGBpLTxxIyUpDpYx5JtNtZIN1jDkPLhyHAK72sVWmH2mLLoOa+GM+qkioEK8oRO
	 oLjmednEdeOmUN+glACfPhJHKYNePwweRfr9EOGDYB2BgKmRLezZnbZiajvIvX12TIry5
	 5W/mRjZvZvzfjWQSCPdULK+MZiAxn4AJBxIchajGSTtyUdUgbyGXhQ0FktPI6/rP4Ag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796630662;
	bh=lz2zlvMOfCxG7/KnLvAp3noMR2nSKaEwQg14QSUsGhs=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qujJghn3eZwrUTNu/1ZjOLylhJZRrcB23muJ7/EEoryCCp9FVxANgetWNszF1j5Xe
	 jMB1lN5g8CRFMZf13Q+I79fsheotJl0GyRNMyXiRWXkoPyTkEkVhevUW1hC+Tjr9Bw
	 VNzdADXlfDZ7UeSkfS9B1KYc8Ao4T29ek++XqEu9FFaNCisLCpogN6CIhKlu61d42d
	 Ddkfykb2Fol4Orr/vrI694uo8E1xq/x5/Esk89ZOYPExBQTuLSdk4KstRjxleF8dJZ
	 31NAC8m1EAr5hfwV4EDmgilrz6VcvZ7jxo3g3vyP4JXZbZsg1ItB4rGRFk0pF8g3k7
	 S12jImR+SjXGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 10A8040586;
	Mon,  7 Dec 2026 08:04:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E6C1736A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:04:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D860380C53
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:04:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rp2bQJSf4-_m for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 08:04:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BE9B680C0D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UJM0uLYY
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BE9B680C0D
 for <buildroot@busybox.net>; Mon,  7 Dec 2026 08:04:19 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so18086375e9.1
 for <buildroot@busybox.net>; Mon, 07 Dec 2026 00:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796630658; x=1797235458; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Y/ZqCGV4GQkXimlXF8mn6mSyQIVW1LktqplRmInvIQE=;
 b=UJM0uLYYeq2Rzzq8JE6aYDZ3FQOVqsCjtfNLQPAMiri5c48bM4QTNAzl6kKl7s7Avz
 QmPMETx9UL60Yo3xNOSbvK8WMrX7KvoSPjRXkeamj2r4MAhH+xoDRgnz19F9VfLBLZRd
 yoSXDnWVsOg8tVAvPHgQ/+JLdIxCrcDg4OC2OQg2wxxHcGMEWdsvZMobqTI5bDAn6rUO
 M7ZLusTHH7ujruXIdULGmYdjdAB1BM7U2tBmxsuyi/Of36ndSpFjHX6r9W4EmTXmNIC2
 s0pIuD9hK3leH02bcZXwUcxAHShShQkrXiHBiY61JQbLeYY4gdq5oeCANSoZLd7+t9Cv
 V93Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796630658; x=1797235458;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y/ZqCGV4GQkXimlXF8mn6mSyQIVW1LktqplRmInvIQE=;
 b=DpdwjMBeteWfKbVhu0O+7YMX+SgsOJ9IFJsFPn+g9o2EobKts5QJB/1nuGUqRELLMu
 URN594gJfCDwnOb/5vBB+wrKg1PfOMQsc7iiSma5Tb+OrPWBZwLzQu2LespiWV6pmn8W
 0zdf6fTr0b2ouQmI7Abb4otHWWJnx4AfbWd8iMw4rC4zI2QxhpQCBb5x/5ZOULw87BVi
 E86f3VhCE4op/pfy57WiYKXUfmNlc+V+Jhn9xik56Bqcj0YvX3PphKGQEcNhwT34htYt
 RTRO/RNt6nqZA1VXm/yyWBsXeSIqSrsi7ow2NGgKBT9RNxMWA+ATsjqV2RtJHKSWZVng
 2KBA==
X-Gm-Message-State: APuU4Z8Slp5X6waWUoAJZSO2qmoXcsxir8bjdM29udnvxB7gH2hM5yfQ
 /QBz+8fqJpvHAFgCsbI/AXy4Umj7oQf0W9noYlr2EKQ5SEhaXYXc56ITPzxnkQ==
X-Gm-Gg: AZFdTZeJz7FISzyL+7xk7QbH7aY0PWWX3PugitgHKl0W3a1WCKHozDto7+Br8yiWjid
 TI2sRAZRw86A9/hpxzgXRCCpND+ChfnKDXt4ATZ4RgbEdY1kZqUcH2ChAkqWlemqXrfGv5XQnvG
 YK56HuDgHR9AvdyvGavLJIzVOeqeD4fWzO056gSwKRyv+Y8Cl8g/FnEx4XR7kECXx+J5KFNXEEB
 flKeebKWcpYy5LbtKsz4Xr1FbN5ihHmtDiLTaapj/K0dYvekfGar8vblac3Xxa+xRIT2cbPfScJ
 m4SW8fD6bCF3wfB/MpUur5spm5wMFmE7Mg7t162DzD38kzkfnk2jgDEvjIdzUG6LEVQAWZQPXBV
 ptat2TCeYLewnjABuVyKuqlbTwRZCbPJzdNubighQ6ZSY94sP/RF0r55dC4cysWwLCD0FuP7sPR
 40XD5s8tMf6gXpPds2JR/6baEJAOsX0SKKF788tLPMJ/JDeBZXwFnamUuIy18D8fluzITp8BGUM
 gvOVOD7NgLOt8dthQF2C4D+n1qmR359NaLmxKMvEozR+2Fk7bgDenb+lhmZfp1ah3bTH1yfWIB5
 7Twgw3AY2uI+Dnni8J+U/hgFxZY1kvQChbvi8GhH0OCCCk5BeiYFlPzCpmNjUVjbO1rphu7e3ut
 /q9JUT9RyOQ6kDnvyA9TVHluCkpsevw==
X-Received: by 2002:a05:600c:a55:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bbeb91331emr191646675e9.33.1796630657715; 
 Mon, 07 Dec 2026 00:04:17 -0800 (PST)
Received: from vm-2404.. (143.184.66.37.rev.sfr.net. [37.66.184.143])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea25cd84sm259928725e9.3.2026.12.07.00.04.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 00:04:17 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon,  7 Dec 2026 09:04:15 +0100
Message-ID: <20261207080415.273049-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/pango: bump to version 1.58.2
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

see https://download.gnome.org/sources/pango/1.58/pango-1.58.2.news

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/pango/pango.hash | 4 ++--
 package/pango/pango.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/pango/pango.hash b/package/pango/pango.hash
index c5ca12c50..224917fcd 100644
--- a/package/pango/pango.hash
+++ b/package/pango/pango.hash
@@ -1,5 +1,5 @@
-# From https://download.gnome.org/sources/pango/1.58/pango-1.58.0.sha256sum
-sha256  bc5bad6213ad4886a47d1e80292fd850b64159b50db67917a43d9ea80ee2298a  pango-1.58.0.tar.xz
+# From https://download.gnome.org/sources/pango/1.58/pango-1.58.2.sha256sum
+sha256  342385b6ca3b7c73455d7c80a13b7dbe4489e00bc3bd4c5bd6ed4dce421e374a  pango-1.58.2.tar.xz
 
 # Locally computed
 sha256  d245807f90032872d1438d741ed21e2490e1175dc8aa3afa5ddb6c8e529b58e5  COPYING
diff --git a/package/pango/pango.mk b/package/pango/pango.mk
index 69a68bc0a..2d6b9ed1b 100644
--- a/package/pango/pango.mk
+++ b/package/pango/pango.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 PANGO_VERSION_MAJOR = 1.58
-PANGO_VERSION = $(PANGO_VERSION_MAJOR).0
+PANGO_VERSION = $(PANGO_VERSION_MAJOR).2
 PANGO_SOURCE = pango-$(PANGO_VERSION).tar.xz
 PANGO_SITE = https://download.gnome.org/sources/pango/$(PANGO_VERSION_MAJOR)
 PANGO_INSTALL_STAGING = YES
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
