Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68506606A33F
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H//u/19D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjGsGWO/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F09981091;
	Tue,  1 Dec 2026 14:29:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cM59rBDbztbo; Tue,  1 Dec 2026 14:29:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 78B58810D2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135377;
	b=GNW3nvJ1YB4OnNWFhdIQ707f2bVJ5VJm0kBWZ/VUT/Y7hvJ4yTCy6EESe3IJz/CLYT02
	 A6/J6oisgZatdQIpgEb4rfJgS83nqUxXBrgpqt3n0DYmjRaPra61OND2ov0UapcfeXFy5
	 fDqfnHGUJWl3caHLjEJgXqeHD7jriA/cOfXHWe2hrWql5W2gtuIYMNuxqRnyo7DqO7iew
	 qyQsuJ7pNkqfOOnp63hrlgQid6Pl4kWWToxnPAuzfmQVVykHWiNmjMP51Nkqn4bhJyLmH
	 5UqiBdUCINqr/7Bl0Q4pFCfeV3qSnPRheYwTC2BL8Elv8fbp/47Jy/QOi45wfqw3aPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135377;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CyVYQXytbahSiiF8bVKKtCUwg87lSaqsCtGkILGhBrU=;
	b=IEWswNsgI3KDDRj2LDkHEXoDDLkRLQtMfWcCVmMdnS0bHJr+GSRYH3BZkcqLG+aa4ezC
	 5apKYcE5DLnlTkeWu9Sx9qypIGrU+VIT9FaT1fNLyDyqy/zXbDWLbh3rInp6E+tCn2Ig2
	 1pFhhlgIa79xcMkh9sJdM7CUCzq5ZcfxGCifsuEGaQxltESTl1nnbznAox3Se3Ew8fS5G
	 1eX1bQNliTEVIT4gTm3Bmgx+bSHIouoU2CnQCStEte/NWe8L76DPx2BvhGhepcmxgYCkA
	 O40Bn9I9OxMoANTevnEUILfnLfsny87LcGjPJWlZ5qlWI6SwyJBX3KABMs+0EdZLFJw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zjGsGWO/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796135377;
	bh=CyVYQXytbahSiiF8bVKKtCUwg87lSaqsCtGkILGhBrU=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=H//u/19DjJVnntl095pcXL7+bVH3xepDkYGzu3UzfMAPcSF3Hf4t2SsfL6fgux+n3
	 yq2cPpTF1LvSx01wUEVDZ8ayI9ej1rT240Iu5x1DE13j/DV+6VGHFPGcD6qRU3lAUy
	 xoxQKNudj1/NTDeadVC6lfpy6rGf6n+Jjy4uUusFxcv5SwRs/+hVKmRkCm6frMP8RJ
	 bEyGK2zmSAMntMyBa+2rUnf0t/JX2mBNGynjDlhzcwprncK7N4N8+OTA6B1ezCV7y8
	 Kb47pi3yVeZYHM3kbrewBvbyVIxQ+SStB++ETWIVr0+SyBOkGuxKszI5q4595aarbH
	 ptKtEgyxrGe0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78B58810D2;
	Tue,  1 Dec 2026 14:29:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E7B949E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 21609810BA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SiFZH2aMrMlK for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:29:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4127C810D2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12f; helo=mail-lf1-x12f.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zjGsGWO/
Received: from mail-lf1-x12f.google.com (mail-lf1-x12f.google.com
 [IPv6:2a00:1450:4864:20::12f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4127C810D2
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:30 +0000 (UTC)
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-5c10dc41270so12261288e87.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796135369; x=1796740169; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7td+Lo+M55WbM0NGoK/GJdUneS0kKxfaiwnUrctvhnA=;
 b=zjGsGWO/EkwxC5faWw2Cb6FJJ7Xwgx7mNkOMgxXLG0PTDVs+aMoNQLviARDz8IgQHW
 2Z2TyW3DX8cX3W6AAhw+gvoRhsgsJ2/ugH152tInI3NNA8ty+aIm7hgkzV2IUQNXRpPz
 YCiUWuk99+G4MbMTBcFjZowuXQUNfavCkcDeVw5p+6tjs4VfmN+lLEAHtpUK7tGnxMKY
 MnV9eXLnecXP9+ZxYN6AOEwFGg/Zl85TS6LFFN+jMbbEMfOjGr5kIPLGZhl1HIgWENCM
 7g5IOGGu5ij8yitC7BJEj+PM37GhU6676ZiWGgISBw+IIR1KiPtGKsR69++4ll9SOFbF
 FHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135369; x=1796740169;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7td+Lo+M55WbM0NGoK/GJdUneS0kKxfaiwnUrctvhnA=;
 b=BrX5UBWqjVfJwblzSyM3WE8fawQmprGPLwzo+yqn93qY6Jhe0V6Zg2ECdTsspACkx0
 0u1rsJ/e/6JxGfDJB2XDl/hdnwWukYOM+Ii8wYdUMQRvI75UbcYQxQds6Ig441t+bUSt
 PmCHvRwWTh/u/XDWszae96qYEze3u4IkehFJAc7ppL3f7KMUicR47E5R5kdeZfYHeWbp
 52481MAYlK/MAF3210RujziActAV+9I37cQSNGDvAgpKxe0nDxFa3CJGBUx0WtuPfDOh
 SLQGTQEywoX0VwRu3sayTC76cWH6rm7TrJBfmicZX6EwYvsPVEycpCZKMLECMtNS2hNs
 03hg==
X-Gm-Message-State: APuU4Z/qavWhUCX7WvH3rGv9oGb4YIS/u+C6Em+g9Uuui2wqTacWiqDu
 o+R/E/D/HPbxLuyFrPaYFbt4mIc+qkqe8uZ2cB6dA8jW7Jy1CWFfNai+vzY5kA==
X-Gm-Gg: AZFdTZfPcsiEY6W0QPCcB3oAEjF8SdA9F8XwjywFaepPp9K85w0xafLJWApHe5ArS/E
 qoQrp9aKvWJEkCNduceeBNZHSZaqm7Z9e4jGBxs42HMcKaPwfxAfqgUblQXtLNcLbj9lm+3Mtbd
 CtkAOYIft+lJOMVd/+AzyuA8Actrf/y9x159Sd9b+27yyi+v9W+tNwcu0RDT8QQX76MEdykNZe/
 jDkW6WrgDEJej1QV0SF9gIg8sKB4y6uqUi5Bbn1hkeLyXBW1b+eyeCd0Ap/SORQJEGTh+bw+ptD
 ydzz0W6aZV5gq/caBYCYf7EwW6RGbsNX2JnGosz4hBrwHmGG7dsUhwrvGAzMCsriR0xp5f9v2AA
 gMTUwJ4f3RxdENhEY61R4sqdOFDJCml0PfuN48GRavu4Rj1+AZLcMeQcO6bjrxPqtdkqK+Bbm1q
 0FyfvVC/a1u3Hojo6JSDbDkMkqPaakI8mzo5Ak1DHaso7NdOBKmb8cZeD5Lh82idu1sIl9hzymL
 eqbd74VhcGX0dUoOm0ihhNZTYDvhHVn7FvUlKT0YQlOLo+5RQBHGkErjHl6fRfcbq5cBN6wx/bQ
 IuUAwIdpLw+f2bZs1KYfL1Qt3D93fYkI6se+JyCmB1WcboN2kQc8fvzGx8ILq8YiW/HIlDyJApO
 mzT7m5Z0MZy9UNOMs+8CGu2ADHQdF2nWVKpnApDPuNiyj+TvXI7FssQZlDoKeWmvAz9dyv4h1FF
 Eay/SOa/XL3+QHLC7Tga03PLnOQzn0S39fRYor/mhuDwdYPJM=
X-Received: by 2002:a05:6512:3f23:b0:5c1:528e:1a9c with SMTP id
 2adb3069b0e04-5c1bc8194f1mr11514969e87.52.1796135368677; 
 Tue, 01 Dec 2026 06:29:28 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd07b242sm8858630e87.79.2026.12.01.06.29.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:29:27 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:29:05 +0100
Message-ID: <20261201142915.577012-5-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201142915.577012-1-roykollensvendsen@gmail.com>
References: <20261201142915.577012-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 4/7] package/qt6/qt6quick3d: select
 qt6base-concurrent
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

qt6quick3d links Qt::Concurrent in its Quick3DRuntimeRender module, but
BR2_PACKAGE_QT6BASE_CONCURRENT was not selected for the target; only
the host variant was. A configuration with qt6quick3d enabled and
qt6base built without the concurrent module fails at configure time:
  Failed to find required Qt component "Concurrent".
Select the target concurrent module as well.
The missing concurrent select exists since the package was added (36925cb53d).

Fixes: 36925cb53d9e13d63089c84cc027b08c79a1f8e9 ("package/qt6/qt6quick3d: new package")

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

---
Changes v2 -> v3:
  - add a Fixes: tag pointing to the introducing commit (suggested by Thomas Petazzoni)
---
 package/qt6/qt6quick3d/Config.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/qt6/qt6quick3d/Config.in b/package/qt6/qt6quick3d/Config.in
index 3ec267734f..7ba07f0c54 100644
--- a/package/qt6/qt6quick3d/Config.in
+++ b/package/qt6/qt6quick3d/Config.in
@@ -3,6 +3,7 @@ config BR2_PACKAGE_QT6QUICK3D
 	select BR2_PACKAGE_HOST_QT6BASE_CONCURRENT # Host Quick3DRuntimeRender
 	select BR2_PACKAGE_HOST_QT6BASE_GUI
 	select BR2_PACKAGE_HOST_QT6BASE_WIDGETS
+	select BR2_PACKAGE_QT6BASE_CONCURRENT # Quick3DRuntimeRender
 	select BR2_PACKAGE_QT6DECLARATIVE
 	select BR2_PACKAGE_QT6DECLARATIVE_QUICK
 	help
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
