Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69E7606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 18:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AdQ6UA0b
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 90C0C606B3;
	Tue, 29 Dec 2026 18:06:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X1GcoiTf8fgW; Tue, 29 Dec 2026 18:06:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A71C3606CA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798567568;
	b=Kb/lMVUx+x7O+m0lWN83L0e3UeCoE6K+PhduqoP00YsChS5VyIKDrchEpFF9TYghsHbz
	 dcXww4cK7e2ddDUj6etWG7plTo7J+jkeJgRxq8FNU0EuTVT85Fhnh1edasV8h12DTd/Fe
	 4Qc5dTK+SxlhI/VQDY478iqSCXWVF2Qq362D2R8KOu+nq8kbFDX8XxWIEEx8ahhK/J94i
	 DcuXJ1/ZcCOXWgKTFRuXOaBPfhm7pegdHUx+c7u4HRrtfpiw80FjBZQqC2wGSpLZdrtvd
	 V/vcnwYnyzLburwCWLmQQVZdmJ1MpBJxZ7zi0cq9s4lNI4SOF/uTDejJfL68aFFS6Ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798567568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=JhL4mntatj/27WUMwPgFfgMqqoLe0inV/7ablWjSV/g=;
	b=SgbXxK1cufnqAJP+u0qHblyQuMHg//2eltD4cDTp2cNYCII/1+Bhz4qrRKxB81WPTjNW
	 Om0R1QwBkmWVkJZ5e7A+g+ngDY0bv5vdMlhx/IC8oefjUexFA8XVOTtih34ltJ1JVlihP
	 4B7tdzNcaxkGn/+Tq+uX5PhoIGd2Me2lct4sSpnAk1m/AjQUdUNKpaCIr9XWRf9kcLKJ+
	 ylpoBdCbUgsEp5Z2cCwn/1qulT2i+FTxHbtAbjyR8DvXRharo+0fBKY0qnBftzF+0Jd6A
	 lsZ6/C8EguRsSyhftByyHwj5e3GYUUZFO2F8hRi0ekylvbE95wdJvQ53rHLywEiBhyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798567568;
	bh=JhL4mntatj/27WUMwPgFfgMqqoLe0inV/7ablWjSV/g=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=AdQ6UA0bWxUtFsglmMYGhkMW0ZCYfy/jsy1KOzJj89O3OMtF+h226Q9FjElDRuGnI
	 egfZBQx7twlXlpFzR3CbpIDxCDgewKR7lMpR7z/89r2VqO87iKlwGmugxL+CCj9Y4w
	 r9FCzRkKfesmZrL2rnQn2a8iNCGyZbkj4E35gfj9rPXYLglklwRm+1ilqWr/lDbokf
	 9Pe0gN6C7L7ExmDUM6PqZriVFCl8YrbnXM5z/5XG3V3nlP3Kx+7RYqkRnmLoL03Ojd
	 9gHXnF17OglGjJ8MD3yinwBD/weSmUiDQ87gD+xFNyk2/bolCepH2+MxjSDkFg+2ro
	 hynE7CCwfPYpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A71C3606CA;
	Tue, 29 Dec 2026 18:06:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C7CBA9D5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 18:06:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B7A80400BC
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 18:06:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5diAGvw9Hopi for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 18:06:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B2D19401CD
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B2D19401CD
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 18:06:05 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c5a7fbba3ecso82326766b.3
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:06:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798567563; x=1799172363;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kofNqliqBUewZTrrtU8flPmVIXfCJiu3j0kIdsbrQTU=;
 b=ykRbGb90utdjrk7iWGw8qKenUA5GE/rf4MlGXXbvfTovx5JfTwjKMDTVURUMQ68e5k
 xEe4OR7FB6iQfapvo6yYGwiUVodTgoG924u8AkVJl0H2V5a35Ca3h3//GonRfpX6og59
 Skq2lzPS8NJsmFRuevRTB6ONkgBld+eSpcTPgE8RbB5U6zUcdRYFLR2U4+9mrX8Ir4h4
 6wn58QGMQ1aSuRpbPzGekkEXMgDQ65U4iAIjIwNBFrJeW2Qd28Wa056sGyqQSuycPjuO
 bI55annb2FAjAPxOvZHdeId9Hzs67CM+ZJSJAFCX3eCrQHlYyWefUuU/+czL27PJ4LQI
 nkwQ==
X-Gm-Message-State: AB4q+uGWfmsDaDRC2NiZNPkE6tf5p4b4p0Fs74fah9v0p7WTRKVrnRGA
 l72/UEkm6QQ5W4NE/0DbvFtckis9/roBXuKVTNxQVixygaLvqjYIzs7n/a3Law==
X-Gm-Gg: AZFdTZfP3VsRrJhBop8bnLZ0ex28OQ3z10kOaNCP5SHuVGjgLlsmNJVJENsWP0k10Ps
 2+BhpfynyWsextsn3sTewZXtTid5Xd/+YnHM/GjjH/Wd6EpbQrFb1jaHPQkKyR20OEDavU+9tup
 dZuY5RSmxq66TV0ty468jengNbhYRfb/pJeEEernvucbc9hIrVamplVSye7T+/A1iqj2jU2wjlg
 5vasYXLXqPOJEiOCceGXDoVuI2efrsTiC+FTIuAEaHrINmQ6cfZjfkJUy72MQKN5w4Raz8G+DFv
 KBfmjAVuibISRrZMRH4gQ7yAITdas2OPzqsVeX4pJjIOGyYwwo4ceo/MDYMAnUcnEYSiViMBfxm
 9hi3iqV4eM0Gb0SIjdkSNp3YeFH/0KideevMXR93UY9PY9sF/5aKpu47bRwPd4RlYZ252uH4Ar4
 VblkfQzvYTW9WB5QHdiPBkaUIeqVqGrqdHM1mLbgdB5I4AaPHN3EN0YY4sx7DhNDeqkb3Fjy55y
 s+/uFtiL5LzimUu1aFFIzOXTGvGgmzs1ZRUPPUyLxdT4wNeuwg6xv29gVkiybki9WorVGvp/uBA
 M8QxSHo9zTeCGfNycJTB9xszQdGgGg+llH0LI401rfstpHEw0gdQ1nOA7c72DJ7pwATo/rQ9vDb
 33Ng8fwk6+xM24xZ6GNXz2b6LQ35lVg==
X-Received: by 2002:a17:907:3e20:b0:c59:8ea9:91ec with SMTP id
 a640c23a62f3a-c59ea828547mr1297887066b.29.1798567563334; 
 Tue, 29 Dec 2026 10:06:03 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca777sm903399166b.17.2026.12.29.10.06.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 10:06:02 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 19:06:02 +0100
Message-Id: <20261229180602.199457-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/feh: bump to version 3.14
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

https://github.com/derf/feh/blob/3.14/ChangeLog

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/feh/feh.hash | 2 +-
 package/feh/feh.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/feh/feh.hash b/package/feh/feh.hash
index 78babb4751..b553a401f2 100644
--- a/package/feh/feh.hash
+++ b/package/feh/feh.hash
@@ -1,3 +1,3 @@
 # Locally calculated after checking pgp signature
-sha256  785cd3bf51e05f6bb86ab0d649b7ed20e31892eb635bc5a25c963bf934088445  feh-3.13.1.tar.bz2
+sha256  18d720b19b71f1c37fa730d73ae5fca00887266c75865fd4023c5a1226e42fa7  feh-3.14.tar.bz2
 sha256  c07900c3c11294d8dea3c592092aa41fda3789f58fa009910695de0ba2570aeb  COPYING
diff --git a/package/feh/feh.mk b/package/feh/feh.mk
index c32ebb95af..74ae47b19e 100644
--- a/package/feh/feh.mk
+++ b/package/feh/feh.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FEH_VERSION = 3.13.1
+FEH_VERSION = 3.14
 FEH_SOURCE = feh-$(FEH_VERSION).tar.bz2
 FEH_SITE = https://feh.finalrewind.org
 FEH_DEPENDENCIES = imlib2 libpng xlib_libXt
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
