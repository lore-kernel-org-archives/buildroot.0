Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69F0606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZuZIB/Qa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 86E2460B75;
	Thu, 10 Dec 2026 21:43:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id slo4V7VP7cCR; Thu, 10 Dec 2026 21:43:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9BAC860B55
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796938992;
	b=tg+RBNS3Pz9QqTr1wTSLvSErNgddQAx7/A6u98Vwofq/XxCMAU2tAsqPJ34XjmvEnFj1
	 /f0Ebu4U6vDBLX/EraMiD1OoYVh6k5f1AI8sbdmZ3nSUpy6nYBgvE9ouqOlkI449TkXWs
	 QVzVJirmEJHXLniG3HycLwhOpMPcs4FAl2//pY0SlNCvGpMYKbG2cMKLgyam0isQzUdEM
	 Jfe/VToZ4ZlKt8z/3ky1LiX3/tnUbFYPMaH4aJhMbDKZGWKyEGtqNb5oBp1PEyjJFkDem
	 CK8iN9SnctlO+wQL532hZpt0oHJ8CYqhVqFFg+hw/izPdpXeY9PPEl43m6OqbwrfyCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938992;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=D4r350802lZ2z0m3UlAIYT7J81K0SGUBg6OLYdhQrT4=;
	b=FVla7608UEsbe5YB13F0FFjxzaH4FPuZcZNFsT8rM6s7lQCuoH9EjH6xdkmWDEcCiB6y
	 fZy9j+5ZQCuDK7ZzwqwlqnTSyWn1Y4bKvP6SfX1GCFEozVU72Hx2TX4z1aZLyy0e8EU3Y
	 9c8GPUW/v9I+y7N+aAun2NUgAYMqDz5MJS6ysne1moYWMQsEBuIj2FI3nTD20WI6eJz6t
	 NwCQjRr3ovhfU+SrnjSjsq4BpxtzIqnuMvJNe48HBLj5DuTkAJv6MS/mnoHcRAk9bW6UV
	 7g+zPhqjVE9tckknIeE8lVdNkESsOW9AsV7SeJdyZNYPadjVRBtF2Q94aGrF8wHGGYg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796938992;
	bh=D4r350802lZ2z0m3UlAIYT7J81K0SGUBg6OLYdhQrT4=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZuZIB/QazRYvlwgy73Yh8wvZ4TXZzGUwecFtEnD/WG3BgcY7xRjIMK9nUcDhVnHjc
	 ZZr+qk3FMrx6G0++fKoQrGLiJaDmX3D5DGTPl1UDvG8g/NU229f8RhLsuYIFohRrb8
	 vHI+CANY1aBR6Xk/RhZX/uakvnEkAoz0lKouqDVMDsS6F61ULTzy62tZR8iWbDvRGs
	 JzsjDMNBYPajnbgQyH5XeINZ0vY6BS28H2SxwZTUNf4aT2wAs9D6Pa2ZSUOCnN0RpY
	 UlX/sovJCKSUOGJD1HPlCF0CxD7kJxNYiG7lHh7sJWDuMvkkYmIHu0NSjDcVDwVml6
	 VI6tGw2ursUZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9BAC860B55;
	Thu, 10 Dec 2026 21:43:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 26133426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E053C40CFE
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xAQ-AXRTCsJf for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:43:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2293040CC4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2293040CC4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:43:04 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796938982; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:ej8vXwMfGRmaFSewbhZVK18aCH0Z
 4RkQKkBMku9m4VkZDs/x8+Fc2D2SSyjzCx1ht0QUQrcyqde5dcRZNTlZ87zV/hKcNTE5MIrWuii
 yxML9cl15uoa6qxDgdwxncrEJc7FCh2y67ZYE6yIjJszizFf8+mTQVY3Gr+vw3X2SvL5yxW0b7x
 sA30toD4ljta2b1eiRBneSmSWD1lfouoBdcrnwpzVgwXrgNsKIhmaZwiwas2f1qULjpIP4bukV/
 1/Yo8JhdyKFxs5K6LlbJ3YyOH+xpapUzQoj2B40p8P2WYBbf9mMJSX04MD2nPQZdBa4hCos9J15
 YoM8wuXrImWIww==;
Message-Instance: m=1; h=sha256: J1zNTyzpm8+xnVdkxHKdHV+eRfP52pjECzaZIUCyJEo=:
 XnBmbbuzKuI5nq2csMAThPQCq9qwCKqAAdfaBXJTNg0=, sha512:
 h7+RJ05BJMt1XaPPLAumQLMzCIrbh7J0yR8sUPsnu3NM1Mm6tg5sQFwvulTfY5JLW3Q0j14Vyhd/BR7ybrKk+g==:
 tqukUdG/zkPIBOKgT7ghQe2vYWRbxa/Un4mmQ+uX3Ux278diD2CC8vFX3Ehe05C8OwVkIgKMIW2BPTDEHVYQ7Q==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MZkpR-1xy87H3Uff-00OpVY; Thu, 10
 Dec 2026 22:43:00 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Marek Belisko <marek.belisko@open-nandra.com>,
 Simon Dawson <spdawson@gmail.com>,
 "Yann E . MORIN" <yann.morin@orange.com>,
 Peter Seiderer <ps.report@gmx.net>
Date: Thu, 10 Dec 2026 22:42:48 +0100
Message-ID: <20261210214249.2200055-6-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210214249.2200055-1-ps.report@gmx.net>
References: <20261210214249.2200055-1-ps.report@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:34Dx+067K943ZRNxRiFFXTMVZlEOdfLFtSAM2oHcl+ha1qcAcNz
 V88X7ScqsHq7ZrXK0GoOsLaoJaruuSM+fgCVaH5SCFL16pXVbiv4iUzgbMWbLGxKRoPkDq/
 a6SWVgwNnlhnaYhTXakj/M1TfRD7il9IYLNLa63QpgRoVI91dvthizvC8PAsoyEbT+sY7Ik
 MIcWfTgb8sdTq8myQE32A==
UI-OutboundReport: notjunk:1;M01:P0:qGJiT/665V0=;5WHsr5TmwIn4xfZGnaWBY7WgxgH
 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
 N1Xx45Xsi8dU6lI2VxeGvBdtcxz6GRBEIhbbGjXs/CC9zSbkXies9qsjx4r/rBn+LkWPZaVaO
 Mp/cwm7UNB+osI+4mos3CloE787nskxpni08WZMDYAC2EwiXQZE9CrX2B62ru1rM1543IaqLf
 QaTjQn1lBK/+Hh6IMSP3J/IHobTT6jJShYrWETAna+RonYfKFX8Zr9JnztlRrCNYiyOKrQola
 vZOomPkJW9X6Ik/rvCTyb1Myc39TaoRa0otsnJQyc0NYxxh5Rq/ZuoUcBlqP1F5y2cRJv6z3J
 9Dzn4o1a0ckibnWRO8+FcpydQr6agYONfYaUvDbxoIc9dedu4GtZ6rkrXSrlpZM4xLlTU7tPH
 GuBFOj4enH+v5Nuh+p92zMsYH1ulDErrvuXAsyAUKYrH7jqRdNIAU/bpscqnxMQwqK2SwLQIO
 JkXc0TbhLARNHVoaKn/hXxKr3O7wqOcO4+so4lUg5o6aRJewTkFPZlXG++A7imt9cqI3TYAf+
 aj3gSpwKeFkABvea6LgYRJsR1CaJ4WNtNvgvYM3b6V9qlJVLHXqeE0FKHuKIfIqiQnF0exEV+
 TfWzpVHDlRyC/WPhRFm7CbAzoVXKjemkbiafwfcjW8I5G6Xn5l2ZDEXFU9SRAatkjFNuEZrND
 Z5AsRsAKArWOk8zAPydCIgr+QAUKIcK35fcv3AGi3nSA/9sIStvWVC2op6O803E/D3TbujmvN
 J21l12ojwpwoI/t+mTdOI6oW9IvWI/0hrU4e9SNgbfGDnTt8kru1Rj45x3BInk8MAduInu27u
 Ltg+oUxwheTXKuCwFeZVYWEpJnxIBSA+hnePg6lUht8COxLWEtOXVHR6TXEkxQGopW2pTxq3z
 hW99TUiKbOZ9d6vbd4b6vbr0yqqdJgO10XYfR1PhYC+FkPLOAKyBEQ136SmMDji1XZG5JDir0
 ZcwQ3lvs5AlZ4I3AigyekX0CCEKc+ndR0d9IgRQFDlcTl8rQ+3YKzCUQG4fMcteJ5twg7TkXc
 RtI/S0MbhK6XLdWTj9m9gCOsSGtIMSH8mOkBYqAHMBgRDHR/2z/e1edDFwgM3w5k5MGxk/Qw/
 bYglc0myd+caBDf4xQ02OZWmM/vglNrWHEr1DId8Qv/X+rj2OwclSuc8pZOb5WqCQmrMGqTII
 HGDCg2V5NCQfIS54URwJ62AQDItqLfQGCjH66NpcMSmmJc/n4fFiFbGyt8kbpRu+v0NG/5dj8
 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
 7eM=
Subject: [Buildroot] [PATCH v1 6/7] package/udisks: drop dbus-glibc
 dependency
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- drop dbus-glibc dependency (dropped upstream since commit [1])

- select/depend on libglib2 directly instead

[1] https://github.com/storaged-project/udisks/commit/76c47192bc1fa14a54565849a28e8fbc11fa15cf

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/udisks/Config.in | 6 +++---
 package/udisks/udisks.mk | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/udisks/Config.in b/package/udisks/Config.in
index 8e772cccd6..ac0009f7e6 100644
--- a/package/udisks/Config.in
+++ b/package/udisks/Config.in
@@ -4,13 +4,12 @@ config BR2_PACKAGE_UDISKS
 	depends on BR2_PACKAGE_HAS_UDEV
 	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_7 # polkit -> C++17
 	depends on BR2_TOOLCHAIN_HAS_THREADS # polkit
-	depends on BR2_USE_WCHAR # dbus-glib -> glib2
+	depends on BR2_USE_WCHAR # libglib2
 	depends on BR2_TOOLCHAIN_HAS_SYNC_4 # libblockdev -> cryptsetup -> json-c
 	depends on !BR2_STATIC_LIBS # polkit -> duktape
 	depends on !BR2_OPTIMIZE_FAST # polkit -> duktape
-	depends on BR2_USE_MMU # dbus, dbus-glib, libblockdev, polkit, util-linux libmount
+	depends on BR2_USE_MMU # dbus, libblockdev, libglib2, polkit, util-linux libmount
 	select BR2_PACKAGE_DBUS
-	select BR2_PACKAGE_DBUS_GLIB
 	select BR2_PACKAGE_LIBATASMART
 	select BR2_PACKAGE_LIBBLOCKDEV
 	select BR2_PACKAGE_LIBBLOCKDEV_CRYPTO
@@ -20,6 +19,7 @@ config BR2_PACKAGE_UDISKS
 	select BR2_PACKAGE_LIBBLOCKDEV_NVME
 	select BR2_PACKAGE_LIBBLOCKDEV_PART
 	select BR2_PACKAGE_LIBBLOCKDEV_SWAP
+	select BR2_PACKAGE_LIBGLIB2
 	select BR2_PACKAGE_LIBGUDEV
 	select BR2_PACKAGE_PARTED
 	select BR2_PACKAGE_POLKIT
diff --git a/package/udisks/udisks.mk b/package/udisks/udisks.mk
index a9aed89563..6783042dbb 100644
--- a/package/udisks/udisks.mk
+++ b/package/udisks/udisks.mk
@@ -15,9 +15,9 @@ UDISKS_INSTALL_STAGING = YES
 UDISKS_DEPENDENCIES = \
 	host-pkgconf \
 	dbus \
-	dbus-glib \
 	libatasmart \
 	libblockdev \
+	libglib2 \
 	libgudev \
 	parted \
 	polkit \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
