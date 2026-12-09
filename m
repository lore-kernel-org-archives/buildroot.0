Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96195606A32D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PIZQiPHX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kR+D2kz8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6624D802AE;
	Wed,  9 Dec 2026 10:57:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MYez2Yf0vdTe; Wed,  9 Dec 2026 10:57:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6298380AE3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796813851;
	b=LLmwJIj1WUucf1YBkcsxMTXxlRRlC+m+2GzZwOUdtDy22bAh3Gfo9ZxZMibYD3ukuOI0
	 dup9eIegmEL5RRSMi35QCZuoJqJJ6nEmQh0aBKe46vHQ+1YXDaaSM82wx6qztdM9BNVv5
	 FPbXXg39TyCgm4FhU6D3EkyHpNFVn7IAbr6YN+LQB5chHCS8Tc8hVCy/SgAAMvPRAM/LV
	 I3JGcTzAlOqDf13IbBpWBphQ1tXPRb8t3URSaTN03VqRrRertENcHcvY0YCz/JshzIBbD
	 dp7NyPxEzkvLhC5NjTD14gXeoyiohKY/mbKOTKaIK8a3ckFTBsccM0bJF/Z2TCCo+uQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796813851;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1woj2jfxAJ4wLUeuJZFlfHNOXI00dwYKSUyxBlKpkFw=;
	b=eUvZmvllUT+Eg30dLYFRe0y4KO+ZZd6IyuzZoCT8F62RR1MLTz2W0+ymwHeULfeIAnn7
	 FacjZn4m1ebD1oo5sH1wZ3pWu8ap075eB+0ebCdb/QNKRmNXfEKmQy2iAYyb41FjtOlMw
	 cdxRI8a7n1oYRx44tET6+bEKAPkWaryWGIem3jiOmcEpKuzGuccSXeqBRLlIod6JFcJh8
	 Lyk1Gp9atRa0gNwrCKMEPuQO7rWYRzBnAwZBimmOP/eAtUMTX9UXrPmj0PF6XKzwF5Stn
	 si6hO9hTir1YI1xcs5hJdA0seOU8cQ+B7ubaO6tKG0uinfvcKbNuESz4ViI9iWwFk/A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796813851;
	bh=1woj2jfxAJ4wLUeuJZFlfHNOXI00dwYKSUyxBlKpkFw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=PIZQiPHXTX6DGaB5hpu3JIGYsBOwxPvfYGuHKf0T24+aGJSwKVYB9d6G62E0Dezd5
	 ueF0NiSioe8q+Z4MyuZjCMM45BCoe1kuumggoB6ROZVvn5A5WLDWTRbvN0jJs5CWKz
	 fHYMy/7pmaSVfokkY06ElxWZUWJveNE0MHa7VQHLWRNhexHVfg9e5FpyoFYWiRQf9p
	 xIFSHyyvKU/24OfOT0TI85bWEJyGC+tp65ZCoRriw5EDe9yn+K3ux3v/gjdvzJ7LyZ
	 siwjNTpVpvkxgEMoPHML7GltdBMCPGyLHgaCdq8cXHCuBd72nzAUtRtf4dr90Qowmx
	 4r0T3RScOaWaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6298380AE3;
	Wed,  9 Dec 2026 10:57:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 105E31C6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 020456085A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q2XLG_slntLP for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 10:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 026AD60828
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=kR+D2kz8
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 026AD60828
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:21 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so5096845e9.2
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 02:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796813840; x=1797418640; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U5ckoEz6YYPF1GM30aPxbm7RvW3eq4xITtMAzxuGZE8=;
 b=kR+D2kz8QP3jTiVKwdf56baiiWgWIHuRo17ExjeFYlOfHPLpflssKnETtXbpvyiizG
 1vsewwzvxq3Gh+j7tZ4LAOtkbq5Q4W11ag3FSwRQFCtfZUJhSrLnaa2ReFiASA/nLqzU
 DW2dStK3c/ObmknCo/MvQo+wxY/JM1xereiimiD7hP3sYLyxjul7ypS7pjRw0LwzITkv
 jBqaeqRKn/lPwdOmmERQ9GGNvHUUqggc8NvivPKPxCJbIgOycN2ntwkz/mtDTiwamvQD
 XJU8ZT129qVGNohfiyIG7SxFNE6CB/bM2rxagoNJwOMyIdNRInwiyak9354gi0NupzME
 B2IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796813840; x=1797418640;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U5ckoEz6YYPF1GM30aPxbm7RvW3eq4xITtMAzxuGZE8=;
 b=FU/ERZIsSFkkgxmQS8n/2XhfujHF3q+gxPlDf49a1ehAjLXBGhC2wrKDq4t2itmhdb
 BohQAMvjraWiBqIG+ACtsPYCoCLsAijYAaZ7X0FihcTqamnWrz87B0q5g40E02rW0zqq
 EUErQjXOhJh54i8lj69cE85TrSLr34nwJK0dkPQ07/b8Y6FeVRqA7tAv6IOLrFH5skdv
 FFaMfCJa0MQCNmrBiH7as5H7VqBIH4GAssA5Is/B6S51V+mRjvL6LFWNBp+PjJ3ZOQXi
 2Dp2VNqkD36qIoD6Pt4SzvtLn5quYl+rNQzWtF10Ax/7xWx8Uyo7+ZryKzynMugPnrNt
 RckA==
X-Gm-Message-State: APuU4Z8DVa2/ZX/a91/NkuqkfPS1aLTpm7h8ITz8pbdBPlRBfB24qxkP
 9KyXvCU1290g/Ht+uGkgH9HC39bvUbNdCRAwzQihpXWyICAJIs94YhKKPuGqBY+jkjk=
X-Gm-Gg: AZFdTZd2/tad+Jt2frPXpBvjVM9fmkNjN0mj9HYC9dKgQh2wEnzofvE+8nPCL1Z7NSd
 MeuwopcU3SIoVJQk30MzxAEhMpXmgiNCJ0jPlzJLqAW2w9DWlFrJW/sbry9LHbFa00ueCDzPrR8
 tYqH+qKyIKaPKMdtAhZvd2cYPWTsR7cyEpzMbieDTPps5OpTFTS3gHGvHEdvy5IYCyWwtYHysUO
 atEGe4xmkvnu3a8aBqiHiyqYI4uOpIaANM+Zk8QYWFfI41KVSqCT1UB2cNPfVUQQ2Dc7OenXYO5
 lAJZ3MRpJnwNK4SurQ/Fou/zE48z7B/mm+ToV08KyGPmDqML551beOFrGN/ltF0XlXJLhhZlkvC
 4gHf9r+PCAZa28e6/qC8iGCurKRTUJrDwbfNuUFHpD1Ws0NAJzorMQkR4Vl4+phjHcGbS1GykKr
 9HvQYzIwqvbV9/kXOT+eNcb1x0X77O/sa2l6JDIYsA4ikUgmAakUSRDyEASDRXsPabNMh/H975x
 8MhcqrMc5pqC+Bd0yzsNdWBktQGZ9HWhSR6az1/DTv2/ZzM2PFgHJcCbCW6pj9YV4APx6Dmyaa+
 tPUQeccQRkfVLSUasMpN1jFO7aDJey6DBblQucdCntVoPRh+Z08=
X-Received: by 2002:a05:600c:3b07:b0:4bb:a5e1:720a with SMTP id
 5b1f17b1804b1-4bc0ed1901emr46243385e9.15.1796813839350; 
 Wed, 09 Dec 2026 02:57:19 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f2468cfsm42066875e9.5.2026.12.09.02.57.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 02:57:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 11:57:10 +0100
Message-ID: <20261209105712.154171-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
References: <20261116213612.873856-1-angelo.compagnucci@gmail.com>
 <20261209105712.154171-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v6 4/5] package/python-matplotlib: support Qt6
 display
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The "qt display" option of matplotlib needs the Python bindings of Qt.
Until now, it only worked with Qt5 and python-pyqt5.

With Qt6, use python-pyside6. The Qt backend of matplotlib finds the
bindings at run time, and it supports both PyQt5 and PySide6.

Qt5 and Qt6 cannot be enabled together, so the option selects the
bindings that match the Qt version of the configuration.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v5 -> v6:
  - Shorter title, was "add Qt6 support to the Qt display"

Changes v4 -> v5:
  - New patch: the Qt display of matplotlib works with Qt6 too, with
    python-pyside6. With Qt5 it still uses python-pyqt5. It was already
    in the second v4, sent by mistake

 package/python-matplotlib/Config.in            | 15 +++++++++++----
 package/python-matplotlib/python-matplotlib.mk |  6 ++++++
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/package/python-matplotlib/Config.in b/package/python-matplotlib/Config.in
index 13894004aa..8cd931ffb0 100644
--- a/package/python-matplotlib/Config.in
+++ b/package/python-matplotlib/Config.in
@@ -35,10 +35,17 @@ if BR2_PACKAGE_PYTHON_MATPLOTLIB
 
 config BR2_PACKAGE_PYTHON_MATPLOTLIB_QT
 	bool "qt display"
-	depends on BR2_PACKAGE_QT5 # python-pyqt5
-	select BR2_PACKAGE_PYTHON_PYQT5
-	select BR2_PACKAGE_QT5BASE_FONTCONFIG
-	select BR2_PACKAGE_QT5BASE_WIDGETS
+	depends on BR2_PACKAGE_QT5 || \
+		(BR2_PACKAGE_QT6 && \
+		BR2_PACKAGE_QT6_GL_SUPPORTS && \
+		BR2_PACKAGE_LLVM_ARCH_SUPPORTS) # python-pyside6
+	# Qt5
+	select BR2_PACKAGE_PYTHON_PYQT5 if BR2_PACKAGE_QT5
+	select BR2_PACKAGE_QT5BASE_FONTCONFIG if BR2_PACKAGE_QT5
+	select BR2_PACKAGE_QT5BASE_WIDGETS if BR2_PACKAGE_QT5
+	# Qt6
+	select BR2_PACKAGE_PYTHON_PYSIDE6 if BR2_PACKAGE_QT6
+	select BR2_PACKAGE_QT6BASE_FONTCONFIG if BR2_PACKAGE_QT6
 
 endif
 
diff --git a/package/python-matplotlib/python-matplotlib.mk b/package/python-matplotlib/python-matplotlib.mk
index 067bd68685..244663f719 100644
--- a/package/python-matplotlib/python-matplotlib.mk
+++ b/package/python-matplotlib/python-matplotlib.mk
@@ -27,8 +27,14 @@ PYTHON_MATPLOTLIB_CONF_ENV += \
 	_PYTHON_SYSCONFIGDATA_NAME=$(PKG_PYTHON_SYSCONFIGDATA_NAME) \
 	PYTHONPATH=$(PYTHON3_PATH)
 
+# The Qt backend of matplotlib finds the Python bindings of Qt at run
+# time: PyQt5 with Qt5, PySide6 with Qt6.
 ifeq ($(BR2_PACKAGE_PYTHON_MATPLOTLIB_QT),y)
+ifeq ($(BR2_PACKAGE_QT5),y)
 PYTHON_MATPLOTLIB_DEPENDENCIES += python-pyqt5
+else
+PYTHON_MATPLOTLIB_DEPENDENCIES += python-pyside6
+endif
 endif
 
 $(eval $(meson-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
