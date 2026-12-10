Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDFC606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 21:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZoCj5hNM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Fe5tXtSD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA52D40C8D;
	Thu, 10 Dec 2026 21:24:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1jtIBcg1rMVb; Thu, 10 Dec 2026 21:24:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E2F0E40C8E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796937845;
	b=J7LS6VDMoDtAeh73gyq1+i5yzItN6ICpNPqW7XhHVwYanCO1y2fe/gfMfE1CPYm9O2s1
	 X2vzBO8+8m5o6wb5dEdO0eh2qOCvFfpsBB7lV1GRnuayBpXBL1EExfHeRPhz103FPUHyu
	 qkH9kdglc+O/CPSM9QQYfVLr3MOMxCG2VdPsuUnU6BcsAb8KM0R36L3ftsi4rsOdkdC7Q
	 xNgvwb24a2JFNvseJKfp9KW12PLPYzBj/I8rKW5TSPetVosxhmm7Tqg9O8BpdGsHJU7/r
	 IIlebIYoAt/PPWwIEJCPatbVV+9wzBk0nVniIjnXo/OZXI7wpuUyQWLHRWHyIvZ8Gyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796937845;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=rCdW6bmDZdu+Zy6CNiAz7EyMjhByokQHB5/a2lbxL64=;
	b=qmE1B10HWil76b6XLdggt8kO0jnx2MDMRahiU15P9aUJUPkTIQI+aA+J3vUY8I0xh3bj
	 7eWmB4uk/EnKr66BKrCkEg71PSV2zhMcIYXoRU/7Zj/zEYgG+E8UBD/RHzeA0yibSYTEF
	 FkS7Pwc/WIxSvoM3zjMxUwf7hZmqXGd5/HeorVih9N5eWeBc0+MxVecrnBiBUrR5kyfpO
	 cELnsdtw7vqSAQEqumCkDRvmDVhIWZqNUN6w/nXxtuhdu8I1rZ1g2sNw03FK1tdxEl1rG
	 tPfUqttx+ch0v+4Nq7z2pA74M71Eiez7wsrolXvgSa7Jndqf3XBA+pDYQ+Fb7p9QuMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796937845;
	bh=rCdW6bmDZdu+Zy6CNiAz7EyMjhByokQHB5/a2lbxL64=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZoCj5hNMSyXwWyNTxBWwwH8psQCFUUXSXNMOTJDc5ZtMKsynX+XkC7tMaFlYnLTOq
	 kCmKrQMcnlnOkyRDb7ZyTWeIoc+6UNMaYBRRQj4H5KEsNe7h6mj+0uRS5vpEAAVd1F
	 p4xjkn4/6nkTCg/TaOTKPhfqT8Hhaz6QZRECmWH7xvhpUQeXJ/logjlBXs1LjNfnxe
	 lFLcOznqO2+AeJomt9HGtk3GRHdi5tm6vHuaLBwWNDMWo08RzSjBn1FuLhBIs6qvmo
	 +vrucQtKcsiHKDDdYete42HCWdI19834XxQKEQY7TEwtTcej+/o9SS5l42OgzWvHQ2
	 eLqVMiVTjuGMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2F0E40C8E;
	Thu, 10 Dec 2026 21:24:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 222DF364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:24:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 148DE820D2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qtyTvZvxXIEy for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 21:24:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D8166820D0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=Fe5tXtSD
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D8166820D0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 21:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796937815;
 bh=Btyn/7tvayx5rthNvymlnuMsbDs4eM1WDKrnzUk8gCU=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=Fe5tXtSDZwSniSvdu4G8K9AheMcwjCsapAjhIGOMxzCyiCOaxbwGeoWmkzMIlxCRk
 uSjQCluuzDfCABR3uB4wETe+waV0iW8FoNHEFRjaGzipBj3BT2bZ/6zyyOxro3e0w5
 p4Wo9LddkZDQSy14qDcYcAvD8ttplNYtDFk4B+m21GxZZIBMPO059/Ajum1ltee1Rv
 Vzi8x9J0e8m1W1PVvIkbZaNcp/NUiDnzZgHW37QuThu1qr8Hod0FUrLnHZSqNqGt/J
 ZBq6N2j+SjKOoyb9cjPoglW0J++DB/K0bn9Tz4SXY5Vs6uThdTwBv2cEto74V3L3VS
 75z+juHh5iveQ==
X-KAS-Sym: v3:f51bdf72230551df:fdEC+H4Lsu1cQdaCAqLVnzxHL4qJelphsy/seghxYTA4G
 PpZn7Krd0BbbV+2d+WswdltMJ++HYbPvV+S1ugu9iw0L+WFX1JegdLuUp/OiiCI935Fcc+TX9D0
 YTqTCZvI7u5w45UXAX5MAGx/V+r/mWlTlpzl68NN+Y1pXWpKOPRggfOdhx0mpgLEnd2IajUQThy
 +lpZPXmsvlGrj38+4TELmN59wWkeBBklOviMpWX9GJm3rEmghbKtNrxaNV1uH2yD7FitwbZbZNI
 dD9EWH88EqApmH9TN13O/4Y+HRrGkwU6u2sQ5aDwrIBU5evcYIj77Fs5ZH6bvXuOvo5Vnsyw==:
 A04USoLsQjurDwFXfuv7Umf8OMH+q2wpTyu7/VIe4sllo7p3C6xYcdZ/gtdLEcT4wcbzlFWxtIi
 7PURs3mqgOKtR3ZjjqGpIuW5dl4xyCmBiXKs9mkiL/Vxg+RsYyhFztOKyfdTmTRc+Y6YmMJQO4V
 r31CyFHdIDjAtFJTeyNjXBDfpK7pYAZIt/T9gK33CZG/XhriVV+smz7zBg83raAUbGqLziB4yPZ
 /r7Y2BbcFA/x6oGZ6c7b1ALQIRE6nNDHeAAowqDTy8tRDMBdseoAwJqFLGyI5zXdLMcectKVAWZ
 WgEd3Q0IQm+5QLf1OIzIA55g9Cw6mN26zimImPUUheKTT3ENySBfdr75hbGLv5692lTAtdRPA+A
 xUKG6rzMWlgOM/XzpMZOiJHsu1p7QSlhyjp+NZVxwxo2tXyN3gfYsHhPEyH2BC4VFdQ6vELkbpx
 YT+u8TsbbgCp+qgT9OythDUlHMofASv+Cf2+3TJ+QGOyBKLMwZyNILf0/hgDo3xALXulBM+d30W
 bipZ2BcnsM5XVmjmVjXfzQFiT8Z5p4vkqe2FyvTQlzNhKbcwylfyxP1Wy0kNeohCkURkZR0QIkV
 d11E6A==
Received: from fli4l.lan.fli4l (p5b3a086d.dip0.t-ipconnect.de [91.58.8.109])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 75E1CA4C5B09
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:23:35 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:43912)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xblbz-000000002MN-0rax
 for buildroot@buildroot.org; Thu, 10 Dec 2026 22:23:35 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 22:23:35 +0100
Message-ID: <20261210212335.3704708-3-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210212335.3704708-1-bernd@kuhls.net>
References: <20261210212335.3704708-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 3/3] package/kodi-pvr-iptvsimple: bump version
 to 22.7.1-Piers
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,TVD_SPACE_RATIO,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/kodi-pvr/pvr.iptvsimple/releases/tag/22.7.1-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-pvr-iptvsimple/kodi-pvr-iptvsimple.hash | 2 +-
 package/kodi-pvr-iptvsimple/kodi-pvr-iptvsimple.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-pvr-iptvsimple/kodi-pvr-iptvsimple.hash b/package/kodi-pvr-iptvsimple/kodi-pvr-iptvsimple.hash
index 8a390cb5a1..c43a50fc95 100644
--- a/package/kodi-pvr-iptvsimple/kodi-pvr-iptvsimple.hash
+++ b/package/kodi-pvr-iptvsimple/kodi-pvr-iptvsimple.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  7efb36a0c48ae1a16fec14d1e705003c22abf13d2a318448ffb122fc0afcfa70  kodi-pvr-iptvsimple-22.6.5-Piers.tar.gz
+sha256  08e3045b34dec5cda93089e170c3df398b5aded657bb86e5bf79c4f388b268e0  kodi-pvr-iptvsimple-22.7.1-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-pvr-iptvsimple/kodi-pvr-iptvsimple.mk b/package/kodi-pvr-iptvsimple/kodi-pvr-iptvsimple.mk
index 2d35a806a0..776517e20e 100644
--- a/package/kodi-pvr-iptvsimple/kodi-pvr-iptvsimple.mk
+++ b/package/kodi-pvr-iptvsimple/kodi-pvr-iptvsimple.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PVR_IPTVSIMPLE_VERSION = 22.6.5-Piers
+KODI_PVR_IPTVSIMPLE_VERSION = 22.7.1-Piers
 KODI_PVR_IPTVSIMPLE_SITE = $(call github,kodi-pvr,pvr.iptvsimple,$(KODI_PVR_IPTVSIMPLE_VERSION))
 KODI_PVR_IPTVSIMPLE_LICENSE = GPL-2.0+
 KODI_PVR_IPTVSIMPLE_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
