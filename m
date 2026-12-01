Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CC1606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H0pe/zl6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9ZmynDH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B918A607FA;
	Tue,  1 Dec 2026 13:07:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5IdEkIrIOXZp; Tue,  1 Dec 2026 13:07:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CD2E760826
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130456;
	b=W7OBENMmN16NmGZVlzZC9eC7UVZI2HpjkhtZaVPxQPDVAU9upGYrb/GHByeObz1jw1kr
	 l7FoBEsNL0qy1GQFqN+Pq4oLa9J7wSlZKl0mI7BMOMOgj4XncjdUJEMO85WmJNVztGqWC
	 ttWrjtXp5ZZQF+nNujrHwCgb5cVhcPMl8z5va5YeXtDFombKI5PHfgzkVsZ2ASVQioDfO
	 sz2RAAi/eYJCkc244b+n/MEbEZNDkRBziUO8ho/PleEda0Cq0wmazJWaqQPneCwlPuCUG
	 /RI5PUOK6PDjksUI16QRq1bObaNp663Z/gyzFVwaX2JYTjwFai9s90kZ8uDASMJKq6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130456;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=HyuHYVM1XIsmOPiJqAZgkXmVfhOBuTHVJRn5apfJFqM=;
	b=FJutDSd1SWAKxIsiHVSjPtIcTJQJpeQEdE3tAQQ2vJgXfonIvr8nXnauBEJ4nY1X4RES
	 2AOutAuu5eTm8bQ5iJBTkDikaVJUNX0MeCnqdQb//444uZMAPgBKiVP9GysT+WWDqfBrj
	 aKnMOSh4PmLv283YeMd5/SCLMOldAoDkuNRyCMEy51qPCxrxk+vxRe+aLJwW2CjjOS1+F
	 kxfJbytqyq8tScf2e0A4CfZfFW2ZAAGcha3ktfhDKV9+XF3GfAwN3wJKEQcUuz8p2Q+dT
	 aYZF1nVRSB3jQHCnyxZLxENi9XdrB7xEiCGuFjYPtAeu0EdinqsYXMq0+LGijdDYsUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796130456;
	bh=HyuHYVM1XIsmOPiJqAZgkXmVfhOBuTHVJRn5apfJFqM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=H0pe/zl6d8SSU8Pz0sIJxS17UAhTHHDm6sJTB2PX2x4pa10rF0rrsyedgkT7yQJAS
	 FUhzkU5cSOHuNX8S/jBqwKXnKaZYBPQBdIB6k4kIgLt9rG+oXR50JmyCM/Ph/UwVJ5
	 /huqty3IReBhdY749KmqRkqo5C5POwEME3RpDoymlRsAb4gqVwTeAMKS4lG9vqvCTS
	 Q0G4znysaUOcryb+FidLAk9yfh1n1iP46abvbCM9TIgXwEkwbrafcHle3UYyCggrq/
	 ZQiS2TZh/mqAi9+RlV+hxYMt0lRN1Sg64K4B9Zb3ImMLKXmb5YUI/qcvRS/gETHVJA
	 oMYlc15zgLY5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD2E760826;
	Tue,  1 Dec 2026 13:07:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 032FBD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DC06340116
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jGqqzKIonKir for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:07:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7D81040024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::232; helo=mail-lj1-x232.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=F9ZmynDH
Received: from mail-lj1-x232.google.com (mail-lj1-x232.google.com
 [IPv6:2a00:1450:4864:20::232])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7D81040024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:33 +0000 (UTC)
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3ae417eb235so99578631fa.3
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 05:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130452; x=1796735252; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5x/UwnePkJdeWy1qAtXTO93xg/TOKQv0yoX3YaQGBl8=;
 b=F9ZmynDHO3r/7zgWp1g7kbTAJ8B3NoTZECTgPvcjkkUD5fh/KYofOb10x0i5JKNn/d
 482fgYviOowX5MqKTB7cQ4rm+wdMLApv1P2p0jSuguBnEV1MAl6A5psl7C671Z7hHpdi
 zMzx4KyB4HbGtFCwoL/Nfz1iUqy9eozpQELSEvieuQeqPc527elisJSD6CTDgigVu+A5
 v0AMP7s3VFhrjrKFblTyyOQ/XdimrCnYaGgKyjT/V8biVLCzFoNW3kfeT+vzaDBLoPJM
 xPK/8qt8Kdks0fBNl5LDZZFPmHGZOs4OzIsDO7l4fNzXXT+rI7zkEqqdPkxQsOsrn3r2
 K+eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130452; x=1796735252;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5x/UwnePkJdeWy1qAtXTO93xg/TOKQv0yoX3YaQGBl8=;
 b=lhce88zo2qhyI93lWAFpdFtZWHQhaT8qMRQiJQ7xsWt108BZcd7j6IWSwsj+Y4PU4v
 5aYY+N8uF9hd0g6hf0Q0J+jF27mSFQHYQ78K3lvEJ696RBNXFCzFQb4mEJ6/VEZ3su1T
 GkrTOnJONd8piKxH4QbdPDXWtm1AjXhB4FYCSJ9VoOiZrTHsT2LDz0iqcYgm0505Bxy2
 Lx0gae29uOlhX9a1DOImGQeafCvZVeDmBC5vw2AycV7UEZeHTI74GsE6q//d49gLVvcZ
 hXLLqfsXb89V0OY0RhIG5/ovd9hVkc7N+v0tyuaZre6Pb6uI4OAnRykvheXuhdtw7Wry
 uKTA==
X-Gm-Message-State: APuU4Z/mEPOGUaVbgvf9HxGxKioR43TcxbI01bNn2if6YDBn8MMVw3CE
 0ghzAUjTmB6kvpDkeplnneNlpfngZ8DVUhj7flgUBBy/SQ767Na6/wrpn38dDA==
X-Gm-Gg: AZFdTZfmxFjvC5LKQtGG23pF7IOqjXRqeOr3hyJvTBmGWmL2IOhmOUIgOOt8GsaNgrW
 DB8Xs/C02Vn2Co827BadCQ03xWM/PLvAq8sP0ORu0FuRikvIDdXBmr1za76P+ZJITVG3+kBaeHF
 xRTzTgGW+h+VOFVpDO1P0/vdjb1eI9wCT7/ApRJNA7LAFxDhRUTJ4Y68Jf6pTDKuI+NbqYPtZH0
 W/qkwgsx0uP7p/vOsadt71AWm7AFQPXLFVpL5h5iIjf9c5kHESh1An1DO/Fpdwjc6pEHrT8DZ5x
 FxQ+3s3nbaBjIhFSsyy4Ap9k3/mena5CJS3TUOSkEMuOBfkLCsWjL9krbFVslMZiOz8LzaQNlrL
 A0Hlxy1EVVCmX0QNt5XwSW2a1abIHxESSP2gLFslQjPc9TwpYdPduqPIWM2r2XSPcPyIT5DALnH
 I81q/yCwXbvkZGe2PpkxQ8sJk/t2nGlq3uyKlOsomqNfpoaZtmOq/Em8J3w6iYvgkwGxKcpSg9U
 fOucEOagZ8SapYL63eW0MlC95x8uvyPbCSlaycXs/F59uDj6MBYY4uFNNTFTcxPCWIbQwfWzyU0
 B6up7j6X2olzx4oP4h0Z1bJyeDWwtmJ0/dReIl/WQySMeZNoaYB4wgT7Xq3tcWblk0DiJRsBEre
 7FkX0HzgMmjfM3/5eZ4TBvcFE4AIUDTe/KqNFtEwd7ereJoZMghB7g3clKrpy/HEmNWKwUKWMmZ
 yOyYwt78CxSLPupcaIBL+dW0HOCXdcs3dKr7VFLgVj9I9i4J8=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:862b with SMTP id
 38308e7fff4ca-3ae7f9b221dmr111489101fa.4.1796130451418; 
 Tue, 01 Dec 2026 05:07:31 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae80572914sm86923721fa.39.2026.12.01.05.07.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:07:30 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 14:07:11 +0100
Message-ID: <20261201130725.346386-2-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201130725.346386-1-roykollensvendsen@gmail.com>
References: <20261201130725.346386-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/8] package/qt6/qt6positioning: select
 network for QML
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

From: Angelo Compagnucci <angelo.compagnucci@gmail.com>

The QML module of qt6positioning is built when qt6declarative has the
Quick module. Its PositionSource type uses QTcpSocket, for NMEA data
over TCP. It doesn't link to QtNetwork itself: it gets it through
QtQml and QtQuick, only when qt6base has network support.

Without BR2_PACKAGE_QT6BASE_NETWORK, the build fails:

  qdeclarativepositionsource_p.h:22:10: fatal error: QtNetwork/QAbstractSocket: No such file or directory

Select BR2_PACKAGE_QT6BASE_NETWORK when the QML module is built.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
---
 package/qt6/qt6positioning/Config.in | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/package/qt6/qt6positioning/Config.in b/package/qt6/qt6positioning/Config.in
index 37d2a2d273..e0ce6442d6 100644
--- a/package/qt6/qt6positioning/Config.in
+++ b/package/qt6/qt6positioning/Config.in
@@ -1,5 +1,7 @@
 config BR2_PACKAGE_QT6POSITIONING
 	bool "qt6positioning"
+	# The QML module uses QTcpSocket
+	select BR2_PACKAGE_QT6BASE_NETWORK if BR2_PACKAGE_QT6DECLARATIVE_QUICK
 	help
 	  This package provides Qt6 Positioning:
 
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
