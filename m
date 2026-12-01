Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF11606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ytf4KKBd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8yn6frH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0566280BCD;
	Tue,  1 Dec 2026 14:14:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WdEtykKsh-An; Tue,  1 Dec 2026 14:14:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3BA0380C4E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796134441;
	b=SaeGXdrik8Z/iST/bITqFiyFFKbqbHoaQNPkvL8VBkh8k4i95a9BGeTGX8yuxZG7sfv+
	 7veP1sfzO6pc31KsY03IRcUwNBbcV7DbjSIGNH4augqEWMixvfA9aH/Pp/Q7Mqy7Ihnis
	 xb6/QZy5fPFUpptekicEUMCnqXF3UCku8rVee9kCPFxT0//OPZaD4/O/QaZ84t/xvBt/L
	 hQ2x61KpsMtkixvtOGwbDEoRliZfTsT/DSt9TKUynJ3DeQfeG6rZoFNjZZPy7llML5Y6M
	 xz69YPmRexc7X91wHFcOHQAt1tOmXmGAdDIBjMuheO6XQrIsRgxQ/vYqrCOJiiSRNDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134441;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=DtDWUgYFKHVB8raq+KWTagLwzrk+xvjDjxsODjaoc/Y=;
	b=D9TWXuj4LJQaMv7BliWfcT9Dbv9Pm5WaQQY2W3TxuiDsYN6RAqgB4FMsr7XsuuO0B/n0
	 qKVvSWyqEiUy9QmLimBruOXl0BBm+TCeIX3+uV3EhGW5OWiP/X0GJmoY0pWRidFDpmEfI
	 SAS/dP2W+twe6oI4rs9MZ8keC8AjiddcAjD/QYRh2FjYMAbO8CoAbwhOBmVRnxIe/FAM/
	 SKGEvs6SfkqGT5ZNiW1hkrEhpZ0O62GV201v63mcrU0RgEENbPxJdTUxLxEZYkzHc4MrY
	 fxCI09+H/Xb5bmNH9+8ATQqvLp0jji5YjuuOwGFzcvUU7kQhT0g/b5EhDGDEOu1cSOA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8yn6frH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796134441;
	bh=DtDWUgYFKHVB8raq+KWTagLwzrk+xvjDjxsODjaoc/Y=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Ytf4KKBdTAzD6OWSlBUzOHWoqDhZ6gVpfxpYnsa4ZrormfDn0dGwEDFWA142j9rBA
	 giHtMm5YrlNVs7/USX2mCPG3MZcVSw8/2m94X3cYBKv/3j5ajqkdnSin3fNMkEgN8Z
	 a4DHYmb+PeEz9A+ui3cGPrhIt3xIAbmVhCqTePX/j3n6sNeouTs1zTJRPiqgABM/K6
	 wLLOIGKGAMjADjutwNzyb6SbQvqDRvm6gqFSmUXIgk+z564ipaBx7GRl1qVAEAoYsv
	 amlOuLWJaUySpmCY0E3JE0ZzIoEITcmXRjHQj4L5HmpcATk5aqyL8r1uhuuK+Mb1Uc
	 bKGyXTWErA1CQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3BA0380C4E;
	Tue,  1 Dec 2026 14:14:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B5B592BD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:13:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9C3C280C4E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:13:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FkaNkQ1Uskul for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:13:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A769980BCD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::236"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::236; helo=mail-lj1-x236.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=z8yn6frH
Received: from mail-lj1-x236.google.com (mail-lj1-x236.google.com
 [IPv6:2a00:1450:4864:20::236])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A769980BCD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:13:56 +0000 (UTC)
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-3adfed9a887so109042141fa.3
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134434; x=1796739234; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V7rJK+IuKVeBtYY5XUp7X+U7W2XcTHTwSHugl9Uayag=;
 b=z8yn6frHkSM+V32HOucp0CgqA8Paf0Zuys9iKpMRnneu4IePY5eXs0Wo1dfWVQ9pNq
 6ns+pnGVf8dQud0QGMbuJlsJiZv/ZpfFFkZdRDn2uhwp82CGfmvA9WBXGyX6+UeQ3xT8
 MmnsBWi02gph5l6nMxG7h306RW+PLGENcjMYVs+Cs23SD+anZYYIml9ArAAmt7jI4Fan
 R00nUAxBM2LRTOLXMQ9kGK+5o6XG5hc7pBxX1qv4roP/lhUxszpzAB2OLKlVgrTjdF8X
 Ib3Lkpfo7EmCLazfIrYajnT95thskTRhbwi8t/Jw7tpXbdzv63TbtWt9Eemgg9UbpuCH
 u+Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134434; x=1796739234;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V7rJK+IuKVeBtYY5XUp7X+U7W2XcTHTwSHugl9Uayag=;
 b=jFZksATGIHIU2cj+Ixj8JcQZge0hKMRVGyMXhtkM72IcAw+X3xwhKRIQUpUALHnRRJ
 qhSieiFg6pzjPCErNpTco80BpPd91KWATGkgQBCj8iiAsB9Jp4D9yp7XKWm4rDKM1bqO
 6Peade24LaHNuFrYarNPOdpqjDRLzYLBWaClWkR4iHTu7uqUpvk6ZfUCZgnIHpc3eg0l
 dsyHNCpZakixV2D6UPUZ4ocg2c8c9ZAIxSdrAHU6Gyqee1x4YYD57mpWoURcv88RcvAt
 AIYMJuPwSwmgWES2d2IVnJ2ueZiwfRENMcKSxlrdb7PvrfcA4ZbaUtazZvp84BlrpQGr
 J/lQ==
X-Gm-Message-State: APuU4Z8axT0F0NZKmP4PtExpio+lJRoWAe8vsRXyWHGo+T9YOlJGw6C2
 EjxMzOFQ5Nb0AHD/XJdPLFnDus2qVPL8dlgr3D5dtBC0TLogUqhDxgVn1Dwdog==
X-Gm-Gg: AZFdTZcuzBCAQ8YEZPbkeWxEoWVBjLD6utcCua8CrK0XQSBDZzZ4Ztr/inwR5Gi3Wsn
 +AVoEnCEr6XIBBvHxyoCQbkYbV5snazrSgLeYLHhHZpMjgVsCBFinAvmPhFJXku5yf3pMCaFA9/
 jVuacyzUpL3JDe1RyYZ1LzgjmWwxLcCGdLQKWdXGUa9nUFVyTIIPOdpdqr7kKxabe37TMWH1PeY
 +HmB3QaaoahsDYcgYfwn2OqU+uN/G+Sx6GOXFh/BOtl+K2InbGPLkmD4f8u3bzKWa2go5JB/OPS
 3QYukdUEh5eENtkx9P9UhT0OuS8CJ6cOziZd8NESEshMgR1H7lN/q+FdtbWKUC1aQveN7EovqSs
 kxEJo2Tpg0CUejnjGvJMl8Elmzpcy8sJeDCPsY+VPiuCvcwzcwYYD7wPgMm0S2kpX63r+mLu9lJ
 2+S6WphWKyvk2PDCne3lNzqIB4NfIg6hGq27ZOmh9wKvtskI2MCRnsD8o5wnXKCHGQ99eFty53K
 JAgXMotq+FdGIHOdqFJ2928PWKukTYGwovHsN1427s6zugXDxbH0X8NHI48EfGdSO59TzgH8l8P
 oyq3MTNoxoX4uv9FuewSYCcUSVn6yH4lcmTXb6p3u+BUZtMUIMYLedO+YhV7EnVIh27ihqA+9uJ
 kkCCL6ysUvcJpODdr0ZkAMi7NF4mhTkm3k9YiFlJNwjhWoIm7kYRbZR0C6gzRLlt6VEH7qg2K8V
 zJQqfB1NydkhbQV4JNqr9ou0OosjSN6OVf8q379ENLMcuUWLXRhJnLXD60Od98v1ln0NjD
X-Received: by 2002:a05:6512:3a81:b0:5bf:b27e:3fac with SMTP id
 2adb3069b0e04-5c1bc822487mr13099102e87.57.1796134434055; 
 Tue, 01 Dec 2026 06:13:54 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd017803sm8833069e87.38.2026.12.01.06.13.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:13:53 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:13:33 +0100
Message-ID: <20261201141345.546588-3-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201141345.546588-1-roykollensvendsen@gmail.com>
References: <20261201141345.546588-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 2/7] package/qt6/qt6multimedia: select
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

qt6multimedia links Qt::Concurrent unconditionally since at least 6.11.1,
but BR2_PACKAGE_QT6BASE_CONCURRENT was only selected by the FFMPEG
sub-option. A configuration with qt6multimedia enabled and qt6base built
without the concurrent module fails at configure time with:

  get_target_property() called with non-existent target "Qt6::Concurrent"

Move the select to the top-level qt6multimedia option.

Fixes: 553c55e9bd3cfa05cb84fa4cdfc5d25d51c3486b ("package/qt6/qt6multimedia: new package")

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
---
 package/qt6/qt6multimedia/Config.in | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/qt6/qt6multimedia/Config.in b/package/qt6/qt6multimedia/Config.in
index 8cdd95f3e8..721152580f 100644
--- a/package/qt6/qt6multimedia/Config.in
+++ b/package/qt6/qt6multimedia/Config.in
@@ -2,6 +2,8 @@ config BR2_PACKAGE_QT6MULTIMEDIA
 	bool "qt6multimedia"
 	select BR2_PACKAGE_QT6BASE_GUI
 	select BR2_PACKAGE_QT6BASE_NETWORK
+	# qt6-multimedia links Qt::Concurrent unconditionally
+	select BR2_PACKAGE_QT6BASE_CONCURRENT
 	select BR2_PACKAGE_QT6SHADERTOOLS
 	help
 	  This package provides Qt6 Multimedia:
@@ -41,10 +43,9 @@ config BR2_PACKAGE_QT6MULTIMEDIA_FFMPEG
 	# V4L2_PIX_FMT_BGRA32
 	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_2
 	# qt6-multimedia ffmpeg plugin needs
-	# qt6base-concurrent, PulseAudio and ffmpeg-swcale.
+	# PulseAudio and ffmpeg-swcale.
 	select BR2_PACKAGE_FFMPEG
 	select BR2_PACKAGE_FFMPEG_SWSCALE
-	select BR2_PACKAGE_QT6BASE_CONCURRENT
 	select BR2_PACKAGE_QT6MULTIMEDIA_PULSEAUDIO
 	# libxext/libxrandr are needed for ffmpeg plugin to build with
 	# X11 support:
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
