Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CAB606A322
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=padVHTEK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIrqlb4P
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2B54F81118;
	Tue,  1 Dec 2026 14:51:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EM46AZKOS2_h; Tue,  1 Dec 2026 14:51:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4C0BD8110E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136676;
	b=LdQ+kM/G5KjpORjdVC8bKtxn+BzIoWC7/C/9aAo9zzneuyUCe9yn92ppEmjUvLnoYdix
	 /RTGDFqJOSTv+RfyQfRTQEaYT7jfeaJSjT3JQpM0VfaIZwh3UFawd3WQhnKetDuwJsmXM
	 WnjSalckIaiExrgGWrNUEQ2ES6GpQL1qhWWtfz19z2HETtbEX6M31gtVBb+JyMyNuu7mq
	 vHL1KRc1cxrxXp76ayktAhcBe6A9rJ6+H38J6HIqxprukazjyN9WcFlnMLAVH1eFtLQOY
	 Sdbl/xfYy7zuc6mSaXNhL84zCBO5mCDn73Nhy3bBn+imH/13DuveFh3ZyM0MuFLT1eQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136676;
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
	b=b8cm3X8DDYOAehpXAVj1V1DO2SY5g/F/htfHrrP/j5JUVNW0/NWDkEEgxyKKgNNrSvH/
	 ZXdmD6CZVUXAaW+qjS9OkyktlqP4jsrK4cyoLcN2qhAUn3MuKSzE+HgJdD3LTJba/qakA
	 hT3Tt9FaFCYdmTqrL3i4ynmaAV/MoVCt9BCERr4i6BbOOAIyK39lJywGesadB9r97ltUu
	 HwRkGWWlVJNcx0t25GlPO7hfZclwlBCgUulVygQ+GijNid1NImKKSkmDFXmI5TN8+0S33
	 ZqzQpmLbyFUfsGQP9KB0eUX/AITmM/li/jKyONb+vhaN6ep/JPKygV+jZvEbjfmZbhQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796136676;
	bh=CyVYQXytbahSiiF8bVKKtCUwg87lSaqsCtGkILGhBrU=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=padVHTEKHStCQ39scgFUBDLCQmluZuvYzgPvt4269M7Ey6snC57bcKHmjs40WiolL
	 V0xGKhNo5akRISOtJWjP8nniUncEPr0M35vf/DYKcTZAXIQFFIJomET5GrYRc2r9OT
	 DvgR2dC7w8EFvPuAUAPb/jXKyVwzDgIuordU3QvoGJfGnLSLRIf67oL0XyVMytr8LZ
	 prDnmKZ/W/iJHUXEELuR1F58AKtXu8nIGPjGRZn0CjHoGWMzK4sc1YIjlP01zYLSgo
	 WVTM4NG30KcCVKviyZrtjfCfM6mxtRqc5PDFuAWiq8R089CzrSbJa8dil1aE+Qe1QK
	 WZ8Z1FDBCLEuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C0BD8110E;
	Tue,  1 Dec 2026 14:51:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A0FFD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 401D740211
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id emEpp75q0fNW for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:51:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 581CC40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12c; helo=mail-lf1-x12c.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rIrqlb4P
Received: from mail-lf1-x12c.google.com (mail-lf1-x12c.google.com
 [IPv6:2a00:1450:4864:20::12c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 581CC40079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:13 +0000 (UTC)
Received: by mail-lf1-x12c.google.com with SMTP id
 2adb3069b0e04-5c14a204305so7971584e87.3
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136671; x=1796741471; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7td+Lo+M55WbM0NGoK/GJdUneS0kKxfaiwnUrctvhnA=;
 b=rIrqlb4PbLM3Pj+fFsKNIbR9dYaPhbSovNcv7QA8lwH0ToKP3moEqE+auYTz9eA8eB
 Bx38QwsyWZj4doTtXeyX9AE4cE4mmtDoJW89IqaC1ybHRP5qPoxI+mlw+plkXZRuagKk
 fglxfANxu5ZbUzymmFJFHc1LJW7kLxq9TkwnKCBuzmF/qWvbLQFcBiTIUVGWoBdT9gNz
 fBxB5xkLAyP52T04WRCh6NmAyzUxs6R7Rg6vx/+eGHqUJ+p44wPag39Us4Eo+Kd1vyiU
 yPLZndfECtuok0ejqexY8wxrn84Dxzh5uaASyr915unS5m7PSUbEZsb067vZ63M8b4TO
 BBTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136671; x=1796741471;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7td+Lo+M55WbM0NGoK/GJdUneS0kKxfaiwnUrctvhnA=;
 b=COEqbvAJ/R80z+j70fhgJFqeibD6s3a2c/CMtKUmGI3bMdUNRBGrnajb28uVyJPhTQ
 F3+UuFJI+KrGMrZqUXZBJJ9m1bjf6KYn02UVZzVf6TZx7tSnmDpUye3Ro1geOql+tt8/
 j5+JpjeJ5sdqmaILB0bzdSp6pfzklXxIVYyZlHAPKcSdo9d5dFDJAhj6rZtJWSUJyYSx
 u5p2UY6fr2rdXLf5ygZVjEC7aD+6enyZq+kLvqBfACvcMviNrAxXb8Nai7Bnv5xW9gAT
 cGfVbySbT2nPZiQQqiO+LnvBN0m0jZ/8TEzde5N1ZFKZxmylBUzRMcQTyCCYoeWh+PqL
 MnRA==
X-Gm-Message-State: APuU4Z/D7VcsdtO6oYpGKUkQi6oslEq6uAYudveSlrU6EBexfj+1Ad2g
 R+vHOXM6FROlt7Aja8ekpeAYmyTz/c0s0Y+CP7XL93RRwrOsJHpBIvRzfK8v/g==
X-Gm-Gg: AZFdTZfHHdIaxY9I+2PagIjJUNXNkQFC+wuMWZ4JtvkFBYYVRMjuwNEmGlYFEC5RxL2
 vTDawpcHRxl88tdrZjU1hqlqdL6HLogv1Mu/4rtnFI28ncMn2r+ZdedUTekiXX9T5TUf3NLNRQ7
 8ZjcsKCkuG3Jo8yoqP9Yns5mHoW/KKCLXHV2Q37ho/MTlYIi9s16pQ7ggREVG+BvqeMs8YihWGn
 sBAACDAs7SV8Qt34FLtE8ddKYVNn/C4qnZrTj4jBZQ0iBsgM4ZKU3N+YPAUN1mUhvSoXn/the4B
 AtyPeQX0X9W6cMfPtY0eiYpAWcs7Z1pOoF07qnryAphU6om3CFfdA+p9xlvch/hI3UgthktdEkl
 mggtBHNGEieknSnFD8V2CVWFvfsNOuJN5HSfpvF0+b9YTjo9gqNdU5zfXXWMCUsJJGAq60z2Jbr
 L7mZ0OX5FBmEjvguMqBjBU5ZkW/ds2eZ/nawIovI3IPtOBR2JLYHk5wfCfH5faf0OI3esMSAVT1
 nDoyOyo4IkJN5gy9sfM3nTs4bXUShoz2vYdDmwjlEZ5egaUET0bAoGF3/WKlqa/QnYrN5KxfEhz
 dDTNPnZBip2rDdeEOx8uq3d3cxNBdRHqjy3cN5UF2/shhFBj84cleiYkGyKV/hP8pgEzXArwFbI
 TVXf/j7CWMpECkGs5e80ZvfFeqAgtdkUutaD3LEN4M7Xh8chyI9Qc33DHlTRIY68QttqjoNEiMm
 F7hNEXt7lc3SjdiCojsEeF/1ThjUriJ9IZqp3vR9HDijpvcyQ=
X-Received: by 2002:a05:6512:3d0f:b0:5c0:4cb:2415 with SMTP id
 2adb3069b0e04-5c1bc7c9a8bmr10738477e87.28.1796136670934; 
 Tue, 01 Dec 2026 06:51:10 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff86c4sm8908148e87.22.2026.12.01.06.51.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:51:09 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:50:50 +0100
Message-ID: <20261201145058.610486-5-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201145058.610486-1-roykollensvendsen@gmail.com>
References: <20261201145058.610486-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v5 4/6] package/qt6/qt6quick3d: select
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
