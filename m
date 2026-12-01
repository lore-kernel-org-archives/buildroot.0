Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D06C60A2614
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UYg0HB4M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+Vu3VCW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98CBB810AA;
	Tue,  1 Dec 2026 14:29:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JcJxOE0XrwBE; Tue,  1 Dec 2026 14:29:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D319E80F77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135366;
	b=c+Qa/duWupw2AqLtmN9WK4tTDJSYn4PSR9pI2VaFy1Cpw555l9s37UoNPcjLDlYPiZsm
	 r/5KHZIe1LTlC833mvZrskMEB0feT0rKDkS/94KQfzwtEh9HqvAtw/WAuQCWx8w4v1uhf
	 T7Xok1Gh3oqlfZUGIjqoRkNC8P8YgxfQtd/qoxVFUogpMlm+HW1ArMCYYb7sno6MrjRcA
	 F6BQA+5NMPuZoXCfZKleXJ5xwnRGm+lPt/1EOFoXmFAMTjhXhDzHlKkIQy3t3RX4roURB
	 htwETQVch06swmjrY4GP9P31hw4bYc4xdaOC0beAzRyPovG4g87znUB2EMZ58JGjhVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135366;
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
	b=QPI3pZGOrqHPSPO6wlaf2CpfAc67Ey8ti9aCDDr+srFLXgWRSoP7nppwjdonCBgK/Gy1
	 GfZRahKqIpTuv+19gdOQ8SjJOvmueSMNN4NNvPltIhbGiznzYAiQ9+m7oZIdto/tYEWQp
	 KKWywrfnMbgh5VrMIGkS0ivx4Q+fM2dLiKTf82DPyAAkcPDhBlS03/iVAvVaxYS0UGzR6
	 Q4CaBBcuin9kvk/eSn1rN82MQ1OQzEyEu4IMzEizy1KDA5RaH137vGbZsELZvUYPuGD5F
	 6jSMjkzbqcVuuhroKusheRbNIbo1V9TxfajGobSmeQZ/CapofdtT7LwBiIdBiRmhEpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+Vu3VCW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796135365;
	bh=n7NabP9nOlYJR7+gM5+2PObjm3A3pGw6cTYpnhJ4Ixs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=UYg0HB4MSPzScaIUjEh6+2uY2KvnWucrCoR8Nmebq1zoIVVeTGnHxq9h6bbXc+i0O
	 DaYEd2ZVlf1Xd9kfY9w5dvpmfoTsC8xhTCnyx13EhBJMn/XdRXX8on2YyfTAOdg2iU
	 r6sYmLjTi54fCl6KVJfXWqzjtosbL8fTQxUUiryLGiZberAU/hObx4ZRxWykEN/GSJ
	 Axv4NYzmU9BNVCHYgSmttreHzP1AiqLy3CP7htGHefGEnUSO29OtVIf722tugwQy90
	 qNbzpk3ZBXFHMfIHy0ykHHulQy36qNnRwfVFH5Zb2nlVZYybYarxdnv58kjZQn2Uh0
	 pHwx5jB25RnXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D319E80F77;
	Tue,  1 Dec 2026 14:29:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D414373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2EFF980F80
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6I6QQzq_gX9k for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:29:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2B27880F43
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::130; helo=mail-lf1-x130.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Z+Vu3VCW
Received: from mail-lf1-x130.google.com (mail-lf1-x130.google.com
 [IPv6:2a00:1450:4864:20::130])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2B27880F43
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:22 +0000 (UTC)
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5bcdae234ecso7494726e87.3
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796135360; x=1796740160; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sqWyLAgNN/s0XIvKMHFzhppDNb6s8tq9TWEErm1ul6A=;
 b=Z+Vu3VCW2ceRGoYCgvPIl96YS/DIdjKFv/qSzg1EqlyddFl19XRWBHJjdofB2CbDFk
 CKole5Lw5h3M5g6fwfUuF8/yTy2j0l5gDhrYUvN7xAPxu4b6mXM3+wKB4Rum/x+XNTjx
 B4MmbB2om8JeDIlZWV20mVXWXC4yKQJPnTTHKAt50qP2qSAqpjaIA7YFp2VIYfs3nM8O
 1OXnMQ2mRzQg9+AsO44bxwVjh3hOMPGKNyP2iJurylA/h8VvvVYcF94+ABLFkbLq6PxK
 EO8bYJoUhCj/3VffxTIbWvxQUHdOGpXbrPMK65klrsbk4Y6q1MxptI/TSZ3NXYn05Acd
 E9eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135360; x=1796740160;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sqWyLAgNN/s0XIvKMHFzhppDNb6s8tq9TWEErm1ul6A=;
 b=RRzTkNjHkuqRNJSbd1Civd7Q6FU5iwzfeYnfbq5Ju9jddMquk7fFG6vcK0mEReay3+
 kH+j6vcTBnBAuVYqruDcDY88HGzj7NxvRUL7Np22mLV21iBNQWXjRx9m9jPFfole3Fn3
 2eIND0vmCnFMpyk2Ob4rWxOtWg8VAlxE6yQDtLQJQ1TWFyWZPQ+4Z/gN0F7Vh2ZoAw3S
 9t5LpCLrdmnZtdS5MYPpZaBXcMS6P2ynp1z8hvuYKETcn7bc6WYzLYhe5wpxB/3HCNMX
 Eeq92HAF1uPg2XMot3SFy2KNDWgrgH/69yEtA8aPsXB1JrRJoOMQibHAHok7WMQKnje/
 bRzg==
X-Gm-Message-State: APuU4Z/FRDKwN/aKu/4GnXRWJ/JZin0LxYIXnOns4eQ6ivAteRklV2Kz
 AK75USmtIM2JhEgvthcHIjD7UqLefLIs95ijD5xtUMNbjbYXxPtSqVLUfe8rGw==
X-Gm-Gg: AZFdTZcTDzZBCebWSplib2X52/VxuWsLYWi6Ntgy7T8rbrVs4tchZsE8l+b0VuQTVsp
 4O0CKHIHzSMcpjdEGgtDAq7EA/dRCxUGumUXkmrESdcK5Q5cORKH5Yp4KBAaW0jgj/9IohPuYBN
 xoFRtXVgl8XsKDUhvnjnhd9glrDN9qY7rKw7YUzTaHMIhsWQ87Zlnm8AkBi+0Xwrf5KOFjmalzB
 vHv6RyPoCr2Wwd21uIvsdJ/YDoZukhnMGDlgbpoHPiQ9kQVdz0CxIGrRz/hyZDMFuwcNPU34wYf
 BJbAExZoN1UyaXqPV31TUBSZXhgj3TaIIxeckKnKUMyA3BMWRtJjLgdD6Tcms04VDSfvkNG5LxX
 +dSUrRGYTSVM9V/O1u3S7XHEjLkotRiid538Lr8kUV0qObwaOjOzoEiPTwahIA6NSUoEG6gr72o
 9nId7Z1mD9ONqm5DNC4hpPmiRDGesp3SFuDLj2SfR0aMQ376bTqGmtt6qqEWXiDNOCNn/Y7QK9X
 IsJO6SuH+8FB/is0RtLRjCrVIDt6UfrmS86umVySEIZGxWMaMAS6X1ra/ry2PM9iqQq3n31QPK1
 5+ZlWw8rQl5+lxoyo68rd4vm3tIsHHr0AqO06xrFaf8TSBaqSZS7GsKV0I++N1k4qlHTN/KiqX7
 AzecpTRYCDxUqVShOHcOoZyZV2tX2ABZYpk18f04gh/uaKUsElnrl8aHStpPYpTu1koYznyZ8gq
 TKdcf0F7zK+ciEn5d5dRZ4kz6i8l6O/6mgFhUWutqSLTdNPNU=
X-Received: by 2002:a05:6512:1585:b0:5c0:4e3:a416 with SMTP id
 2adb3069b0e04-5c1bc68009emr10371295e87.1.1796135360458; 
 Tue, 01 Dec 2026 06:29:20 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd07b242sm8858630e87.79.2026.12.01.06.29.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:29:19 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:29:02 +0100
Message-ID: <20261201142915.577012-2-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201142915.577012-1-roykollensvendsen@gmail.com>
References: <20261201142915.577012-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 1/7] package/qt6/qt6positioning: select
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
