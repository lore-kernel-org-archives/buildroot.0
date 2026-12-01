Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DE160A2627
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XgP1iEu1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMlvs52f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E54260A45;
	Tue,  1 Dec 2026 14:29:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X7PqZtire931; Tue,  1 Dec 2026 14:29:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 95D1560A40
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135371;
	b=I+wOLWEQwJ1Yp33mtzlOqbKiAsieQaviThro4wHGNQnyYHGkCpnXkumyTM1pHfyESYga
	 MesJOAN3GI7VMti5t1quINQ2EoPeA+AhOQUyCjC22hAr3fpQ7Z28BKf0GRr1uUWgjZaLh
	 FjyisHmtS8X4LLD1SQsK8IPPO3p8Aj0zgWuY+TGIWDT+kR/Ocqe/V2SaxXL1M+UdjEuMx
	 /hZMaB48U9LEz1tbDF+qeTzo6+ycksNuB+Kn5CzwYesY1DNuBN6eJlSdHgCpWKU0zgip0
	 OLM2VDrpqyI1rDt+XfimlRNyZzIGICkxqtdRdfxVff3G04rFGRxOlzfhlHyEuzDt48w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135371;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Z4poTQXMXdtrXptPAQTARNisFGwzBad4H1tRObPFvHc=;
	b=MCps+zQdJU3fTOSIm9wffWbFcQvXyllJurMK2y6CRtwH6YI9Cvh6kAw55EPAps3aannD
	 YTcUWmmUANs13nMHROyAa1tbLoZ1e0QrGhxbGhIlolGZkNm0DBaybBYnUZorho/2fYzHA
	 p5Xg/C33fM9XsidraSZdD4k5wn2OM7g/HyZp4UOLd8YY8HMykp+/KvVX2Tf74Md8GJMNs
	 MyvG5b1x37Psu6R+ejbthj4DGbUsxYJ9o4ngS83txRUAxna87TtoDUZrE+9e2JeRt2rIU
	 wDpDHxk6PXjHE9/WDqI6+vY83SPvql409KPtT7cQH9occUaasL6h/r76WT9LXAVtnig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796135371;
	bh=Z4poTQXMXdtrXptPAQTARNisFGwzBad4H1tRObPFvHc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=XgP1iEu1AFMEMrFegopE1hTR34Umn/Qdad80isPYICs19T27j0/9beVfaqkLn2D5C
	 /wohFI2ZEp75a9AHAyee5A7OvnjBInsfiyArMqSXZS7h/vyDedUrmajPMKQkAIM5sX
	 d2YxOVO91DPmzpdmGZCGeOT4f2DubAjZFlAhrNlmvYpY62nqis579SjdLJRGA1UPJ2
	 myVLvj05JZl7WEQ6BcUTpHPlhI/2F6S9v//GmeSI2C/WRfSDTsaU+azdzNem2XXAn2
	 r6lxp6LuCvoBs/tehZ4a4SP85/Zs4FAh3mXkhOcAoqYT+m4CnyhcQRwZhhtXZlTmtq
	 XJKK4STrFE74A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95D1560A40;
	Tue,  1 Dec 2026 14:29:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 05ACB49E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EC1C640211
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sjGODb20Ph0Z for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:29:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EE77B40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22a; helo=mail-lj1-x22a.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gMlvs52f
Received: from mail-lj1-x22a.google.com (mail-lj1-x22a.google.com
 [IPv6:2a00:1450:4864:20::22a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EE77B40079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:27 +0000 (UTC)
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-3ae85e3685cso84013471fa.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796135365; x=1796740165; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HTG6QHeCfuxmPXbVhYL/Bh56c0p3XXyo/buYwEQ1xps=;
 b=gMlvs52fyaSSbJCULyWR4xufl1ivFpLW6QkEghW1yvo0bmcjJOVhijScOYbTx+7Lle
 gblhUSSp5tFDNK71zTWL8o0FlBglkdKxuXvlaA6gn4OU0xGUAHTwTLT/h3AUYu7/DaWN
 YSMGzV+EE8vTZPYkYEX/RJo1KyFWOHpGHKgE7uQGllNx9oWOBEOW0dM5v60zW6ZcZQGU
 rm8RLksYwMmtV8jCPf/AjgLzRm2uMZzWgsEaeLCb3iVSKCTp6BCboKpVc3xrgiwB7J8h
 pB44XIADT//PQIjE/1C6EqV3Y4XUX4hh6pqzRghm1MKfZLX0m+EyapQuCEVoHcOtuK2R
 cArg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135365; x=1796740165;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HTG6QHeCfuxmPXbVhYL/Bh56c0p3XXyo/buYwEQ1xps=;
 b=fltuOFK4mTlsT1ixtOEMcp2WlXmbUy5gecUDNGJ0GS1sJBzMGZiaPw4KVRPtXhZorF
 3NArHj4I4tx7rmWhzqfi0iOGriRnVCPB+Yu2NN660kbKtoSOgYvOCZspajKpcKAIadgN
 MzDTl2dKkERClxItDivdWbDN8+IhpzuWeFeGT8BpcgMdod4UuZfsnL6na5hpPRE1TZRT
 0llL2uTcyBaUqFiTSnVgBP8MQbACz3TJE9aeA3GNZOxXyutObrGZPbObs5j/XPmaL2KQ
 hJkKLxEjYicot+tKV4EaqOBquu/Axo/wUjCmQhKif/jHo9WA0lYeYAdyB4bi+IO3XO+H
 +tOw==
X-Gm-Message-State: APuU4Z+vaJJ4aDkJYIpVaIAxyNe2NYqipNZfL046rzLzsVmPgL/jsDUY
 M3vzY9o3qQj4ntQGVezoNxO2GMzqMO4yjNr2q7szSwJ0VXjCUMyQQM2yzjvgQQ==
X-Gm-Gg: AZFdTZcEDf8sqpdIQzAIPUfJuPsqXKJWIoVa6Uqh2cwsQOwVVZQ8S2BhAfg8wcn/o1r
 /nrtiTEFPc4zQXp+C4Emwm2pnX8JuSqaovNuVuOvZL9cPSxsKD8VOHRFO/oTnwEjyTu40IgilOm
 vECSvV7uhTlaYUAs6V0eS0oFxQZCmyVSiMUQKcW6/UIfdXs1IDBVSF2E6lPdCpSPTeeYMK+TZNx
 rIk8tjwWevUmY1q7dY1jNyuYjP4ZSPH14nhQ5AvpzABpGBM6zOpEKk6KoAb5tPLRXu4ry++XEXo
 nNCGhtxsvSNYcq64w9AIxe+SLkf6DruC92eT0tRLt8hqHcjpbrRizxaTmhADgrvFAM/V0PdjPbI
 pdwy4RqxVDS2aTZ/VjNNCCD/mydBiGyMMPqGAqdxroACcdNRI9N/G5PgRh/rxjzFj9ZTk3yC5bl
 DhjVkcAL7r8YDXqzJVuIx1am1BbFPqQQ0UkuaN5karCVHE/D66k8rRqS4kBvWGtRURIdt9PWcmV
 BpA8uoUiVKo2mcDn8oihDC++mBUUws5CbyQBA4+K5RDZ5mVLsi1bqGZvJvXyrXBv10myLKZvF/M
 o8v9d3TfzTYHPQ0E6dE9UwWi1cSYc7J1JOg2YUBEwdaYjSKVMgMQxDC0uxsGI7mh7z2jwoFEd9p
 wqknoSiJ7Ozllht0r8DV1aMAbzuTPALXQprU5xjag5Tj+dotG+vWCBP1UN6vVDF31IC3LsGefEa
 zcJmfal16nOkyGc0ijySNLR9wf192wtBhGZzvQZJoAYhmBCZk=
X-Received: by 2002:a05:6512:1313:b0:5c1:57e3:f5de with SMTP id
 2adb3069b0e04-5c1bc81a0ddmr12458680e87.38.1796135365062; 
 Tue, 01 Dec 2026 06:29:25 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd07b242sm8858630e87.79.2026.12.01.06.29.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:29:23 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:29:04 +0100
Message-ID: <20261201142915.577012-4-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201142915.577012-1-roykollensvendsen@gmail.com>
References: <20261201142915.577012-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 3/7] package/qt6/qt6quick3d: fix host build
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Baxiche Su <baxiche@gmail.com>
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

The host variant of qt6quick3d builds the balsam tool that the target
build needs, but the host build was broken:
- it had no declared dependencies, so host-qt6base was not built first
  and the configure fell back to the system Qt installation (if any),
  failing with a version mismatch;
- the shared CONF_OPTS (with -DQT_HOST_PATH=$(HOST_DIR)) leaked into the
  host build, which makes Qt skip building its tools (Qt6::balsam is
  then never produced);
- host-qt6declarative was not a dependency, so Qt::Quick was not
  available when the host build configured, and the whole module was
  skipped ("Skipping the build as the condition TARGET Qt::Quick is
  not met").
Declare the host dependencies and give the host variant its own
CONF_OPTS without QT_HOST_PATH, like the other qt6 packages do.
The host build has been broken since the package was added (36925cb53d).

Fixes: 36925cb53d9e13d63089c84cc027b08c79a1f8e9 ("package/qt6/qt6quick3d: new package")

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

---
Changes v2 -> v3:
  - add a Fixes: tag pointing to the introducing commit (suggested by Thomas Petazzoni)
---
 package/qt6/qt6quick3d/qt6quick3d.mk | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/package/qt6/qt6quick3d/qt6quick3d.mk b/package/qt6/qt6quick3d/qt6quick3d.mk
index cd31388529..550f413348 100644
--- a/package/qt6/qt6quick3d/qt6quick3d.mk
+++ b/package/qt6/qt6quick3d/qt6quick3d.mk
@@ -56,5 +56,15 @@ else
 QT6QUICK3D_CONF_OPTS += -DFEATURE_system_zlib=OFF
 endif
 
+HOST_QT6QUICK3D_DEPENDENCIES = \
+	host-qt6base \
+	host-qt6shadertools \
+	host-qt6declarative
+
+HOST_QT6QUICK3D_CONF_OPTS = \
+	-DBUILD_WITH_PCH=OFF \
+	-DQT_BUILD_EXAMPLES=OFF \
+	-DQT_BUILD_TESTS=OFF
+
 $(eval $(cmake-package))
 $(eval $(host-cmake-package))
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
