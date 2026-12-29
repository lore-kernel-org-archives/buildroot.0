Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79944606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e5WN5IM0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2l5m1yS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 54B7280C27;
	Tue, 29 Dec 2026 14:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KcpaZ71vNEVu; Tue, 29 Dec 2026 14:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6C41780C43
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554195;
	b=moouD4FPbLEHAKrSST/RWfEMiceI+bf8WKkHVPuKusfTiYQ+pGX3DCGkaIwde06wC2Y5
	 vMHyqBbkl29+kDEBUVJskPmnnheDSandyRuHmaKZOSg6MYW52qi0TA/nFjCDzkgmnF/WS
	 Vm//7UiLXn+R4Z6EIkOEjeVu/eTtznavxYwfD9GCJQ2sf0dpcwGct0U4aY17ZQ6ERKUmR
	 Q20jXGHu9IQCQhLRe0xMSe7tywlmg1W1Ht6eguUvq77IS8bBGmPh+VAPr/xmp1vXaHnYS
	 H+2Mg7oO/Xl1PqtN+wQkbxSWYfIFIcwZgZdO91kx4n1LgyAqwAcSs8gJCBPCsUzi5gQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554195;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=9y15NA/qU69dKvI+cvJMdyoNyBiWXP5pfyexCIM9FfI=;
	b=iy3LgMHTCKQKbfRATGzKi9Dkh2yvRzHeJVdNFWor3ZGO1bA4/+xFItqAtwRfRhlzNWYn
	 Vh1JRuNzaPTGWallUCy7AiltzNIUNBgaJJkmuXqs4atCNkd6zHgAZEbOlPb5ZHLwcl/ny
	 stj3+LvdkfIPqYU/TGbFDJTG3P/Tm4Dq2wzW0xmnll24lcAp2AJDRCv04ykE2n46+W+oR
	 lR/Em/ERVk7GG+SrWPEzIKGoc3GR3FZ19QIG4pa9O1uSbNUbj/es/b4yxMa+SHg5oJA/V
	 US6vcyABv9dapxeOnaOBz7UiILHXk4ZkjLZoRI44ianEapx9oI2IPWEHGwvlWEKP1ag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798554195;
	bh=9y15NA/qU69dKvI+cvJMdyoNyBiWXP5pfyexCIM9FfI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=e5WN5IM0kbZsaognCCpUYKE3jRL2gaaSgJ7cq3/945KFEcj06Gxa90JTMl0t4dlZe
	 MlUtqU0yrBKiJYtL4amX4rUlqoRYxMt11Cu0zOMZ/XUMWDI7uPuShSwL7nxR3kjJN0
	 Ji8SUbtytOByPBv3A+GL6nURdjSGVDIYsrPjrqG+XI9gXsul/du55ehG2oQUoYeeSU
	 qictlI1S/5nIg/p60SUBZwTxe9ODGYQXwN5OfoBTkYr1vE53IOJIbQu9f0QW77zMoE
	 aeW3hWLy/GHEhL8StEOdeaiUgENVAmrVkwT0GECyzgkLKKmhnrHKZOpz/5zjljErlD
	 SBzTV1uHqEc8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C41780C43;
	Tue, 29 Dec 2026 14:23:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E997296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E8B066069C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LmqA3ThcXtQV for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:23:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AA93F6068B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=I2l5m1yS
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AA93F6068B
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:03 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so45833575e9.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798554182; x=1799158982; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1eY9VXdIIONqj0lyLQVfjgrSWNSCIZRKavAIHdmxpqs=;
 b=I2l5m1ySoC4ErMQCcJhxSmsucysOUbQjcGujWKfcljipSDVJqWOUV6BPFEiQTojHRA
 lJMVtQMsDkMRcaGuME17u0PPj2EWPsdTN/WhfpoI1BwA/vZL4Av76BUGumkqQNa6hM8E
 PputsELZu9ZKHYbx6yYH9gdllrZLREyweElQorZHJdzty+eJEQaTOBImC+Yk0iYu1f86
 WXdMGorww616VPna7OtBmb62F5kvCs4swUJY4FLJf+j3d1VIKQZwJ1FVZqmHXpc+bXJq
 Nh0UFJlUyq7Ejq+lvy5CWu+eRLqrmmzlSPefC7w+vJVYrF7tz78uegl6NlzCC2kox7xI
 dVKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798554182; x=1799158982;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1eY9VXdIIONqj0lyLQVfjgrSWNSCIZRKavAIHdmxpqs=;
 b=L05t0Vvytvr6NzpyymCwXWtWIezgWf+QZjbFnY54YeiGINf+lQ+xX2ItG9CTdiekFy
 BmQVsKBv/Nw/FHk1jOSFIbL4v9pUvGMuOG6CC/1hI4U1t5WfDB/6JsnuoY2PXSAtvtUJ
 66ZvpWujqmxpP+olejhJfp8bi+Mx8HXGMwVLsnzxIWWxNQUK1Bdl0s2I7pgtgdakpqpW
 OR67fbs8Pgjm0gH1TW++hBu8zjTFfUcRDm60ayX44nW2iNwP8uftIgRg+i9fblfGLVw+
 SKYNpx/PgAj4F8si5w+WQhtonZ70h91WUVICwDGNEizGA+TUgnDw0hHz/CCmhIGITavq
 s4RQ==
X-Gm-Message-State: AB4q+uE0J7TyFKVAStBBf9TFt/oHtqphkSpqhsZEPMZYxj2MSpAZFSHc
 GU9R+58mtOgn/zjOKTBm3nCL0Q1Y7gsHFwHfmAaZPjvNGzf1zNEAHZRm98tb1axe
X-Gm-Gg: AZFdTZfChjKXM28aSMJWloAROynCbrwv9zhK903ylU5N6uVb7bLD8elwZVBFaZblCYG
 fN5PFVhpAjEWgnLeYJZSZypIab3RJS12UUepPV2YLGXOUkqkOurJc44uaBjd0UZTxxpBlh8vvdG
 nuSUY+fTBMWPPFKOv9JqQtYlKwRNXndcmr4BcG1F2z/Curp8aXZhFo0/Qze8+hw6AtWKae8CIui
 p81mgJ1Vjfs4P3Hsx8O35nHd0ZffEbmiIsl1PSpe4qJZlB1pocX2P8b35aqHfhbY890W2gHUgMO
 dq6FHQArEOwQI4MBOflQ3/wLNIrIktuLtCOjrCfLEl3NGoU3fIqROQT1RjLVJ0ayoLxss1Ue1MJ
 RQcNesnCIZCXKOioWpFjvbxjhCKaEFAdKaabTGLI0icmsqAYie0R39CJ1WZAAdNxv30K+dQfkZD
 q1U9CF5O8zr+ecqBwIBVEcNjdNphQYFE7AVugTuAsUfXWPt8HHVe05irmgSbebFVvghilUxIA9P
 yVjtWR9JqsZTrN5ATOKlwpCUBG9YqJC21EomYglBIs4GMjvf7E34n7r6uOg+slE7yQMI8GMj9tb
 bEbYyxJIVTTs+aNvZ6U7aKk/xAkQdCs2HQYYmugikUFtDYZC6iFbi/r2mwNeUG48t6ysfkxNWV5
 PZmcguvJ4S9mePYR2JQ==
X-Received: by 2002:a05:600c:c8f:b0:4bd:c862:b810 with SMTP id
 5b1f17b1804b1-4bdcf8a0abbmr364059395e9.13.1798554181977; 
 Tue, 29 Dec 2026 06:23:01 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bddfe1fc2fsm303734665e9.0.2026.12.29.06.23.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:23:01 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 15:22:48 +0100
Message-ID: <20261229142250.562226-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229142250.562226-1-angelo.compagnucci@gmail.com>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261229142250.562226-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v8 4/6] package/python-matplotlib: support Qt6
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The "qt display" option of matplotlib needs the Python bindings of Qt.
Until now, it only worked with Qt5 and python-pyqt5.

With Qt6, use python-pyside6. The Qt backend of matplotlib finds the
bindings at run time, and it supports both PyQt5 and PySide6.

Qt5 and Qt6 cannot be enabled together, so the option selects the
bindings that match the Qt version of the configuration.

With Qt6, also select the widgets module and qt6svg: matplotlib uses
QtWidgets and QtSvg, and python-pyside6 builds these modules only when
Qt6 has them.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v7 -> v8:
  - Drop the OpenGL dependency, as in python-pyside6
  - Select the widgets module of Qt6: python-pyside6 no longer does it

Changes v6 -> v7:
  - Also select qt6svg with Qt6, and qt5svg with Qt5: matplotlib
    3.11 imports QtSvg
  - Rebased on the matplotlib 3.11.2 bump

Changes v5 -> v6:
  - Shorter title, was "add Qt6 support to the Qt display"

Changes v4 -> v5:
  - New patch: the Qt display of matplotlib works with Qt6 too, with
    python-pyside6. With Qt5 it still uses python-pyqt5. It was already
    in the second v4, sent by mistake

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261210151112.2421995-5-angelo.compagnucci@gmail.com/

 package/python-matplotlib/Config.in            | 17 ++++++++++++-----
 package/python-matplotlib/python-matplotlib.mk |  6 ++++++
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/package/python-matplotlib/Config.in b/package/python-matplotlib/Config.in
index 8aead0660b..6b827c8df2 100644
--- a/package/python-matplotlib/Config.in
+++ b/package/python-matplotlib/Config.in
@@ -37,11 +37,18 @@ if BR2_PACKAGE_PYTHON_MATPLOTLIB
 
 config BR2_PACKAGE_PYTHON_MATPLOTLIB_QT
 	bool "qt display"
-	depends on BR2_PACKAGE_QT5 # python-pyqt5
-	select BR2_PACKAGE_PYTHON_PYQT5
-	select BR2_PACKAGE_QT5BASE_FONTCONFIG
-	select BR2_PACKAGE_QT5BASE_WIDGETS
-	select BR2_PACKAGE_QT5SVG
+	depends on BR2_PACKAGE_QT5 || \
+		(BR2_PACKAGE_QT6 && BR2_PACKAGE_LLVM_ARCH_SUPPORTS) # python-pyside6
+	# Qt5
+	select BR2_PACKAGE_PYTHON_PYQT5 if BR2_PACKAGE_QT5
+	select BR2_PACKAGE_QT5BASE_FONTCONFIG if BR2_PACKAGE_QT5
+	select BR2_PACKAGE_QT5BASE_WIDGETS if BR2_PACKAGE_QT5
+	select BR2_PACKAGE_QT5SVG if BR2_PACKAGE_QT5
+	# Qt6
+	select BR2_PACKAGE_PYTHON_PYSIDE6 if BR2_PACKAGE_QT6
+	select BR2_PACKAGE_QT6BASE_FONTCONFIG if BR2_PACKAGE_QT6
+	select BR2_PACKAGE_QT6BASE_WIDGETS if BR2_PACKAGE_QT6
+	select BR2_PACKAGE_QT6SVG if BR2_PACKAGE_QT6
 
 endif
 
diff --git a/package/python-matplotlib/python-matplotlib.mk b/package/python-matplotlib/python-matplotlib.mk
index a1ab490271..bab3c55c3d 100644
--- a/package/python-matplotlib/python-matplotlib.mk
+++ b/package/python-matplotlib/python-matplotlib.mk
@@ -29,8 +29,14 @@ PYTHON_MATPLOTLIB_CONF_ENV += \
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
