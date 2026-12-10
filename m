Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7332C606A330
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Lh8VROcd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Og7zvBfc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B0C740BAB;
	Thu, 10 Dec 2026 15:11:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mWENnzHOOgkb; Thu, 10 Dec 2026 15:11:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5AED840BB6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796915486;
	b=kpk4NTIWirsHJozvDLRIb/7cugxkWhuzgXS3HldXjfbxQsM1bZaXNrEjyC2z5GlZRTH/
	 HbOTdOHjSlV+s7p4XffA3XdpynjdXYV85/02vQSQ/uDNle4PN+usPOANrvZe1UnmOWDW7
	 XgCIv+QxruY/NAypjmI5qDeKS+ssbUdTgSclkk6pH11oykpTZNKqJrEPwM4uanZtnqIxO
	 9h1ixB/Zunq2eJYBf4Bvn3Q5kszBaHLXaTIO2r3/e0+6HhBIhP+ZWkm8TwPprHIais8Q7
	 YSAoxDVDb0M7FsEMBM2zi6RKEWhD78PSHl9linaBdsqwfukvCMZ6Ng4/Di5cZyBLBWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915486;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NMY0byYDeMLPIoUN2u9HlOvqSWIuFCp+CRdjmVlhs/A=;
	b=UUO3AwKX1HzZI/3Vc8KM7billkBhfPe//zUsYL3NjW4gYvJcE1FRvGZ6T8ZPmX1622Li
	 xqfMhhDTGTgpWeQvGDXK10p8NyB215uPWD+xO3IEWsBYODgT5phX9hJGMiSvFTlDjLBLv
	 pIV9x80Rb1uJ7yNWcJBjj+z85avVBSWYvv8fy6PzZ6MaP05432y521LID3tbpXEJBrWbe
	 XYjvToGyweRmCeiMSPpzbpXDp0ORADSnO1DnssPMFIABMzX44DNt6pgzcBBhIOiK0d4gm
	 JalIfATuXs93/8P+FyWAMZpWd59A3Zy7g6ZDE8erkuYChIZmdA41kwnlCuhm/40rj4Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796915486;
	bh=NMY0byYDeMLPIoUN2u9HlOvqSWIuFCp+CRdjmVlhs/A=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=Lh8VROcdCVnqKg9NgOSGNq4qglFOgFj7ps+Lo2IuAHXMn7sg/0Au4jlEs6k0v4ps4
	 sWuO2f0YdhxTZsQM/T3uHbyhzNIptoIlAVP1JK339ZhBEoqTi9y9QGO4DJG70VfCDI
	 xnHn499jwiBwgkSbwHcZJPzQUfG4MOu0I3HJi8fka1IR622+gZvgw4ytuab5LbzcAL
	 U30uo9k3+oPP9uvaVUTA3gCz8An4sYmby6VDfoOYQYMDFF924KjahxMH9JEaSYmZBv
	 SaZwSGng+T4kGOgIHNyxAC7pu/NMZPVBIorWn9dYlNNcElePzH1Jqk3F/cJPKRSzH5
	 u/H9oDKZr6OBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5AED840BB6;
	Thu, 10 Dec 2026 15:11:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A0B06478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9E0F060A9C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ypfw_mh6FhVb for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:11:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A681960AC1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Og7zvBfc
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A681960AC1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:21 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so17452315e9.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 07:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796915479; x=1797520279; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6ZkHbDjREBCUg6ehgULC/LUf8xP4/aX6TQ3vSXYFcqY=;
 b=Og7zvBfcwlX/881FQtViLnsQP82VamznvuTyLLyN6QfSiix8D0XwORFN6x133Qxt2P
 CL/H7SzEgKUE2wXTr0FqyNQZvw+0FIS0r4OV/nCxV9VUnRIns9PcIb/GYdsNro6UGFGS
 dy7Ozw/Czls9VsKds+gJgYAQ2xtl8o4KgJdB6CORrA5otZXz54XiFLHT/k8jvUtHrPXs
 Ldnk3m5/xvVzygFErvqjZK/4LmTqWDsObIF2ygQ9iVj9cSV9tfRmNaFM7L0AagohphIU
 db3OfcEEbtd+hzwV0D43/0ld7PIZqfNIaBKEqfmRUaPTpPtRAjWozuU5fMEIHH8U8ieC
 WfvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915479; x=1797520279;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6ZkHbDjREBCUg6ehgULC/LUf8xP4/aX6TQ3vSXYFcqY=;
 b=C6Afz8NiFz17/56fCMSuvW74yl4iDtGN6Z6FiCU9tsqBRI/ukSt7A0VoeLLPA8Z2yP
 AURu6jTEHRZpOU6W/z2POLiW8fYRttkcJp6LlNh9K70ofeia+OeHrJ9i1MWzBdPr2w25
 gdVOvJ5rpn0o8lskd5i3EzEwb/kp1235ztkvRbsyic+5kxYC1nC5/0dkBRfj12qacxty
 FlDbJhHSDigv1az0pJ4muMXqDY5J1+p8kAHfmALOBAw9g4C3uUGyZAjAT5cLV/Pw0WnE
 Lt3RCGfrTykAtE7FHCxWccxOcfIpwgWkF/Vj2jD6e5OHRurGc1nbDEQqN+jwWAqVdaGp
 8uDQ==
X-Gm-Message-State: APuU4Z+tqdGZqdCCOlNqQxDSEJDQ1Sp+/+8BRQC8rT0sjTlMSR0c7fmI
 AlGuB2fXsEbWIRdlP99tyD1nMNrGd9Cs9chU3D2tHCcjL26t7TSNIoBsMOyTR6Sa3mQ=
X-Gm-Gg: AZFdTZetXrf6+SiP9vgpnaQ6NjFGW4cebdGoZbQNucoN7pJFpDCeOGX2qA8MDCjW6xT
 csnDIz8oMreHDR/cGyp+gRitO7q5H4aTn3ffKPCYUrPyDCIxHmulhCujD0h38p4xnSg3vYPWFPX
 bql1KBsa7ALVr2Hqk9NFA4oSVMPCHC+u6BU8luz1Lz+a8I0v89oTq4VLkSwKlVl+Cds7cfmQDwq
 mbYYHg9IE+zNDUjlS+pk4tK0iuKAx3gB1ezeMy/0l745JpIswFTakRpIvi4ALmjkIFnzTU44mKp
 NdCGF4AcqGNltQpQVkApI8kdn4SkU+b8WYoyJ43EtJge4TIb4RIjl8rbHKSDpzt/5shjxVfqWRa
 G6SlDThcKE7fWtQnhNOh43dnbVLMPVTD8pzS8DaWNpOSUzHMidV5Vh/qT7ETPsjeG8m31htrj5C
 kcvivPYcuJYvxp2EgVHJXr6pC+UcKGtzEOm1uqJbCxo44I7BcUWcWrpbrE9dnM3G67kjOqYbmJO
 ZF9PHFsdrFZWB1bR6l4ypVp3pRf7faz59muMidE4clalH1i5tn5kysvgY9sdFK7mUaCsSR1PJXO
 cVPdfuxIVbVNlU97srFE5NCH2wKP0lAtcjWuPI3jJp7FkmHUzvk=
X-Received: by 2002:a05:600c:8010:b0:4bc:1dce:fa57 with SMTP id
 5b1f17b1804b1-4bc1dcefbe8mr39829635e9.35.1796915479157; 
 Thu, 10 Dec 2026 07:11:19 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d6e31sm63857315e9.14.2026.12.10.07.11.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:11:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 16:11:11 +0100
Message-ID: <20261210151112.2421995-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
References: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v7 4/5] package/python-matplotlib: support Qt6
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

With Qt6, also select qt6svg: matplotlib imports QtSvg, so
python-pyside6 must build its Svg module.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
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

 package/python-matplotlib/Config.in            | 18 +++++++++++++-----
 package/python-matplotlib/python-matplotlib.mk |  6 ++++++
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/package/python-matplotlib/Config.in b/package/python-matplotlib/Config.in
index 8aead0660b..c76a876039 100644
--- a/package/python-matplotlib/Config.in
+++ b/package/python-matplotlib/Config.in
@@ -37,11 +37,19 @@ if BR2_PACKAGE_PYTHON_MATPLOTLIB
 
 config BR2_PACKAGE_PYTHON_MATPLOTLIB_QT
 	bool "qt display"
-	depends on BR2_PACKAGE_QT5 # python-pyqt5
-	select BR2_PACKAGE_PYTHON_PYQT5
-	select BR2_PACKAGE_QT5BASE_FONTCONFIG
-	select BR2_PACKAGE_QT5BASE_WIDGETS
-	select BR2_PACKAGE_QT5SVG
+	depends on BR2_PACKAGE_QT5 || \
+		(BR2_PACKAGE_QT6 && \
+		BR2_PACKAGE_QT6_GL_SUPPORTS && \
+		BR2_PACKAGE_LLVM_ARCH_SUPPORTS) # python-pyside6
+	# Qt5
+	select BR2_PACKAGE_PYTHON_PYQT5 if BR2_PACKAGE_QT5
+	select BR2_PACKAGE_QT5BASE_FONTCONFIG if BR2_PACKAGE_QT5
+	select BR2_PACKAGE_QT5BASE_WIDGETS if BR2_PACKAGE_QT5
+	select BR2_PACKAGE_QT5SVG if BR2_PACKAGE_QT5
+	# Qt6
+	select BR2_PACKAGE_PYTHON_PYSIDE6 if BR2_PACKAGE_QT6
+	select BR2_PACKAGE_QT6BASE_FONTCONFIG if BR2_PACKAGE_QT6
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
