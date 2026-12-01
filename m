Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4D0606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VvrxI/k1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fm9hEu/s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 66C5A6090C;
	Tue,  1 Dec 2026 14:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a31BsGFOV0p7; Tue,  1 Dec 2026 14:51:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7D712608EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136669;
	b=p0d6Ga6VZu+Kku5fYzTB79UTkYGKaRD8ShkxSxU0hcUfSZ6yXHhzjgvXJCrY2t2BFgDt
	 uZels/LDZoIsr3tsek5xK+UhdJUPoS9W2M8k+m+q1RYQYgefcO04PlzQfGFLxaBNsutR6
	 hWiet7epPWSkIoEqFk5iTVfmWrOXEbEqMdLJ0LIdAfSlLVcpZ7NYNMbRkA8JUpG3qs6zF
	 VQDZ7o1S/EOvKQepjuQMgrzZ5hmToWm6nDhh/RyqpPWjgKeehorOotkUgt3GTKp6UtAgK
	 op/9MNCRmszzHyh4xgJ+uCeKzUzjY4+0VqnwmHyoizWdoXN8MoHXHO2aU9QSW/1IgFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136669;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=n7NabP9nOlYJR7+gM5+2PObjm3A3pGw6cTYpnhJ4Ixs=;
	b=qTNbWnP8F3+xx484iSupFGzg53z1c4g9s7GTBH4XUA2wse4f9kNcxabzKbNqOLLxgwHH
	 83Jnzzr+NUAJKDKsFSUQewBbonR7akJDsRIhzP5oUAPGKNy3VWtgcTZRKOVFAfwTD0Ehn
	 1tiE13SUHt8+Vje3D6AzZyJd5kU+lPdtmYlGDDNJBN4EdukPGCUMWkTq0U4a4dVG0vSvB
	 wtyu2/dEENBMh9MHsijxQ5GlYnGfvhHNPNmJaIquecQm8YsDEdyR+wEGTkprhkQievFYo
	 W1VUfh0HorpfeE6MywumneXAA/050gs13D3gHtx2zqtwoukyW1hRCt8qaZaSYbainsA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796136669;
	bh=n7NabP9nOlYJR7+gM5+2PObjm3A3pGw6cTYpnhJ4Ixs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=VvrxI/k1IDnhYWd2jg7sFpG2oGxW1qKFQEJmaKEGAcNYq9AVZv1Q3VjyUtx349uke
	 29DR/r+1+DBoWPZO5mwkTHuzLzTYpkJlYsXb1hXnP+xX8sFFzOu+COyOWREmoYxg2w
	 MSoSHl399liOPigxqpbfvUykjeQTGRav6pENvQGHwwT3rGaLs7CBGqhKHOaNl/t5uv
	 SBTXIzD90AN7/ERmWBLKi5/h7S7KOQlU0A2AWvb6YKq5ROD6ZloQgK6OpFchcjlVzy
	 Gx8iEfyVzcDhhyCJZhzplGvCgE/A7vaVYg8N2xacAew7gkVmUb74e9Z9SWAXmiKkRC
	 RjVyPS7bnIOLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D712608EC;
	Tue,  1 Dec 2026 14:51:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 19EAB49E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 00282406C8
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tV57ir1zUxiK for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:51:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0910F405BF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12f; helo=mail-lf1-x12f.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fm9hEu/s
Received: from mail-lf1-x12f.google.com (mail-lf1-x12f.google.com
 [IPv6:2a00:1450:4864:20::12f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0910F405BF
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:06 +0000 (UTC)
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-5c158c4c15fso13496470e87.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136664; x=1796741464; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sqWyLAgNN/s0XIvKMHFzhppDNb6s8tq9TWEErm1ul6A=;
 b=fm9hEu/srtWAYTyiyzeQjq9C273gwGerW1P3hUJ/WWkBBarm4mVH0zN8Y1/hnTmZl3
 QRQ4cG4OObXdW6x/3aTk68lCoo27f7eaBrSV0i+adpcIx3UQt6d0UkyOaJg57YIJpa0B
 POnS2DKUhfcDIJeDKbwZeuokon+512f1xCgbmy1DTlb9U4VaQWNKh1pqDzO9pkGM99w8
 NdhLCHZ8nWMDnh1IzSGYwxGsl2KPXnj7q1tO/T647FRXbL35QyoaZNpLmz5U0SeDAEp7
 kyjYgfdJtQw+FlqnVzSq01nEDs5JgVgWXpzDUDBvzGDtWlaVF1w8AdGG84wOK/B5BEw1
 SR1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136664; x=1796741464;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sqWyLAgNN/s0XIvKMHFzhppDNb6s8tq9TWEErm1ul6A=;
 b=Hl0+r3z0E+bySo2idF2gWHC97vjH4Ebh4njwfQ+qW1WT1Aaqqyza+VhAjc7HMIDmRt
 /5KnxhMDGWFZkdYg0w0sz+6FvEg+WEMQ4mxjZOdk0yPGqJJKsUn7TxfY+k84zFjuYU/9
 X4VJutHPYj99F1PqZqnAgMGuPFtx/ouux6w7Xfy1tOcXALsxyKoEDOtudQvmQ53TSZci
 al3vhsq/0S1Av007DJjLbe17DTi5yU8NH4RWEdSWtHUpnzdsEurtEE1zv1g8KU5CEhwO
 Yn9itJHPdtKRCtSakHL2uxnfmkUv8ZvHm3YhNJDjQlrDnUSkdLaldWokpLFxgNGXiEjN
 T5zA==
X-Gm-Message-State: APuU4Z8XcYS/mq5uxbeq+4Afk7BWz0iE4+IYJftmcObqQUky7mO2J23u
 kvdRAggQ86KA3nWb8KytZcpmdgmxXkeyE6ok9+Scx5zkxqtc+yuUtotzaSw2Hw==
X-Gm-Gg: AZFdTZfEZB5zoq+/LKuRzaCU2gW5LjUl9Uw9sDDIZOvVv8fBriml1ANyjMoveUSqPox
 xElZr2czuCLw7Osd+P8TcUANTMPQTmebAqmcveaapDJZVt6xfMP/3PtKZpCXnDA7hPoPG8yiv/U
 aUsOUd4f31A1W4epAuhJkvFMGqfF3Ntm1Z6atVvsslfZ2alHg8RtCC5Zttua+/v7MX5vxgI2Hzr
 c+Ajx+EsGh/nXYB7MpRBL2iv9AHC7sNSuxaXJhJoa2YMJNQ+tY41cnluoyeb+mnn1sD9sAOMoav
 0V6Hu+eUveHPhfFL9qPwihbLX+n85wiRd4luPaFUm5o0YptQSYq8vQ2l4VRqoIJ1/E82puZbiGM
 MG+vZo6yEkaPJGinJwzcUKn5oZmd5cH8nHnn/HPxitpgEVxUPQRnrmPz/fAxKolxmppdIEyxJoz
 jZoyAfM5gmryxA9dF1omrZy5jPncHH0Hg95oBLofSG/ctW3wZSwY00GuDx1m3IbyqgQvKnKyP5G
 fxP6BiNnwb7/6YYsCCU5trejOW8jmvqJ0s13GFNHW7aYYHICfWLjWwQ1Fdvq8WDGKohrDGL4WC1
 26fr5xze34/9IV1+hYi4kfnIEIXTpPriPMnh/63WswDXbRMINnP/+V0d3+OYENtq9BdrA+mGrIS
 dmE9d++/7rm8EjLjD2KdIHpZVQzyExAW3qHm8PA04DyF+4Xa4Lo9d1zIdCUFw5pcM/i2DHjAFRn
 OlM9mpPqR1G2eVlpkNzNBnCgbWEZukAwYVBseBVaedMRbe1mY=
X-Received: by 2002:a05:6512:33d5:b0:5c1:ac5f:e596 with SMTP id
 2adb3069b0e04-5c1b7c18c90mr10369742e87.23.1796136664436; 
 Tue, 01 Dec 2026 06:51:04 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff86c4sm8908148e87.22.2026.12.01.06.51.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:51:03 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:50:47 +0100
Message-ID: <20261201145058.610486-2-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201145058.610486-1-roykollensvendsen@gmail.com>
References: <20261201145058.610486-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v5 1/6] package/qt6/qt6positioning: select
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
Changes v2 -> v3:
  - add a Fixes: tag pointing to the introducing commit (suggested by Thomas Petazzoni)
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
