Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B891606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cZap5lwc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJLMaQsP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B96280F1B;
	Tue,  1 Dec 2026 02:42:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o90Wk1RK2w4H; Tue,  1 Dec 2026 02:42:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8331381096
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092956;
	b=AarmRK4DL1toC5ITG1k+t42O4BlEDPZm4CX+wdYCuEc7L46ZGHJpSwOlfjLyVoDoY3xO
	 y+qBTImHu9OB6ZaEl/3dIo4OmP5vgJQ50kpd6/0iNBVCI6y83ATnjZBj2iKD8THN4N6HO
	 TVSCamfaKMkFta/X0iLE1NWvuYcav61vym/khtUW7rM9LwIyn8uyJWu7WjRpSH4L/KPoa
	 DZqoyuf1dOTP3cGqVQPW1xHeSGX8xiNwynnEX/iilkWl5lMlOByTt7kiKgTzRqz9Ht6s1
	 GdM/7sHiv8Td32306jInZvg6onshxaWH8skV7P8q0RNtH9mjOyEgqHT7SZCUeY7wjdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092956;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=4ImusKfDi6h229Qp9GRQeUhvTdc63/EzoOnz+vxszXE=;
	b=aZoF7CruRBQD4Rzy1MCXys03/WQS9cKPgYShje5M0PUtZ9jg6941dHLJn1B+J8+Hugv3
	 EedIOyZ+kaKAkPy6b/xKNRakF6DKVGajg8rEPNc39DtnN5JF5zt08VS8F7yd5ZPhFSHSb
	 UTAZdehke9Po9RcweIRRErOejNy1ukl2IJc/iA2qHtKUsm1s0gEl4CfC0IBp+SdV9wJ7p
	 VqFUsfzDLxypyfjM7GnAbOKCWotSgetAS2qDQpXDMQGCGoaCrQD8oLlHc3Dbpgnd30xPq
	 D7FWHz+6/I9jmVQZBT5W3qmw6VvOh2QS6Fl2Yg2I4K2sMGh3mTejlQ3R2AJx5iIBPgQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092956;
	bh=4ImusKfDi6h229Qp9GRQeUhvTdc63/EzoOnz+vxszXE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=cZap5lwcA/KfZyrllfjaLCvgF+yA0eh3yiGcplhhKzf+TGIT8VOPD+EISf0fU7Q9C
	 m9xzef7y7EtzB3ZEAQw9hJ+RJsa/BuD/4BvtLnP+FXgYZ0jgPStFoTjeb0PoTpEOd2
	 /P4hZKkD5PE1K9jSBn6/vDbR2tToFKPSUawfarWf8WMfRmui3A8EaYCGNZpo276+NO
	 iYszo4Ts5YG7r4dRq1kZvj3wBREl+Mqv0BJmKx1DeQf7n6C+VJ2WJAan2RDdXd5fsp
	 j0/ckccEoXDdzK7rP7HkWDED2HCGgHOpta7AFIlfEFSofWIAj8corc9QxxeXyEUHPc
	 kc7Uub+K00cBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8331381096;
	Tue,  1 Dec 2026 02:42:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 49F1E325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3890C40079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YwiPlRebKaI4 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:42:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4C02C40024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VJLMaQsP
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4C02C40024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:42:31 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71ad1db7e31so7564897eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092951; x=1796697751; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z97d+zMNjwZbrijqPBrlmt8c4Wi7WvxBZokIT3xoLl4=;
 b=VJLMaQsP0pSVK8Hue5h0kf/pgM4fD0E4IQ92hQBzRITuQiHkEEAoNHLkczP5HMMojp
 C7XV3GTGNA6m3xrtZZA1UcH6FFQU93yl3IVKTyXWk3fWupq8/zx3pz0fERU66Mx2VZJH
 m2N1/uKrXm7w7oA23j5tbUv+i393iaDbfX3HMdgZ0msIehqrK6NyPQcnitCbc1omPs7K
 un2DY/lq6sOA7ndvVrObUC9m0vO5BXUmvJUJTxtj6N9hzXAMXt/NDa7XrHfDskh5EVxf
 Z0QoIB7mNTbyTvglIsd2KwzWSWz/hyk9b9iXuo3K2H6ltyafUYuVzklLAh4Wni75YfFV
 6AkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092951; x=1796697751;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z97d+zMNjwZbrijqPBrlmt8c4Wi7WvxBZokIT3xoLl4=;
 b=VPgpa4KMFUs8elRRbHzAHSnU8jV4liB0eFFki/JDMLJqcdMPIh/rfwM6zyYUdlWhcH
 5Zej3AdBLsWrP4ti62R1rLN470pSSroSvvNbvUm0gmEMByUUawEEmrwZ9rrZygL7nhEY
 6BuphViGm7ngOt+Vc+XaY41VbUimVdcruajPT86RDWfIfkZalD/iB6h/bV0HTFld9057
 PVtRtOmY1LRCp4IGMmCDHbIuqbn04xfzw7SbbVZqRRXq2e1/CzBfrBLshKtChSH2NoNp
 eAk0ZuAeI951Sc4SkdmDxPuTL90iGL2EmldJ9FqwhrfmurX3fAbmSp+S6M1/E2Y1a/u7
 ZaRw==
X-Gm-Message-State: APuU4Z9sPrC+kffnn+zdlPt70ruzn9yMNVYUk/TNAxFP1tUKQ9h69qJb
 RpTai156LeyqI07W6AKGPLeCReiDGFQ/Usn10G92PnasY62sepO6p5V/Lz8PNTk4xpY=
X-Gm-Gg: AZFdTZfOEjGyCRkUHhffk5ndiSgdXmgSGH/oRsU1fAWzLSxjOQb2/ZRU3R6p3IUJx0U
 HiJk3XiKn/f6zAB3aIjqvmqf5NmS/F7jN3HRxKJ/rueUUI9ZP+9HSBdLmLkrOW3GaQG7lG7/5sy
 WTDAlKx5BTf5F9d8ZurY0+GQNdaCy0pv0UYtAKL4VTEfzUhfTIidy33+sl6mN1arobPF+aHBGCp
 CTUVyAasBKGGgn9R8kjaTRcChz+AxysyyOoNhjFG+VYathf2/xYASrsC0wXw6vtG5/B2usiQWmU
 C+GVGXPkkqxuuOxgOuj2Uhq1Wumf3jZ0IlI8KWIBNaQ9uABkh+ZK0sv/C8JimNMr61HG+EtKjDS
 UzOM/9vz3mbMSOTVG4KqA7yJtiJEADb4+QQDouxEbHH2/Sbpt/+Prn47VXzgehwr0YmY78rU/iE
 SosnJJltntUHyx+LtYt/svPisaWReu1UJu/5fGSqOWOkYBXCisQk4secegccbNUdTzAx66rR131
 zAcrBjtMVX+mXvtk4Z9e+DdScgfz7iWzg2RrMoMbHVHPtTHQUVXcYGptRKlO8WixCePcg47Oanj
 Bs5rpwCH5Jo+ebPeVCAAGXs7E7TesY8qpAFe56d+39cXC7bHqQnM5OzWjFZzAXORJyuE/nX7bUe
 c2UWh+q1XqXY1NgX7g2t8hzgsBlLtlAl7IJOxRS516WsMHfHaY7d5YoEx6RJGBKWucyzf6LiSF8
 GQr/NwZMbH+jhTj1f8QRBczXHXaMUjm4CCb9WOsotRExFD1mtkoxm/scezLKGNAHDx8Ai6EG1is
 jg=
X-Received: by 2002:a05:6820:350d:10b0:71a:f167:1cb0 with SMTP id
 006d021491bc7-71b39619ffemr14886858eaf.45.1796092951126; 
 Mon, 30 Nov 2026 18:42:31 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b37ea818bsm24914023eaf.1.2026.11.30.18.42.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:42:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:42:21 -0700
Message-ID: <20261201024222.1876061-4-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201024222.1876061-1-james.hilliard1@gmail.com>
References: <20261201024222.1876061-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 4/5] package/python-filelock: bump to version
 4.3.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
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

Add the python-sbom Hatch hook required to build the wheel.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-filelock/python-filelock.hash | 4 ++--
 package/python-filelock/python-filelock.mk   | 7 ++++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/package/python-filelock/python-filelock.hash b/package/python-filelock/python-filelock.hash
index 41f9f69ce1..99ca56643f 100644
--- a/package/python-filelock/python-filelock.hash
+++ b/package/python-filelock/python-filelock.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/filelock/json
-md5  d97caf3371cc44f6047259ccb420317f  filelock-4.2.9.tar.gz
-sha256  96530b7c538d4ea08493ab067247aab7948c54d8cd622cce711c97cccc5d9896  filelock-4.2.9.tar.gz
+md5  7df60f9078636320705a2ad9b05e02bb  filelock-4.3.2.tar.gz
+sha256  4f0a21c70447782453c06bb20a9863ee385ead1abaef22049af79289496851b3  filelock-4.3.2.tar.gz
 # Locally computed sha256 checksums
 sha256  608c89d5060ae9921adccf3236695bc654a9946e12323ef6c021dfa04e294d48  LICENSE
diff --git a/package/python-filelock/python-filelock.mk b/package/python-filelock/python-filelock.mk
index 5a9ce8c709..3d0ff54a82 100644
--- a/package/python-filelock/python-filelock.mk
+++ b/package/python-filelock/python-filelock.mk
@@ -4,14 +4,15 @@
 #
 ################################################################################
 
-PYTHON_FILELOCK_VERSION = 4.2.9
+PYTHON_FILELOCK_VERSION = 4.3.2
 PYTHON_FILELOCK_SOURCE = filelock-$(PYTHON_FILELOCK_VERSION).tar.gz
-PYTHON_FILELOCK_SITE = https://files.pythonhosted.org/packages/a3/1d/d730c664fcb4f1d264a722722a3134cf0881854f73c1fd58abf87572f232
+PYTHON_FILELOCK_SITE = https://files.pythonhosted.org/packages/b2/de/99f4266dc2b97503fe35af46d4bf54ea4d434bc322992103145c9de7da95
 PYTHON_FILELOCK_SETUP_TYPE = hatch
 PYTHON_FILELOCK_LICENSE = MIT
 PYTHON_FILELOCK_LICENSE_FILES = LICENSE
 PYTHON_FILELOCK_DEPENDENCIES = \
 	host-python-hatch-fancy-pypi-readme \
-	host-python-hatch-vcs
+	host-python-hatch-vcs \
+	host-python-sbom
 
 $(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
