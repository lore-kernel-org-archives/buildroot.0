Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA764606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 10:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IStPtVe9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EigNMzir
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9298A40AC5;
	Fri, 25 Dec 2026 10:21:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aGWjFaeTgSC9; Fri, 25 Dec 2026 10:21:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A839940ADE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194091;
	b=MDYuyLYvH5t0+Akos2qYjtAX6YcK33ZQvRkLriUv5ZavGV+ZEWngtuUxSgYUyZGFll3m
	 Aoi43U8RaVoWGNLV5P381BDoRCAB8NiBtAPyQLnavDk02/2grxRFBjKFJp4ydD5lH+j4c
	 BcFrbHjEMUwIwyol5UO26iqJYqBz53j4FerRSn7OFKUyLHpfN07g4J0j8+SMjZc4TY9ER
	 unOb7WLHzYA+BdaTuiPU/8zSl9G+OtX9G8FOF8aK/O/2SRNAJLdEiAvJdEIdoiJuiBvrH
	 myipphIKsEQsR8nEDvL9+NRHJkEVtS2xDZqUexImacX1CnrNUXqvbgBuEzwqm4lDoOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=jn+g+kgetTNzp88TkKvN4u0FBgyimuMu/k8OakZRvwc=;
	b=Yw4Pe9MjkFn7Xq/WodKh27bLa2HGtfdlUJ1RJegi8hFR4nyG7RHSmPHVDK2yNRtcgNNk
	 kqUf28F+uRBqujr/L0+yA2zq1STiHuzz1wf9Vmx+pIQXTMtoFOXRZg1bl4IVXrTkkEpHT
	 DGWFzAt+L1H2knvxu+xXqE6qpomV/gXwOZozq80TQpypCZIIo9agg8C/AdyZNYXW7GVtm
	 Dt7m1G4ptinBgwdz2e7kxWHnJSJiJQFOYThVIjU8yJham21hTGCPCvOdlEbU3qJHNtELU
	 84nn9tHQK7fAO5tV1AE7vXQ4RXoGkPWShEVcOkIx8QsgdYpdiX6PQRlBy0Cef5RSFVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798194091;
	bh=jn+g+kgetTNzp88TkKvN4u0FBgyimuMu/k8OakZRvwc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IStPtVe9WR1PmqLiOSUe7SupcgpEUK+Xns20ZSe3t6kOJV7f1i6hsIv7z2qWNDxem
	 awrgBLgJT+Gk1+6cX7CNRtkLRJgYbVj2EUzqrs7ZN+/IFo0iJDr+46xfpzCzBuAKO9
	 GmAVSPYQ2/WFc5t5HRmcmoCtTa2YaHUHo7ak5vqucGTTDlA2I2PjlZpXh4IaR8MCdu
	 V47vrTyUafxf9Y6qa+r0LAUEdBCBgZKkaRF8Lx/QSby3wTkm3jPM8SYgMn9LFxMJ+k
	 F4YYuHfEZZnErvDaqAKwOD5PySrmnysmbtiO+kYO3Tt4Yk27ZR7YlMZ8fRb6sD8BTZ
	 XKLAvY0Jzazdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A839940ADE;
	Fri, 25 Dec 2026 10:21:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 19D432A8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0EE3660A42
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mqnfkoBIHnhp for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 10:21:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C715760664
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EigNMzir
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C715760664
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:23 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h2QLxvmrdct6mh2QLxEiaA; Fri, 25 Dec 2026 11:21:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798194081; bh=yeejf1i8ACeTxdzvyr2kiW5N/V+4m9/wXqFnlYsdndE=;
 h=From:To:Subject:Date:MIME-Version;
 b=EigNMzirbNlePovje8yDwvHGPO2MCJ/pIxoVGqFBZ6kp+pgFx7Nx6ND7dE6Hwu5My
 nwuOrtYyjy+sX2ZNbCme5GYAb+joYWIhXOWbz80hxGP1v4Zmj1Ax2B+FymJyXOumfp
 Z9Jk2+SctjH68W+ZVFddVjby4HNwwT29QElOnfKC+9IgZESZinbKvx4tu8eq3sOUuA
 R4dt4HG5Kgz5JcSp2ZJ/77GWijrMxaPjR8ZAcqM0ROObEWCxxcZZqD9lNNhVeSTu/V
 spNVL1osFkRlhyte6UdHEWy0S2OOtMjm94rkOaKP4yD7s+eODW8VEUBXTRTMbRO7E2
 kuMMvgYx035vw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Romain Naour <romain.naour@gmail.com>
Date: Fri, 25 Dec 2026 11:20:44 +0100
Message-ID: <20261225102048.829656-10-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG8mUXH404L8BEcZap35nC7IxRuSoEt5lcDZMY5SzWTBIqoSus8JulQ7HGeHa/cXqQBs6mGpvp+n5P351BIDWNeBQ82qTgq55HOnW+QYnegoXFY6tkWg
 0sDZQ2tAJbfsncvg/MhWRKn6bIGWf+6D2U5JyK9hwRXB5THq17bxsqLXJnptrXj91oqIkU29YdoTDgKvcBsCK3oCDCuxVIZe9epPKDf5ZzoW0v5eTUB03cHh
 a1KLl3s3Ffst2J//4ZoYYb2HVB65IdbvDVFj+CYLdCw=
Subject: [Buildroot] [PATCH 10/10] package/bullet: disable demos when extras
 are disabled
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RobotSimulator demos link against BulletRobotics and other libraries
from Extras. Without NPTL we disable Extras but still build these demos,
so the link fails. Some examples also use pthread barriers directly.

Disable the demos together with Extras. Keep them enabled with Extras as
BulletRoboticsGUI needs BulletExampleBrowserLib.

Fixes:
https://autobuild.buildroot.org/results/524102dba5f52e6b225b119be3389bd419c57510

Fixes: 5f154799b6ed ("package/bullet: fix build")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/bullet/bullet.mk | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/package/bullet/bullet.mk b/package/bullet/bullet.mk
index e112623b79..03658f8c48 100644
--- a/package/bullet/bullet.mk
+++ b/package/bullet/bullet.mk
@@ -10,16 +10,15 @@ BULLET_INSTALL_STAGING = YES
 BULLET_LICENSE = Zlib
 BULLET_LICENSE_FILES = LICENSE.txt
 
-# Disable unit tests.
-# Don't disable demos apps and Bullet3 library to avoid a build failure:
-# https://github.com/bulletphysics/bullet3/issues/3143
 BULLET_CONF_OPTS = -DBUILD_UNIT_TESTS=OFF
 
-# extras needs dlfcn.h and NPTL (pthread_barrier_init)
+# Extras need dlfcn.h and NPTL (pthread_barrier_init). The demos link
+# against the extras, and the extras need the demo libraries:
+# https://github.com/bulletphysics/bullet3/issues/3143
 ifeq ($(BR2_STATIC_LIBS):$(BR2_TOOLCHAIN_HAS_THREADS_NPTL),:y)
 BULLET_CONF_OPTS += -DBUILD_EXTRAS=ON
 else
-BULLET_CONF_OPTS += -DBUILD_EXTRAS=OFF
+BULLET_CONF_OPTS += -DBUILD_EXTRAS=OFF -DBUILD_BULLET2_DEMOS=OFF
 endif
 
 BULLET_CXXFLAGS = $(TARGET_CXXFLAGS)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
