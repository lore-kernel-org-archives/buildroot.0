Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF8D606A689
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ud18ndHh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKHE1W+/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A92C810D0;
	Tue,  1 Dec 2026 14:29:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ylc01GO-msaY; Tue,  1 Dec 2026 14:29:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E556C810D2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135379;
	b=DlL7B3yUw64PmjSbyVi/kfPVLre6ypyvFpxSeNiNsSFBNeeuimreqPYQm32qWph5Itn2
	 Atk1nqbTYyX6r0A5dzPJv5BKe9OtfO+T+BVtidtp1t2eSYSlZeaWu2gcvsfNN4rySl84P
	 A97sRI2uqbwd3KPH+Eis8K89I1bdnO4p2GqxVmpKa28trGY99xaQUhSlrQrqpcf3BPrdi
	 UHbKii99mgcCYSkpjviFQ6xZF/dDTp6nQh4VvXsLh88bv1+H7wlL9RWbg6cZHjEFzACzP
	 jPundPD2tSDOBUI8GnaAk6otL/4xapqJeX5M2eMmUT4Fsp0DTwNxZgq6lA5JF3kSZkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135379;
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
	b=M/vhsRyVWy6ggnFh43swygF8Uw3iXgtsTAgMnfS6JVBOVo2i/VB4Irq7AhFv81A8nWC9
	 wAgaBERkr2rsObDwUuF6nrjx2JobpBxAj+lWuZIA8VhmcJr4KI5QxMCe8JaNj5SFykm2C
	 /r8w9VNuVDxNRgzwUC4VIgXzUEvEVWDwnbQY6S6sTfC425pmkAUG+1KG6ieum8ZfHbQCt
	 fGGvVM6IWGVMblRJqBY23/OLLWjCBYoutU5Bbdsqqd1pS/SSP9CkSa1P4SCj9mSl3aeSz
	 MxhmBF7uhsuIhQw1v9/x24FRXLwPSvmuA1a7qYSyaWXqPspNFx4kTgB1fpZCZnQx7Fw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QKHE1W+/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796135379;
	bh=rDMeNk4DG89e7O0IHy3Xp6HuoNR3SKbddXa/bZjs17s=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Ud18ndHhfNDxFAUls9eF/cXqJjTGAbjqNDlt8Z3SK8JlkarV8KhSAKH4YdCeVh4np
	 CImObSKZNJ1rk1i+psxAr//NpCTdHolLbj54sosi4HW0yqwjZ36VJfwKC1WUwt2R5v
	 7rrP9kmK/WR1tJeN9UeqKMAl/2Iqhlp20lTgBwSObPwWo+eOncp2MxQdzTh6g8iz1v
	 4/r3d4M4WftHZ+SerULs+cUv+KtPSCinas/KCilOZRznbBT+BYkKEvvWB/qoMgTmv3
	 aZ9r+mrvoR4ojw5hccDAqJFUmpzotFY7SO1j/qTJoID+WkSuZCXle8+MA1oPdB0OIh
	 RqGpsgUjRml0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E556C810D2;
	Tue,  1 Dec 2026 14:29:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 63816373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5274080F5E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id reTiNM8Y3bwf for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:29:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 32C04810BC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::229; helo=mail-lj1-x229.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QKHE1W+/
Received: from mail-lj1-x229.google.com (mail-lj1-x229.google.com
 [IPv6:2a00:1450:4864:20::229])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 32C04810BC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:34 +0000 (UTC)
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-3ae85add4ceso87151391fa.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796135372; x=1796740172; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S3F7/Zc0JQITvJWIG3xWacasClUsS4hC9UMLcCZcJyQ=;
 b=QKHE1W+/VJH4za3eOAwx5GDPLfNMSHegIpzqPlG8S3GOO/9G8ylXcaX2N27OQHPEok
 mPZCAUTpirsnxyIOSFbT+igPqtlMUoRb/5lGBrPIBqv72DUpfjInGi648gD+QYeN95ei
 kG1xBBzyj4K/L18/seqtf7pGys/b3tW5vGc9opfHauTNZkRScrPfZpNrz0Q7cvDiGXZu
 IYBpr0xOCZR7eXZiQgqEdB3IW2RgW7bSrQPCyo1hiyhmJTRvqUq8jtIv3lzKUjgojSjv
 F/0GZiKsX3SZYjfyp16EsRhtYfXEjaT7q7IYudPdNBHmOfnyBYa8YGe04Fx6KoiKhSm/
 XSuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135372; x=1796740172;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S3F7/Zc0JQITvJWIG3xWacasClUsS4hC9UMLcCZcJyQ=;
 b=QMHRH9kD+xI2/uxumfyiClsFzuiiz0tYf/p/xzcdALiR5siO47CXGitdwjM3DCqVhk
 A5H7IRcqBWhV9k2gew6X74P+b7HhxaOr5QJ2/rpgPPw6nVZPe5B3SC1aL12IqoiE33PY
 wzbtZx+qaaQkEE9agpg4DqoRetr7SH11gPlVEyHxff14QCXr81NDNVB3pGxyqnnpGrJA
 YPfsYM3BxV2cnRF9izKHzHm2QUCYyCiDXWQ/QeVwNotWVj9aiKl/2e/H/4uRh8JlNpm8
 hc7hql42RYkcyUGAr0naQVuBBpq+I91WRrvAd/kRK0WVDRy0PIzkv7tQk6IwyVjYK6JP
 Aasg==
X-Gm-Message-State: APuU4Z9H77c5MHtz1gr7gv98qKi0nb0ApiJvXthrD9gv7+26OXN5yitz
 N2lH8Hfxpwnqh6CvjUGsEctbftIYEwplaaq8gq11SDy1X/EFSwRb7hRTfGpfHQ==
X-Gm-Gg: AZFdTZfG3l6KY6zdh1p3YR9vWmpj/SqxkNEdeSVmE8gVQ2MqzP7xr/OFzdxnYwODRSW
 05Z2pxGNcum/8izuq5dlA1wzdZzv1eKTsq+m5Bo1ngnt+Al/sGuAJKvbGB8tSVV8ONYWLUOejl7
 +o0y09mjXfHfvtGgnZvJ770yRKR3m/jJwPFutPeJstGLAvZKB/B9TmBBELiSkiL8bBw9Ve4FiP7
 V5y/UaDNUMx/HgKr72AEh+R4AdXP74Ofxl8MdQZIBuIqRYshiSZlA1rDTd+jI8GPk3RgAcyhh9L
 UqptMpyhmBRqKc5cG9SIwBJ7x/Up7YIZIzZCIBW+itf/mFYvP+H1+ALxNyBEspWaKpOBwLNYh0X
 n47I1XF11KfHQ8OkOhxkjoeoteAVoK0JvXDnYSI62WRqhbfqDnhjjTftyhw0EdsBXRlEtiLc9jf
 TgahztdbLn3mBn1f2mq+C0SE14WXeWXZkIMASmUfbjbItDWabHX7/qfTHEXm4kqDGY2ENsm2iSe
 0QnwUEeaGVGOs+W/Jj8eLUtmMpSrVs7x2JrU3xUtm531aYaqqqBHNO2qDQqN4n43d/qp1qTwDss
 pqJNYEZLCMyAjLopg+hR/jP9WifKDBA6RbB9FThFU1ppm9C9ZtgfTlT+SFbnus2uk6rrMtq4qqR
 RSdAPnDLFau27i+/CXKOxBC15yHfQHNJAfdHz80FraVu0/8Z8T+glMYYd76VFzJovMFgoa4Px39
 OaWbHOT2M58B1oTbW+8GJc3dlc6DrY3jdc+KXxJ+i3PgPsUpEO/CKVIZe63VdxvTUpz8Ri
X-Received: by 2002:a05:6512:4010:b0:5c1:57c4:9c4b with SMTP id
 2adb3069b0e04-5c1bc6d22e6mr11255684e87.1.1796135372387; 
 Tue, 01 Dec 2026 06:29:32 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd07b242sm8858630e87.79.2026.12.01.06.29.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:29:30 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:29:06 +0100
Message-ID: <20261201142915.577012-6-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201142915.577012-1-roykollensvendsen@gmail.com>
References: <20261201142915.577012-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 5/7] package/qt6/qt6opcua: add host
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
