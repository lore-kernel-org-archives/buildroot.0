Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AB0606A31D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 11:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nct2ICmv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7BEB80FFD;
	Fri, 11 Dec 2026 11:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lWD3miOpYNMF; Fri, 11 Dec 2026 11:19:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0BD6180FFE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796987950;
	b=cGjVzb0g7vXkKYDeup5GqNXvY9cQbX9zGbRJsJ7yDi41VS61b0C5PpHe7LOpfVI2MCLv
	 heSQyKxMK/pSnkG7xJdam0GH6yNsTEXe1SFzvqYMZfaHWCK63Out3u3lMmuPJn0gVi32J
	 cQmRXQgMVH8EqO2zozuTRaxsabj6X+AtR9pTeSTbDT+zNk+3T+KuwpJl4gazHMc17TgqY
	 /NYHIz4Ki0WQ0Y6Z8rPG4qe3bKIrb8c4PpU6FbH5KVq/fHw+ksemtZFH7Cr+tmI+Gs+zj
	 RrbdCa74hSQS/OXQkZxotM2FTFFLtg12fKKBvR0oZtC5bDxLkg1GmnDNFHMBbljjLqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796987950;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uCbe2H1EQe/aOuKPdoU2L9Mqk84ZS5fBT1URQhnIjTQ=;
	b=UQjjbVOGpZ2VQQYGwv5IIcJlB87Ge7LPjHvhsZm1TQpBNuVFmsIIbqmdug6Mmm1MBk+z
	 TWp6u/xv7YK1N3rp8lCd3U7EoOilR6rcY5zMwSg7/+UF0DBDgFYDPYNumGThkQkpg1Sw1
	 vsUvkg9Q+NFQj2hQzBH2C12hgpHq38jJL9zY+s0ylDjwNXTAiq2oeIvo3SyFLYZP4fkRd
	 LQsdWR2JVXE2QJDqHIleO3iZZne0shPoQQA1y9HuBQYfKdS/AkTxI51BaYUaOZ4hv+WPF
	 2a33KYUPNDV9ya+W9AZ4EIDDQuZx93XwXixWrxqophL2ZdvIN7UwOlbybMBxt4ZQkbw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796987950;
	bh=uCbe2H1EQe/aOuKPdoU2L9Mqk84ZS5fBT1URQhnIjTQ=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=nct2ICmvdjnMs5wflAhD/VahxMORIvNqMSoBnVfunmTRjor6QCaPudTrKtYBEcRV2
	 L8WA4X2Hn1xvsDJU3djdzuorUnB7b6tq6EDc4+t1ZU09Mv2B8NXtYFSFE39AVMjqVy
	 OuupbRbTLtPIPbByn6uCL+uOlhXX9P4VYY1esalQmmeSyRu0sqlZWdfmEyTphty0Y5
	 BCLipKP7Lck/PGgDiaaGGbAd20NmlXdpXeg4Y9x5Gyuv5f40S5cuIQ5knTi9Nd+46a
	 Gl9anEL4adCGQWzLJpFnf7UXIcO1Fnz2C0cwr2YR38jcDwhw57Nr3X97Jz4J1HB6T0
	 oB56UU6ufGxhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0BD6180FFE;
	Fri, 11 Dec 2026 11:19:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A108D25E
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 11:19:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 87101408A1
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 11:19:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4l9DHZHbPqof for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 11:19:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4D80D40512
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com
 [IPv6:2a00:1450:4864:20::535])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4D80D40512
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 11:19:05 +0000 (UTC)
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6bab377105dso966402a12.1
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 03:19:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796987944; x=1797592744;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AnbjU+nTkg3YxN48SGMmkLTXLz0O9MSdxFHeLX0XO0o=;
 b=pOAEIh/m2JEFyWt0+ceq8yd/4ZBWk9oHQRdALoHFSjHiexQ22BWRANafRInj/zcewM
 rdrleJBv/ZeqKukgUfy7vww7ioqjMgJmOwmCwDQFUu4qDQnss+I3pHUwjmIo76oLZsDO
 7BJ0svOoKywvtvfD9J75e0KrRabDFg17hH4MWowGBFQJsQX/TQh/+0AhcoHCacRJEkz4
 lnbSdsrXi0owAntJiEIWWSTWAGfO8oIRQkJkKlaBxgmQHMMouEi0Mv85me9tSPIHxBD4
 MPUzqcJZsva7MVhPw7Q8Pr6TwXvHTrtgkS3HCAQUVOZzALgwdEE9mM0Ji/SLZsx4O4dK
 ewGQ==
X-Gm-Message-State: AB4q+uGBl5OPVH2ikaNyuLoPPgubc1c4UoByHnK9dsU0nets5RyjWTOk
 fYHMYBjuTV8daKGpukMhHxWEMK9vkVoGJRNdJFcUIUNdQ3CL2HYWCtU8+vih4w==
X-Gm-Gg: AZFdTZeID+L/LbHawf5qkF64GOKHIUY+qTAYI6Wf1R+N++/bcbv8qrw1/iBNM428Pqm
 c0XGsJig3bL1/ZZNG03vwfhhHiZezeBv3DwEOwh+L9yjSRPFM5X4nmQLs0X7nLAi8m06nBGImEB
 dRLkfodGCNDwppMdCYiugm4Ney6a9kA4nBOUOd6oyQ0kUHimKgoS48oB2DTEPwlEfKrhnyAXqdr
 cnt1erOh+q5MVXWa7dYoXoQW+8LX8bXXMe5b6J7p6q9fdrzP8NMuNWSVAvoCYnLUH2h8mon82eP
 pDCxRAvQ/GkcQFhPMGC1+l8x7LLprf7iS/CDZJf6fV3SeEG0n6PAwMeEH8WEsLmyrWUEzKwnizZ
 UHC+jTAKOON1Dq9uDKhXua4Ldbl0dq0KRWPsx2sA3Em4W2VQ+Kk2MHn2/YNraQOG9FFKahsXsGx
 q3Q9GZHTUwOX7LbRm2nDKoR6iTJ4i67zftH+kMAw0nzCGN+k2o6MdN/YL2DRA93WoY7pAZjzkmc
 MRRdYDWoLYznj7L4FCJBz4nwQBUX3C2JBkiMsoqQZKl395EEcocve/LtEOmD3ER7NSgOq5QyNvF
 8689Jh1ToiQCBPSMBVl0otLLTivPkiFutbX9syyfNan50IsLMXfo7NBcL6UVMhRTKcTfZrBwfk5
 Jt0KgioyO8tGWgNuz6wj7cPUcYgVk2w==
X-Received: by 2002:a17:907:db02:b0:c54:a70a:a718 with SMTP id
 a640c23a62f3a-c55d154ad39mr137430066b.46.1796987943756; 
 Fri, 11 Dec 2026 03:19:03 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c15fda1d33sm659159a12.6.2026.12.11.03.19.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 03:19:03 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 12:19:02 +0100
Message-Id: <20261211111902.856790-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211111902.856790-1-yegorslists@googlemail.com>
References: <20261211111902.856790-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/ndisc6: bump to version 1.0.9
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From NEWS:

1.0.8:
- fix potential garbage whilst printing an advertised prefix.

1.0.9:
- update build system;
- Georgian localization.

1.0.9 also no longer embeds the build date and hostname in the
--version output.

The current release lives in the top-level download directory again,
so drop archive/ from NDISC6_SITE.

Upstream does not provide a signature for 1.0.9 (only for 1.0.8), so
the hash is locally computed.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/ndisc6/ndisc6.hash | 4 ++--
 package/ndisc6/ndisc6.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/ndisc6/ndisc6.hash b/package/ndisc6/ndisc6.hash
index 550b9fffac..7c2704af61 100644
--- a/package/ndisc6/ndisc6.hash
+++ b/package/ndisc6/ndisc6.hash
@@ -1,4 +1,4 @@
-# Locally calculated after checking pgp signature
-sha256  edc431d70510d7321a5a39d243de0d0f63846dc9145b3b549c7348cc2bc96609  ndisc6-1.0.7.tar.bz2
+# Locally computed, no signature available for 1.0.9
+sha256  1fdcd2f2abc8a69f182631a53902d0720fc8b00703e2d9131dadab7e327f478b  ndisc6-1.0.9.tar.bz2
 # Locally computed
 sha256  ab15fd526bd8dd18a9e77ebc139656bf4d33e97fc7238cd11bf60e2b9b8666c6  COPYING
diff --git a/package/ndisc6/ndisc6.mk b/package/ndisc6/ndisc6.mk
index 8d903e73b8..1c548bfabf 100644
--- a/package/ndisc6/ndisc6.mk
+++ b/package/ndisc6/ndisc6.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-NDISC6_VERSION = 1.0.7
+NDISC6_VERSION = 1.0.9
 NDISC6_SOURCE = ndisc6-$(NDISC6_VERSION).tar.bz2
-NDISC6_SITE = https://www.remlab.net/files/ndisc6/archive
+NDISC6_SITE = https://www.remlab.net/files/ndisc6
 NDISC6_CONF_ENV = CC="$(TARGET_CC) -std=c11" LIBS=$(TARGET_NLS_LIBS)
 NDISC6_CONF_OPTS = --disable-rpath --disable-suid-install
 NDISC6_LICENSE = GPL-2.0 or GPL-3.0
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
