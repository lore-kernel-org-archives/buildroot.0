Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9158606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KlOAmDoB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgoPtWs9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5E9D60826;
	Tue,  1 Dec 2026 13:07:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V82ZhXOZ4cJL; Tue,  1 Dec 2026 13:07:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 41E8A608F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130462;
	b=L91Kk6B78BYMaN7tdsj/aLZSEb1UC6nknLH/bOeXMLSTvG+JMnMhbsPhTPQ2EoPuau4Q
	 2+8SzTu4+7mr2G0AbmoPuLEoeat8YH58ZelbwYZO6uHpKag1yOgbcs3Ri8VpqPirbTGVS
	 9DietdvC002CIidu9CZe/H1BouxARwadbnDWRJOAZ2AlhT5Zh/NuDPHSNitUl0mPKjGTE
	 WTiCF4MBb1aKaWtXaGf5VyovGXFBjjcS/1U035Aap36rmyrKboWtsEhd/h4gQDzNVScmn
	 ygUifO71voBxl4EHPEF0znrD5FLymo5gN63bJ60nyR8DUERrqOQG17D+yskQSdZ6w/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130462;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=rfdPGsFhGc7x2NrKNT/B8U4WCny35HuiOsm0+MqYxcY=;
	b=tNdyzsDaiwq5SDL/la/aOP4mBzZQVncHqrXE7S981SO1l3D1Wq9oVJtEyucVTKrDr62v
	 BHlAYvKZCD+Pwfl8KvWNeNg1VXFOoGpZlNXGTBUyqQD1dqiehhJFI1r2Sm57VdwiZuRMZ
	 z/Im6A6Ln1vfl32qe8qfoclJe2kGtcRqPVPDi88jc2i1wZgo99SFwf0QEnoNuCW4Qsyeh
	 gTj6OLfDiI61OngwcJlqjzgO0Mdx5RerGB6jvbcOB0AM93Thm6alrH9YuxD/3ieE8Ysus
	 CHezCAsI06+9SwD14k39Y+W5P0dYpVFjB1hWDY/k4hDIU5yT4sMFdAYvywSBj/DlDlA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796130462;
	bh=rfdPGsFhGc7x2NrKNT/B8U4WCny35HuiOsm0+MqYxcY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=KlOAmDoBlWPLl75zbPTRzQ6mZA916Uhnm7uNmYh6aIZ1bB+QQxRn5yMIiLtwCIoal
	 PFaOVFbYuiX+3I4/wfqRxJpBMTi1UaisxQLsXYdjCz1QWIJCDYQNXTEOB3RV+//SKJ
	 Ugt8hqCcUBWIkl612wunLq3snQCHOCArA2com5X9pBBvaWFyVsC6f0p7b/gCr5zAmN
	 wzgWj9MJ6tuPxS2G593wpdmWUxll0YorigPV9Yw8/h/Z0yOkBw5xg0dTM8f4EjwKey
	 tH9kh5qieq4mlsiHyob1mMfO9J0CjdnRWi4IcndYLfhLVr97eN81jeNAUuN3y7xfts
	 ZfCh1GDqGSMaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 41E8A608F3;
	Tue,  1 Dec 2026 13:07:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 77D4BD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 687F080FB7
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zjxiKzk2CDYd for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:07:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D5A2781005
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::232; helo=mail-lj1-x232.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FgoPtWs9
Received: from mail-lj1-x232.google.com (mail-lj1-x232.google.com
 [IPv6:2a00:1450:4864:20::232])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D5A2781005
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:39 +0000 (UTC)
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3acd239776cso102294561fa.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 05:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130457; x=1796735257; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kuybnNsaEQTQvBmfKghhkzMZ/gBXBwr0TJ3PRq0mXLw=;
 b=FgoPtWs9iJ835wBZCxriIfjBKbHgetxwAG1SFrTBqq3VtLgZvnw2fgloxQa7A9JQKT
 5ZUyL9H5Su8pXbl6jtQ3uzPemlcdpv15/jLc8vLEd0WTBCqc6chGxrT536jo0isTWthD
 Zp1ruL8Q1hyDXvxbq8ZkD0a8kdCDRkQh+dDzcngMdTIvK8syt9VgGhLxmR6GCtHB8xdl
 8GqCSoHaJXRyplVrTJresScquUPigsIk6nSxAOcdFJLppQTpxQuQMMELnUhOTXFLfedi
 S4dJcBMlsWYVpmFeP+TJmiyIajuZ5IWaMdMLDwvBffE+d2CNPC9F5xMAsYsVDtG2gLYs
 baug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130457; x=1796735257;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kuybnNsaEQTQvBmfKghhkzMZ/gBXBwr0TJ3PRq0mXLw=;
 b=eC4vy/RpN/5cGKCg3Nc7PlS5L9FLom2+J+7gZhrr7zW+Nja0gpd49AsnbUNDdIzcQD
 bhU4H9J3SwB5uHL+7ZYVleEmBOui4McISWI34rmZsc3Ehz3kF0VptRZb04JkgodyyK3z
 Zxqs8PWge2Lzndt9BHrylqHB+CWUYt/PCCm8tbC578fnGH3sW/SG+jhoHxmA6ecd690a
 Rdq2mMl2QVjnPucNyaliYkZKJb4Eb3xW5GwZyE6GV9iDqOJsDyVQsVIRpTqPJ/x+ICa+
 kp1uSreF477wuXmpUosIP2Uq3FoH0HgjGEfIg2KrqdjoqApQmxBasWBZ9nN/wkJnNLID
 3ohw==
X-Gm-Message-State: APuU4Z85Ss6lWFzQGetaFje5X+Gwqf2ixpwvHOcBtfBNWGMSFsES28W+
 vSin0qVtM2GNbcYjyeV6nd/tqrnjgpyZWJAAHL1VagH8p7MzI4FogCUEpy1jSA==
X-Gm-Gg: AZFdTZel6pUJZCrXyI/chkIy/ksAn5aocZuLBHgqRjZ/RGNv2QaJ0TXZ+XN9j9wmQoJ
 PTtCBXBdc3J/86oSWH3FfJhYXL8/gxRFwtBVDrnQVOQ4B3vyDZ7nea+T2TxvJpAssKX/Tu+1tsO
 Y6Mjvbg0CMnDtZTheqEablcz/LhyU7OvRVI0S5XCfvAr7FLfu0aqLFTuPhNbdK5dyxUVNo4G8NN
 XytjJToVRuTeT3/OgBALr+ZEZdDLpqmkINZvtbW6kfaoKSF3JZWhSrg95kYb6P12bad87z+74mO
 Au+hwawJOgB7v5vXEqca/p9je6LBtFeoD+uENl7P/5tlgHz0ZkR56D6CKMiCyhO/6rLMse1GnBM
 Y0s1VUA6NFAaua+s7NNhD8fpH/E1xudm0LX5FyM1PS+/9GayQcN8tjZTbBOQw+2kBaBEl7FQmlB
 +gQtI1N89tqmTOTjBbeRFSlILZ+snR/+FvKH+Nkfa7aYsZQ4fGXuEHxrccLhBSkPm2jgl+Y33Ng
 GlW+y+Sjkr9/Gvefr5ugLsy/NNrJSJQKnwDS3TdNeSo9ZU5/J+xRZrOEESuLtPhSiH8gO/+GBL0
 Rnhh8o+l70GeBxfhE4NmHd2kUbJkAfyeEucBDCEFXooU37kAP+H11NXzeJHYw5fL33puSe+G3do
 JF5KoxbBxVt/WZcD68AasXNl231R8fJFIv5QrhbhRiOnmWFNcdljCk4srfPsyfpYFwy1v9NQ2Um
 nu6PdySZtJAPzUh92OwGr/Pl8Epnjk6PTPaCaHhjjJhlqd3r8=
X-Received: by 2002:a2e:b8c3:0:b0:3ab:23f5:e139 with SMTP id
 38308e7fff4ca-3ae7f8d4888mr115550841fa.3.1796130456887; 
 Tue, 01 Dec 2026 05:07:36 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae80572914sm86923721fa.39.2026.12.01.05.07.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:07:36 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 14:07:14 +0100
Message-ID: <20261201130725.346386-5-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201130725.346386-1-roykollensvendsen@gmail.com>
References: <20261201130725.346386-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 4/8] package/qt6/qt6quick3d: fix host build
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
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
