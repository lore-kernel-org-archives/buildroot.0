Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E08606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YaSVU9NG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqXL/2OF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3207C607DC;
	Tue,  1 Dec 2026 14:14:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ckHD3x_Kmzpn; Tue,  1 Dec 2026 14:13:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6906260872
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796134439;
	b=BvchDefrCANIg7ICrDToWp2Z6mBttVbWsBvKBIS306nw+0yKUOnWuhtKb73BblZTGoLl
	 XolnM7J5Tbz/eu4WZSykq/NV3S9rUFjTQZg30cmLw2pCNucoCCzboGKQXAQptVbN4e+5N
	 pAZuFaUFKS7GXuOfegsOttmAydgUlE5Q3Y6lV1hO7VH23TN3lC2EVQWjYB6tDapsAs/hW
	 tZHbhcX1N0jPbpGLf9dO9n8xtuf7Ym+vX2xJyXN4xMK8LOspPl34VDsSHCS1Hb8WU7XZQ
	 QRX0jc1qVHtyFrpvrlAPL15bgNXgs4AmYJK+jXOXU0JAmLBWWUP6nOyoOEkeiTwGgjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=fn4KRXBE0pwoV2S82f7w20dhi0JfN4nkrON05SniO/c=;
	b=dlctyGCP+wQvbcJeaYtnfERqem6IpJhX2rmDaofQWlblZneH3mfsK7qIwiN4E0czOy8p
	 MJhs9fe29RHBqPdwDmijcs4CH2z1WKbUheSmjsLIfChO5OFcSS/EuJQqyekR4zTr0lzw6
	 UYU1IlM59udXIbs9ovHwNA2ptWIp0y00EoAgCWvBUnEkJlaE3RdTPyoUhITJTVAnNqi0A
	 XDOCVhXxDhIVxa7L7dS14O8yAlExFuYTt52O15sfakrzIJ9yRNXOCw+tkd4so+zx88PK4
	 izhZVVdVi+dFLm/+lnH+LAVrDHRG5TMRwXIDW2b582PPVLlh2kGACO1McbWNlrcFgpg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796134439;
	bh=fn4KRXBE0pwoV2S82f7w20dhi0JfN4nkrON05SniO/c=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=YaSVU9NGq1lF0eWo1ZQw5l/9jzYN/PqJVsy72owDufNmvkWj01KvMwooPgHtIZcMM
	 b3iquf9GrB3BBVjkw9zJSUk+GdKRMT8amwFgZ4WHWctudR6bQbCdUqk42DaItRZ8xM
	 aLh3LpT92PxX1wj4iM6uY6CX2tNMgw9elH1ChGiEDs7XPn/UippEHsQqHNekwdM+TT
	 7RvHTXoBke/nWs43i84PFyhzHXh7oM38BpQ22L78ko+M8DjmzO1a2QSdiHb0K0PQWN
	 2mWjhxT9a61Ta+ut3dTurcKfRMGuUeS4W2JF7NRCFsbULMA6V0uWtlljasw1pb+V5p
	 evY/3oMpQNymQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6906260872;
	Tue,  1 Dec 2026 14:13:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 363F22BD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:13:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 27F42401CD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:13:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wp4EBEEQSpjq for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:13:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AC9E240024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::229; helo=mail-lj1-x229.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GqXL/2OF
Received: from mail-lj1-x229.google.com (mail-lj1-x229.google.com
 [IPv6:2a00:1450:4864:20::229])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AC9E240024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:13:54 +0000 (UTC)
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-3ace304021eso115160691fa.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134432; x=1796739232; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Sfz614Fu5oO2JZfk2eyQCVuKMP1G8a3PAOEe62x8CRc=;
 b=GqXL/2OF9uf+GX+Rc1AoZE0ZWURw51Yzu7egD57y1b35Qn0qNly+zwbN6uo25/XctM
 3W++TeXLJym4qoMaqVQaCVG6zgmSuTeLakkljeHNPvwJG5Sk15lx0w4nceEmi2KJvZuU
 oojN7cL73OUZ4PlE/WnDssff6XHMVKpBNaFnlLcwNCyPY49r5ACQUNBSWOVAa4YVvpir
 42rDkoduT989JQ5qahAALazusnKSis19jyzhlRjC+kuGRrCFWcHqRFTu4t0vz4RO5RX5
 PVRy50IpuJwnqtQ4yiXRADo9DahcfEFlth1e8StxzkBDsXuLP35TQYTgMYEuW8vOKMK7
 PEKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134432; x=1796739232;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Sfz614Fu5oO2JZfk2eyQCVuKMP1G8a3PAOEe62x8CRc=;
 b=iRUSV4QfbuvHsXGkvl0djhTRGSDZr9GLrjPHrqc+ts3WiFH5jernq4MeeXbVh97YLk
 +sIe25Ltb8Y5KmHaXdp1K2nqHZDpQKlX/qBzXKENSr2gqoRj8qmqwKiD3V2aIA6xv3tC
 eQdgXC2d77FLPcsmupiRDeNcAZMQGY+AXYXkJFp+2x1p3wIRDvw4RQaQrW+ka0E7DMNn
 KVfy2EySiEfYf3yU2sJosSQ+4jO6gRE1zI3DEG9DPUwyDLWgquYEPTwM2DkNoIn7MI7P
 bQcIQ1s122AWH7MIkK6YO+ZOYIXPbyilN9KZS3m9JRES8ZU+EgY3C/8mCoHIcOn9VH/D
 wLIg==
X-Gm-Message-State: APuU4Z8IAPwRti/BmPBbmDGZBC7RcIMdaN4gwO3yjL8ZJ2xHr7xxIZQ8
 +ofLtDMOObnrXZfyB8m4ja0n/9mcrWIpO0E2gbtEGGgoKYtfxgE0dzzOCdRXwA==
X-Gm-Gg: AZFdTZdor8qZMpEIkw6BHg/VAB88UuqXK+EwG4++FD1sMTuacmEnkV/UVGCc3I/GDMj
 p5qmWTBVzhmDY72+4oC/kRlxbVLpspb2SuMZ+Ve7PJl6AxumSlLzladjgat6V9MQdOaotmexawL
 wMWSu7oHxP7RZfcNEL1ZW8czTrDuQho8jIaoG9GbZ17CAFlQPujUjceu/QHSOAiMONQugxSL/iq
 CRv8dj7UsjKTf+EThKNfunvLZLiQyAmSuAz7KbhGC+asd3ALZ+W5tbtkBlveX0WAEdUYYDyglGr
 spOr4EMvoONj4TOkzPnWpePrq0ZRAw/61IvzclhRc6LOKm8Q+GpB3HaK6gY3puXhG5VUJeAV+0y
 Pl6yQ5QLGNX8Mj3aiQmCx5HH1fCQpEjxOLfeyvrp/706Z8d5rNLR7IxE7a43mg4ows2iqf1Tbpw
 d2OX0rDRMSaLioRIeQXHRJt4cVTKHvW7b3cFg9UcTIjbh3ABmMlFY1xF0XHz3DRT76yqULbM/bz
 skdsBk+GQDHPjsmkdkbAHayq7GRkEAAsaTz9kQAJr0OiAAj6RbEsv9pIg/G1H0H7DSjI/VCPuCz
 bOQ2DxZFEJpguAlb/A/sLZu+398facq9ktr/HwLnaumeOrPLnPq/QOaPDNO5nuavtfcVU/K28Q0
 vrqJ2IUceJTb02rUT7qUwbS1jMNZsflafDAApvAcDxR0ZJze7qZuDabBoBsG6b2YiX9RCfMiqyT
 zj4KX1ysH1OYH4wGqSoWX2Xf9dtZbDA1Y8hgL2A76fVwidhdjNmYnbLzjHmHQfCD+8kTdU
X-Received: by 2002:a05:6512:b91:b0:5bf:ce1f:674d with SMTP id
 2adb3069b0e04-5c1bc7b5b0amr11441353e87.15.1796134432254; 
 Tue, 01 Dec 2026 06:13:52 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd017803sm8833069e87.38.2026.12.01.06.13.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:13:51 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:13:32 +0100
Message-ID: <20261201141345.546588-2-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201141345.546588-1-roykollensvendsen@gmail.com>
References: <20261201141345.546588-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 1/7] package/qt6/qt6positioning: select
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Fixes: cc3a1bde77a496b5f205e0bc00035c2508c7a931 ("package/qt6/qt6positioning: new package")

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
