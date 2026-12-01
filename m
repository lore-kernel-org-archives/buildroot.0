Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82A2606A325
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=A2E3pn5X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcKudH5F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A63B8810E6;
	Tue,  1 Dec 2026 14:51:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7ZQk1uYRE7Pk; Tue,  1 Dec 2026 14:51:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CF86E81126
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136679;
	b=B8lowL+oqsum9uhJX4Ru09TpjTatrAV51sJMwZyceiJEkWBvm2UUBLJjqcsBo5sn2Mll
	 PxQFClzshjdBRoqmb7aoHqyvyVE9+dCRJCV7w9cFc+nrkPuZvLKW36CnsvIw4i6brSBLf
	 zlA2H2YKffaVuW6HyEGab8vRYXKhVxMdQVP6JVhu/1BWDYD4zWuxNwdqtrhJ4kUWc3BbO
	 z2lIZR25ghj+5x8bN4x21RsuYF/VbMWQhcfIRGpTrGD5Bmba0n+eofHUOgPa/BGOwTh47
	 9Wy2RlLs52mNS2S+n/7Mj8MVkEEi8j4MyQzXX3nPKZDYHpQY+FJ00/Kby3DK31hFHxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136679;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=rDMeNk4DG89e7O0IHy3Xp6HuoNR3SKbddXa/bZjs17s=;
	b=M8dbwdphhIg6RyZhgn/uGjCJZ9Iy9McLdrIc9U0IdTLA21Lf/+veD1aBILZn+UPvYpTV
	 3e5ntqlNo0DgUUzSciL8vXNlin23ROC01u29h/wHYts/c+nAK4VSgfR+SI0c3URuRBcUu
	 iNfIkxjtZev0aDbloRbzP5733QG7CdMwMhzf8KFVhhUFSYpQ4QG667aOobNfbnhtjqis1
	 Cbvhd75Q/hUQdAfO4D2ARYnYhIJp1qcNkf+S5ShMyhZVRllSZwmz0jpcxxBwfiJwWy2dl
	 tq9YX0KwtRtqW8deby962m0vmglheVxlkCiMXei0zD1+ddeYoege0ZwXuINT/QJLW2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcKudH5F;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796136679;
	bh=rDMeNk4DG89e7O0IHy3Xp6HuoNR3SKbddXa/bZjs17s=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=A2E3pn5X+CkR15ck20pgOWeWnKx5/zUoALqvaAsCnasJ4pnnSJmMz+C3c6HEChOb4
	 1mjfJYscn7PY0wWvMZMeac0rAYIDaGEVd1OVDaAMK7Q+r2sdsD9qcezzdvSjTynG9f
	 BRKEe3ey66ZvzKvucJ6QeJpopXCYcxTKYQ4p852nQfL99ctGtHgyqVNgm/RvU/tEK4
	 zOTNb7bpm9yCoAIwAu86hsLiqxvT8gB519Urt68c8G1lNXKGOBe4lwXtrNFrDlE7KG
	 6dEFXvQEP+sYjiBFgGQii4MuJKDh+JXJntp5BO20Ay1izCzAzx9/S/vhdo5rmUnk1X
	 Ls52AmvNSW7RA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF86E81126;
	Tue,  1 Dec 2026 14:51:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A5F2CD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 97C848110E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TTdzSzNbdN_1 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:51:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7DDC281115
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12d; helo=mail-lf1-x12d.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LcKudH5F
Received: from mail-lf1-x12d.google.com (mail-lf1-x12d.google.com
 [IPv6:2a00:1450:4864:20::12d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7DDC281115
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:15 +0000 (UTC)
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-5bfbc67991cso8243106e87.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136674; x=1796741474; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S3F7/Zc0JQITvJWIG3xWacasClUsS4hC9UMLcCZcJyQ=;
 b=LcKudH5FuO6AlT7bmfbcEsru2UrMwQ+sPrlB9LRz/8rZIEEDyH1uVP53m4v4AADCAz
 lIjx1T/MTRReo7zWr6CLMrTZc6PjxQ440njJXYutjUzIbRsXF++s+5pZbWnRxp4z5VoX
 N0okmktJ0xrndznDelAETTFCecUIC2h1dlVwn9eYBfho9vDwumi2gobf+tM4PWqFHDJu
 ylcj0AbfMZam4ozAUkI9UDOxMXqDlt5oIs4Xa50juDehMzUB1V6dwM7XL1wOxOkcK57P
 DRf7WDSkj8K8pukYcXL4aPWAMQX4EeU3gK1cPu6ydUMoCW88YsW4RCXyAd0qoJUEi5Ic
 rRgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136674; x=1796741474;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S3F7/Zc0JQITvJWIG3xWacasClUsS4hC9UMLcCZcJyQ=;
 b=L8ju4D2btbT2eOuPAPVGStFTMYPupjrfG9msJxBGuckOLW/hrefN+dp34QHz+R5Q9G
 kOgPPVT9S9B56r1O31WLKFddz3yVkEBbvB15Hkzt1b/5K+rCTKjGEZ3aSMIjsd7uhgMd
 PT5/qDjjfh5ifdv9SqIUTTyrmv88r1lMT9erCENkzQp7LHyaN9ioRM7hdUbow75U08Uy
 o1NPLWf0jfBCDyF+RywM5DLTjHw7/AZIaXKW1GTL1Td2io7QK10TffCPdkheeX6BZcCN
 isPB0vgU2E+V5GT5WU8/CnMrtUBPnU9Ei33MCdzNrAd3D7FuDLVetuEn+YS0HckuctJP
 aJPg==
X-Gm-Message-State: APuU4Z/GCGiXR9SqQ0gkSJ1qGq33HqF+tUb+L1sMWz68oFdcLTI8Y/VN
 mr20rUOB4VoWugtR+3m/BGEXTCqCPUZ0scn8wUZ4rUDu//PcxOdxlitAeSB17A==
X-Gm-Gg: AZFdTZc45MocbHsx/+GfYDz4t/5KhEe+GA+c5aOTYzB+oVqhfLlD0V89Snl5pyDubcF
 lLAkzEoSenmQ0e03PFNHGxQ38Ga+ITTAFu/toMEPDWvq3es94LrhxK+7IC6p3h10HGwnjfg1h9v
 3hbIe7M/9tFrnr1ba47YhrSRa1X2kBCJwhOOFXoFl7AKIaE3cxvJS2cc986IUpJseBpDofLCAP+
 wirLLnnvm7albZoFOCEre+8ZQ/JYjUnLNE5AtmCBBLmK7zerQju3jGkBBHIbuKB24qGVn5QxSy1
 f4F0Sr5y/YlVQ6kd2AOG1PNQvv+tQjOd3tj/RLMqzr8SjJu1EecTK+N9Sp/amAe4qLknJNY5iff
 uJU/2SzqyNJeTpl8OTXPBldcBg7BS1bXCTwT4QH6AC6QHfPaFXdZsmdFHPnu3L76cVfVh0wOZBo
 KoG1GlO1k7B+JOhwnMv/qiNrmi7dLGwlWdwX0Z8x7+7Bagi8Qu8ntK89P4guRGLnFf2Uzz/Whbu
 HxhJVc0LeXviay8QXGalhauw/OBEdAa2FExmbNxz162o4AV8zyFCwizd/8hEW2qdwNn4TmLfNyb
 t8uqiNwDZ4c0hNFdzrB66BSbFtBlvSnWx9RG4tK9n6X3/0kGCJntu7fI0zjqtmYpA3hngzuJ2E/
 GEk6nUGtQTlLYiibh3xLIxNqtJ8nc5dK8BDQP8Mrz3PukkuMsSuf4eQZNh4NoxfuOfLh6Fsj/c7
 K3jyyJpEVRdWD7ZstaMl98zHZBjQ32UxGWsTDmrzKYve6LnGWuLUt0leEQSs46s6RMA8nd
X-Received: by 2002:a05:6512:b9d:b0:5c1:5975:a6d0 with SMTP id
 2adb3069b0e04-5c1bc813d73mr10489117e87.49.1796136673663; 
 Tue, 01 Dec 2026 06:51:13 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff86c4sm8908148e87.22.2026.12.01.06.51.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:51:12 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:50:51 +0100
Message-ID: <20261201145058.610486-6-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201145058.610486-1-roykollensvendsen@gmail.com>
References: <20261201145058.610486-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v5 5/6] package/qt6/qt6opcua: add host
 dependencies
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

The host variant of qt6opcua has no declared dependencies, so
host-qt6base is not built first and the configure falls back to the
system Qt installation (if any), failing with a version mismatch:
  Could not find a configuration file for package "Qt6" that is
  compatible with requested version "6.12.1".
  The following configuration files were considered but not accepted:
    /usr/lib/cmake/Qt6/Qt6Config.cmake, version: 6.11.2
Declare the host dependency, like the other qt6 packages do.
The host build has been broken since the package was added (7d9ada3c7c).

Fixes: 7d9ada3c7cd8fb30fa1f98fb464421bce7d082eb ("package/qt6/qt6opcua: new package")

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

---
Changes v2 -> v3:
  - add a Fixes: tag pointing to the introducing commit (suggested by Thomas Petazzoni)
---
 package/qt6/qt6opcua/qt6opcua.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/qt6/qt6opcua/qt6opcua.mk b/package/qt6/qt6opcua/qt6opcua.mk
index 28771ba8a5..714e50c0b6 100644
--- a/package/qt6/qt6opcua/qt6opcua.mk
+++ b/package/qt6/qt6opcua/qt6opcua.mk
@@ -36,5 +36,8 @@ ifeq ($(BR2_PACKAGE_OPENSSL),y)
 QT6OPCUA_DEPENDENCIES += openssl
 endif
 
+HOST_QT6OPCUA_DEPENDENCIES = \
+	host-qt6base
+
 $(eval $(cmake-package))
 $(eval $(host-cmake-package))
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
