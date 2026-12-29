Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB717606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SqdcS6wP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8FE27606F3;
	Tue, 29 Dec 2026 11:37:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3_p4jAax8_WH; Tue, 29 Dec 2026 11:37:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 17C80606E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798544225;
	b=DHKDFaxBdt6dCYeibyuYEVy6w1OvD6S5QmRc4ZJjCAoS955EtInnU4UYSTeHKuObo52F
	 1so1IpcSbhjJpMrios0bieqdhaUBvtGGFmrl4haZA4c/48WjEJKYGr84Ah0DFu+uIFQew
	 2I0T8NmWrwhK9osC9ad/JB9QrDIZtQEKrQFMR5xbk0T+MVHBsTYMmim2PMb51/NvvagaB
	 qcs4wUaCC4WCee/QSDVZgzVuuqavFxmyDxC8AnzYJs7R/DyxBLondJYJGmZG0m5gwlNw0
	 VkACXee4wTOyHuS+5kHvnkX9mViq7fvia3CYtwDl6ZpX3vVBdpPXz4MhkACemG4VyWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544225;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=1Mtr6kxC+HWDjg1ejNcsy7zTnRgv2FOLWtmWa2z7pTY=;
	b=hXGtoeeGnMPgDQPPO4SFuKbLW+gM+PkK2wAXVossI57V7+K2IXonl2676IiVIwMMil5U
	 sXBGkTpAxZliKXwYPofYeEc7Kvdhs58P22vegXy83WCV0XpWxcY7pPQyhOIHmctruxcki
	 mkcFnFcVCTcjQDLWM5qeyi+ey6buYfSAp4Aw8sOc/z10IgUVD1kAJTB2HhaoUoUfJDH5Z
	 fKNDtHNW2t1CD6vzWVBEi3FOK/zbr1Kr64sFv5ngM1LhsFuzXmMsxEd206LePnaqfW3QT
	 5vMTRc5jTdGXIF/z5ET15d8nBkpcq6PubUyzrxOQU2wSTTm3JPTWYDdHxiCfwaSo26w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798544225;
	bh=1Mtr6kxC+HWDjg1ejNcsy7zTnRgv2FOLWtmWa2z7pTY=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=SqdcS6wPkfMtDMLMd8KxzCTn1Nr7scNJNplL9nsX946Wef8ZhdgoFcshlkxfFIu2m
	 5seuiFa+MOvPPvB7HTaNRTnogUkA00yBDLz/8ISxjm0nRHlj37G7zKHf63AN+rWdhH
	 h/daqd14A/kY27WltPudpyyc8dApcYInCheFvw8PJedRu9r9EGag4cI5VBs1ifFST6
	 LlwYYGhWuLPlPrK4dnGf9RoG7e787tmOyeZwUcKApThvd2qA7pURYYRdWHOVkNire3
	 U8FpBFBM/bpa+ta1abtxPtutnaZ5eZzHyu4u5/8Tj4ftHRCeS5uleMQ14HYvaYRSW1
	 41ov/Jbq7xvUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17C80606E0;
	Tue, 29 Dec 2026 11:37:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8847F1A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:37:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6E4B84037D
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:37:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sS4YMgRI9Swz for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:37:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 05C0440448
X-Greylist: delayed 536 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 29 Dec 2026 11:37:00 UTC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.250.0.168;
 helo=mx.adeep.su; envelope-from=v@baodeep.com; receiver=<UNKNOWN> 
Received: from mx.adeep.su (mx.adeep.su [185.250.0.168])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 05C0440448
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:36:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0D0792BBF6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:28:00 +0300 (MSK)
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 14:27:52 +0300
Message-ID: <20261229112752.11263-1-v@baodeep.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/rtl8822cs: security bump to 5dc6204
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Viacheslav Bocharov via buildroot <buildroot@buildroot.org>
Reply-To: Viacheslav Bocharov <v@baodeep.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes memory errors in the handlers of the files under
/proc/net/rtl88x2cs/. The file odm/cmd is writable by everyone, and any
local user could crash the kernel by reading and writing it in parallel.

Other changes since f4263fc:
 - build with Linux 7.4
 - WPA3-Personal (SAE) connections work
 - system suspend works on hosts that do not keep the SDIO card powered

Signed-off-by: Viacheslav Bocharov <v@baodeep.com>
---
 package/rtl8822cs/rtl8822cs.hash | 2 +-
 package/rtl8822cs/rtl8822cs.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/rtl8822cs/rtl8822cs.hash b/package/rtl8822cs/rtl8822cs.hash
index e62ecdfbfe..9e48f5aec2 100644
--- a/package/rtl8822cs/rtl8822cs.hash
+++ b/package/rtl8822cs/rtl8822cs.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  31985c1180b337bc0e89c73dccc37c86d9bec08e983eabbfa2d5bf464d1a8557  rtl8822cs-f4263fc6ecd11465bf60ce142aa76e2e85e2cbf3.tar.gz
+sha256  c35971e5fd659cb8a88dd678f514e75354a9d1b2db9dc0bee2d319a25f2cf01c  rtl8822cs-5dc6204b3b0aca9341a1a13c0050857283ca84c1.tar.gz
diff --git a/package/rtl8822cs/rtl8822cs.mk b/package/rtl8822cs/rtl8822cs.mk
index 348b208a19..1c596aac59 100644
--- a/package/rtl8822cs/rtl8822cs.mk
+++ b/package/rtl8822cs/rtl8822cs.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-RTL8822CS_VERSION = f4263fc6ecd11465bf60ce142aa76e2e85e2cbf3
+RTL8822CS_VERSION = 5dc6204b3b0aca9341a1a13c0050857283ca84c1
 RTL8822CS_SITE = $(call github,jethome-iot,rtl88x2cs,$(RTL8822CS_VERSION))
 RTL8822CS_LICENSE = GPL-2.0
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
