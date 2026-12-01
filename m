Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76B5606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PWoBHbj3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7At9iYv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C3CE608F1;
	Tue,  1 Dec 2026 13:07:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aAlzVRT2ZGzX; Tue,  1 Dec 2026 13:07:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B919560826
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130460;
	b=Sk9WaIgSY6o8Q9zRUBUBJ3h70g7Ou0N2C/UBKXviOsUVMhFtgpxXON1KwVhXkU4EMvUW
	 e1hg81+3Rq3JElHF7KX6qSPYyBjuQFp0EexRuspSWbuqG01idJubhx0nivjqnfeE/9Czi
	 1jGMv39ImwLjf/b99d0JPdNwmZbDZquFrmZtKNKhHk2I3ftuGDLPDWKuenWpOsARWnwys
	 0V6DAhedaKOazcL7IcmVS4CgVSCKl5oktYaTOsY/a5VcOcirc650+5w+U3+CMjGTnXDXb
	 zvDxRCN+FWSQko2M6A7FKWcQe40/WqlDDTTPehV5JC7vFBohlrFEKF69WnDwU5vaGTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130460;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=AabNJqFJzme6hosjrSCVbSxrrFZfoRoklePQQdhm3bE=;
	b=RTWZ1BQ2wiABrKXmZCo9Bi9lI4U9vffZwQ1XaF0e8JUckfIqsZW7fmcK41ihFwIbSv5V
	 iaeZQZpDv/UX4GoZj+tPYaWpZdVS/BKD/YKhxlrkYAXv1f9DR8eXiJAM3zXxyesyEtHow
	 bhjfsHtvKDxew0/H5EuXu6i6CZ8MQ6QOcT2HaFeSUIMLtR83h/HZoVY3Ai3fgD9YU34cD
	 Gx0ybobXlaJipPARIJpmP180SIXk9jNM8NV2wBfRQnpEvbBCo/e0NVy+rVFpzX2HvIZCN
	 VQOJL+dj8M8vIUzaSYHaDNFJlsQUAqzssaTCZEH258SIOTMXM/+gDqBm+NhJrJyiLZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7At9iYv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796130460;
	bh=AabNJqFJzme6hosjrSCVbSxrrFZfoRoklePQQdhm3bE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=PWoBHbj3A7L7wJwQP1bX6KG1PReIYOFXzW5c7RYc9VL3pDsKpPbMUbehKfWHmPw0K
	 r73MFjwjwZkw3pA0G9obIyEuXg85MSkChW08QcLKQBoXtYMmjVYr/l1iSG6quak4DN
	 IIHUHmv1UFupYPSMgnh+I3N+nqd5sfw9+nji+9tt2PJSEFg+QuSCqgIdgOio9CIPGT
	 o3gvMwpsuUr5BGvg3EaxiJpbTFSfdqgSt3QnZs/3BpabEgwcl7dnwYhGIO2OXkserL
	 LuaJv/2RKnIDMGnEsMNxL/hiCV8nMOXVP1darzCqM4V508cFGC7EQ9RmhIrj3ubgVl
	 LDJKt0YyvSpaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B919560826;
	Tue,  1 Dec 2026 13:07:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 25A68373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 158C8607D0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WPzb8DZvJVnH for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:07:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05D8E60826
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22e; helo=mail-lj1-x22e.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=P7At9iYv
Received: from mail-lj1-x22e.google.com (mail-lj1-x22e.google.com
 [IPv6:2a00:1450:4864:20::22e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 05D8E60826
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:37 +0000 (UTC)
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-3ae6a0ffb55so115049561fa.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 05:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130455; x=1796735255; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Uozn+xRlaJTVx+T42xNQQAmnxz1UyeK0YxUJ/pPnFOU=;
 b=P7At9iYvUEkAQpn2EW82XGMz+CatfEBO501FrzjkGtMXKKYIepfrU8PA7PbBxP+H1D
 tLuofBer0FAnnjeWkOw6wp7vjbFZgakHd8BpmrXbb1N7N/1su+Gurhq82QSEDy19Be8t
 bFAIvBHSZ6VuBplIZ29+UHCxXjWGcm7VhX1vsfE0EROUUurTm87qgacQyZSXdjxkTd9M
 p3Ba2mtC7CjnFWYp3PfuEfWdr89vctib69KIqSZrUU16RXo0CNX/TwdnXqXYb1gp336m
 cSBn3XVglh5dME87Wa9BSwJUlsByWsWUz+NwyB4CchLUnxaA27EAUqxmXMmWO6NxO0ZS
 3vMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130455; x=1796735255;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Uozn+xRlaJTVx+T42xNQQAmnxz1UyeK0YxUJ/pPnFOU=;
 b=c5uX7b+w0xAq+dGmu1dIPrQl1uUhbXZELcPXA/9yD6/KS8VOCHSLV+Fo1cKwrp8/YL
 WizoZxM0k/vCsY+26+EW76LcxaooNNktTLdC18Db0933j3cNR2DI0f1+n0CV/85+WzgP
 F4P1JUTrryd/539QRi4pL+dmCGrRh7lzR/n3jlbe/94GZMkXecKPzhPjy/VfaJjHI7Vf
 N5K63ALa1uztPvIqs5nJpsYySO086wMjMNsxwwnOnG/bkZrPgIezO6xDdaY7j2Z+sY7h
 IJJ9wzbJ+qZXDyzJqDebxZrTMudT5atVBsBncnnKpFKe4KH60zu3groh+QoLZ80so8Uw
 UOqw==
X-Gm-Message-State: APuU4Z/mp4CUxJ3knqc7e/Z4/WNIUmQx0krVsccmhbuDjOvsN3Peh0rX
 fby/X5aKlb/WCT9rmM1hu3/ELUMR4afiCWAmZyCPhlseU/2wMYHymiXUeR4jgw==
X-Gm-Gg: AZFdTZcVTEUiEzqmDCHhMgH5IP+qnLCm4sfPZatYrLkJdVj5oh5SwiZI1K8JJC29BC8
 77y3fQfYeGhC1tb8SUidzx0MKkmSo/vvqpwluNW5XogsImHL02WFZdX0oDAdWIiyygroitQWU9i
 kl57ph7Gn1nWYvXE6ZX+K1yVAiowdDfa/fEfb1ukaZZuRPKM6ftIluGyT+gW7Dg+kN9UhqQJOBZ
 Y5GGaFqJ4PDqfRanoK3uKeu3QCn5w0TQyBPrIb/AtTheOXLRRY+POAMGh4DF23XHpypss2l8JyS
 lVD9FmJjLM06DCxhbSeOJeezTcBJqHq0VwDk7zLlBeg5L6b+NiC+v6SRTU4/K3Lu68aO3FA3k4i
 4u9wdnDJFP5qQ8JmhUsDWD1wJPtMc1LOPnf5cUjXL1SPthb0HFrjv95p8o5O/q/wl8tVGinfHd7
 AgiLTls4l22qsJKtYCD2GGJ2QyTuNDafkdc9Is+ETLoSHV2V3o/ck7PcPiG948anicZ3o/ltPKv
 PsgMvSMa83xPh8C9yhcqipcq1hgVwsSxyddZvTpKEgbzjzpFln5zqQGc3c0HiEbw1vCeLLSeF/w
 jxM/8WSGR+BzrHXYpf3/QsjhretqCKr4YcPzuYHQAIY7rNlJrbTMd36L7eBbMlBunR+AlYg6eYv
 QwDzK33qxGZYw5mq1vsv2EGOY++M3pcRHeJ0xh1+ou3rsCQ0l07VemmtxJnD90GwMCdUOuKma7Z
 pU8UDfRt8G0G2q0CzTMbZ6p/7aol9ub7vWGEVvs/0ndsWc5Bw=
X-Received: by 2002:a05:6512:1102:b0:5c1:57c0:50a with SMTP id
 2adb3069b0e04-5c1bc6803a3mr11708318e87.6.1796130455001; 
 Tue, 01 Dec 2026 05:07:35 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae80572914sm86923721fa.39.2026.12.01.05.07.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:07:34 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 14:07:13 +0100
Message-ID: <20261201130725.346386-4-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201130725.346386-1-roykollensvendsen@gmail.com>
References: <20261201130725.346386-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 3/8] package/qt6/qt6multimedia: select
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

qt6multimedia links Qt::Concurrent unconditionally since at least
6.11.1, but BR2_PACKAGE_QT6BASE_CONCURRENT was only selected by the
FFMPEG sub-option. A configuration with qt6multimedia enabled and
qt6base built without the concurrent module fails at configure time
with:

  get_target_property() called with non-existent target "Qt6::Concurrent"

Reproducible with the following configuration snippet:

  BR2_PACKAGE_QT6=y
  BR2_PACKAGE_QT6BASE=y
  # BR2_PACKAGE_QT6BASE_CONCURRENT is not set
  BR2_PACKAGE_QT6MULTIMEDIA=y

and:

  ./utils/test-pkg -p qt6multimedia -c <snippet> -T bootlin-aarch64-glibc

Move the select to the top-level qt6multimedia option.

This issue exists since the package was added (553c55e9bd).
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
