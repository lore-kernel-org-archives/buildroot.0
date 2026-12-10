Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4307F606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CwcqDDA4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EGLDpGNW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 227F380CDE;
	Thu, 10 Dec 2026 14:33:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uRpxlicsr3fI; Thu, 10 Dec 2026 14:33:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1BD0E81E63
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796913181;
	b=HGt8w9cObPq3s+4pMV7gbriVWtdXiOfgyUfLrO3+qUs8V5eMnWMPkIjIRK3pFi5NckBx
	 lADbLEjLBJp2zAAxaCZ5xAqoQANPkwgOh6INLO80eV0HZoqFrAq+3XksSknCzvaERKF0B
	 xjqDyg45TNBKSC/34bQPI3fd+Tw3Nf9BYRBr83OMbSi+zCD1TdftOs8BXSTNa/lUE13Ox
	 3BOsphJ+2hADOzPRhj7pxhSPrXxrOB2iZk/9TZO4NRqx8W127SCAz+Ta5lSLBkKgQiXCO
	 KGOPuhv8JqkOHjYHCdfeKOkz16FXxkj6JuVL+iJqko2aA3oFZ0XqQwxvBCNDxtqs20w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796913181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=EiTtDaFmWOEIX70TH/nENQlJ4tAabkPcyCIEXbDcXfs=;
	b=R/cuHdoz34jt98QSncs2i0KyHjxu6JMOfArAkRJ6T0ugu+M6n2sFocOXTD1ne2fFsWbU
	 4SAQmbyChOtm9IR4GSAfvhvsWxwh4WEgNe0EVEVzLnZ2s2CNYCFNEt3eo02S14qeSIzB7
	 OeagJ8lcDWqpiDNBWqTVAoDPxyr+FA/gUAOf1ePoQkINY5KThCd8ZmEIoMhwhiwr7G01/
	 St/M/DXoO6eb1H6wUOQvH4yhtnaZftDb69XAwDCcUPsNaj7LS933tlsuzVyq4Slh1aXs0
	 bSi/GNPZb3IBSTkAuYsH23Fsfiyk1CMiJ1YzLXZDHZayg7i6d2USOm3AwXJPKSoe7VQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EGLDpGNW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796913181;
	bh=EiTtDaFmWOEIX70TH/nENQlJ4tAabkPcyCIEXbDcXfs=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CwcqDDA45FyGQKAOhVOoUe8yJ0JN4wj3q/PeRmz1od/tA4iIwSXCVzuZQEZ0+j34L
	 dfEg33mG1yK8QP/KQBdPlUw/RjLtRqMtAMbd5XmpRznfTRbt5appSstFy19kjusEDN
	 Z7ksv9lGAW4Hab9z1DGwozrxPlWijY1OG/+vx3H4y5obRr//wE/wFTJgykPQmwYBsK
	 Bpr6pvJXBXUYWvqioeIZ0rWwYeuSHfm8cVT3WN4IRECwEyM89pTSQTo5NVNoBLGRJ+
	 3ktGzjI9gYcK+tg+MF7cm/17lNyFnKQPGlGGn/k30uJcKOgULS4+VY97ACmHKFKduO
	 6zevigEl0AvlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BD0E81E63;
	Thu, 10 Dec 2026 14:33:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B8342317
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:32:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AA42B81E71
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:32:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GcKsfSJAVtcn for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:32:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C31C080CDE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=EGLDpGNW
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C31C080CDE
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:32:53 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bfCVxd6AI6VShbfCVxXIpZ; Thu, 10 Dec 2026 15:32:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796913171; bh=TMzB3y5yQxvdnq9rgBbZvEXbP+w4Mc3NjHQZQ2cvN+s=;
 h=From:To:Subject:Date:MIME-Version;
 b=EGLDpGNW7YEsm93BwXns6jN+OOTFH67PygfOYBj3L5ptPWFSEOyLRfSUwkZzCeBuk
 EG6osBtouu52+JhLXC3i4yaDBxapoJChzPc+oBPwNIHI8DKUpOeGhbOzE1S5E54mjK
 P2VjUdBpev/dn1E/j3pm21NVKGXDw92rqz72ChvSB2qJi8w0Dg81VcVrkEn/VIKNEZ
 Zj94NlIoEGgWYl+F6USsAGaSun1kwbf9W3iNvFQ7UuM9dN4kMEUsb/SsYU4nqO1SSj
 T3+Gj2zF4DTxKtgDunQoBwC/erh4OrozKjwEaXHasBmU8gz2b+q9L8xCl8EVR23IUB
 wiqyaHVpt7foQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 15:32:51 +0100
Message-ID: <20261210143251.1532743-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFCtG/HaRAkaosbfac/D9QBFrRfHx1dijijQ9CcqMOfjZHu/0hXzrkQC7VuZQ9sVG3sxmuTk3H8h+yi300xrrjtP9TL4QxS3W8U3fhLEUK6sJvICq+Ot
 z/+MsD0ZEmmAqk0eSoVFwE6oBalHYfzu0N2GfDGbByrQeqd2IlPh4qIUAx/FWZzcahrLFYv/64YPEuvDVodL5AlHJijtdsFtYt8CMtF2xoatB25/eis/5zol
 Rr3vyv6PBf1w3dMtsreRO9S8JClVbu34OxOyKqHTQaV2ll5ThLfOHYOWh9Qzf6F7
Subject: [Buildroot] [PATCH] package/qt5/qt5base: fix parallel install of
 the dbus pingpong example
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,T_PDS_PRO_TLD,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With BR2_PACKAGE_QT5BASE_EXAMPLES=y and BR2_PACKAGE_QT5BASE_DBUS=y, the
target installation sometimes fails with:

Error copying .../examples/dbus/pingpong/ping-common.h to .../usr/lib/qt/examples/dbus/pingpong/ping-common.h: Cannot create .../usr/lib/qt/examples/dbus/pingpong/ping-common.h for output

ping.pro and pong.pro both list ping-common.h and install it into the
same directory, so with a parallel make install they can race, and the
qmake installer does not overwrite a file that appeared in the
meantime.

Add a patch dropping ping-common.h from pong.pro, so that only ping.pro
installs it. It is the only example of qtbase sharing a file between
two sub-projects.

Fixes: 467ea8c2ee1f ("qt5base: add an option to build and install examples")
Fixes:
https://autobuild.buildroot.org/results/d56/d56fd516f48e385802dcd6204f22408e12765762

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...fix-race-when-installing-in-parallel.patch | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 package/qt5/qt5base/0012-examples-dbus-pingpong-fix-race-when-installing-in-parallel.patch

diff --git a/package/qt5/qt5base/0012-examples-dbus-pingpong-fix-race-when-installing-in-parallel.patch b/package/qt5/qt5base/0012-examples-dbus-pingpong-fix-race-when-installing-in-parallel.patch
new file mode 100644
index 0000000000..e154224985
--- /dev/null
+++ b/package/qt5/qt5base/0012-examples-dbus-pingpong-fix-race-when-installing-in-parallel.patch
@@ -0,0 +1,40 @@
+From a1f42a14628f749a58b07ea3819f34bb2fd72551 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Thu, 10 Dec 2026 15:25:05 +0100
+Subject: [PATCH] examples: dbus: pingpong: fix race when installing in
+ parallel
+
+ping.pro and pong.pro are built from the same directory and install
+their sources into the same directory, and both list ping-common.h in
+HEADERS. With a parallel make install, both sub-projects can install
+ping-common.h at the same time. qmake's qinstall removes the target
+and copies the source to a temporary file which it then renames to the
+target, but the rename does not overwrite an existing file, so when
+the other sub-project has installed it in the meantime it fails with:
+
+Error copying examples/dbus/pingpong/ping-common.h to .../pingpong/ping-common.h: Cannot create .../pingpong/ping-common.h for output
+
+ping-common.h only defines SERVICE_NAME and needs no moc, so drop it
+from pong.pro HEADERS: it is still found by the dependency scanner and
+installed by ping.pro.
+
+Upstream: not applicable, Qt 5.15 is no longer maintained upstream and
+the KDE Qt5 patch collection only takes backports of upstream fixes
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ examples/dbus/pingpong/pong.pro | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/examples/dbus/pingpong/pong.pro b/examples/dbus/pingpong/pong.pro
+index bc78730..fc8c7ad 100644
+--- a/examples/dbus/pingpong/pong.pro
++++ b/examples/dbus/pingpong/pong.pro
+@@ -1,7 +1,7 @@
+ QT -= gui
+ QT += dbus
+ 
+-HEADERS += ping-common.h pong.h
++HEADERS += pong.h
+ SOURCES += pong.cpp
+ 
+ target.path = $$[QT_INSTALL_EXAMPLES]/dbus/pingpong
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
