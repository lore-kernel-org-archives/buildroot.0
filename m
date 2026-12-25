Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FDD606A321
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oRRsHxVc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dKZWxWHz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A1AB960667;
	Fri, 25 Dec 2026 16:03:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JMU_M74Xkawh; Fri, 25 Dec 2026 16:03:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A5AB36065F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798214601;
	b=e0jBGryreEn+eRooqQxmdKaPUYyWkv8h2MnoAYZoWlRJfwEo6Ho0axWGdYdK7bgkR+s0
	 QZq1LoPVqIpm3T7vUL/DW5GRYQsWlcXCdCK/bDrGHAzifgJ6aBFT7yv0nCvFvkDxhEKvO
	 cNRWZxhzkeNRDiYpvWhzJUZrteV0IUMzbQql7fjBgb2NxAJQcTmWVwJ50QoEwAcTr0Vlq
	 adpNF52F+0FLH6XoTZ8MSCr3TOXJsAx0STxwM6sOrrNLKrWAhQvlIJUJTtCku5zA9ZTga
	 PPp8/fioiBthWgGR2KVZkbGzA9bkdl+Hihh19GJnLkxtCJh/LA7kjax7XqkMpTzNEmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798214601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:MIME-Version:X-CMAE-Envelope:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jcnV39n9iP4AhHSZIPOojE+IFP1MdeUOiv+Y0KWpaww=;
	b=JSxNKa4jetq1FrYBAOT+/pV/L3U5lsZz150AocweLjo8bnOHf+HuZ4U3eth57h7htsJw
	 OsoDjOoeQP8pN5bYdzQdnFVUlryTyu8VQrA2/EH+SiUPBexhXV0Vsa0h8bJhb57DMHffg
	 NP45v0IhHhlnkjT1fs5VGRiQRS0wtJAdIfdbn163D0AEPI7CpGv9LJmS8GTVDa4b6vUbg
	 ZVH3q11x+OxSC5NfqniHnyKgjgJxtIVj9N8ldWuCFzCo8wgcyqjQcT5j1jO8oVEBE+k5I
	 zUCCMVPwMS29/qJvkQO+QChkJJ+XTgrbKm5fnLTFztZe5QsUGSUEnFrmxcTr5cPj26Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798214601;
	bh=jcnV39n9iP4AhHSZIPOojE+IFP1MdeUOiv+Y0KWpaww=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=oRRsHxVceJhccmWlCkr5jOuoslfWuRrmXR+9+PCDjDCWTHhyUwflRaAe3rsIm7d7X
	 ch7nVcQmh+Ozx2l8Km2uWUQ4luVbl3GO3/mViAuBKGrHxWDcZPd3nSYOEIgZJqsy8h
	 uS/fPxWyE8yCzyzDNPhM0LPR19TDg099C4dKi6l1XiPlpDWxAKu7WxDiCOc3hzQeXY
	 pkc1hEqvO+Pkgjb6NMB3Bhihfg+xfd+G7OX/e1VY5+owzuKupmR0sJcecKgorFr15S
	 +ni2hwckOZd9yvGnQqzD0VKeM777573IRkRWUyUdL7/WlwC/Z6qq5EJMRqw2X+6gbC
	 JNXafHrbFCPSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5AB36065F;
	Fri, 25 Dec 2026 16:03:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 50EC53C4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 352F0400E2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uhxvF8WNQgdY for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:03:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8326E400E0
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=dKZWxWHz
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8326E400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7lAxyNohct6mh7lAxFbfv; Fri, 25 Dec 2026 17:03:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798214592; bh=nMhrtjKkGPwSfvnblSuLyfso287whvoqYMFJuw6YWM0=;
 h=From:Subject:To:Date:MIME-Version:Content-Type;
 b=dKZWxWHz97QXaIAjWR1FkWWEtEFcgpaQz+8SkWw1sTgvgDJai+66wc1jl697zRqdK
 qCKswtfCtw2Qs6TZKHVBhNbAuzMGLGNQ+Da2wheyWgepX8anjMAT1+0XtnnxhkS7Ec
 ksRx/9cd30h56xF5uK/Ku5Je96+Q5pvsxwlwWLr1HEWrxD61Y+TzMeViX4xW1JzPy4
 QDbsmfOZFMkb8QKjxDrfVm1chrFM9Nse9zGNj3cpiM2pCeRkUos3+4Ar9FvbmHwJOx
 PvSKcxUueP9y7quORxMjKSogmLt3J6oTWRgq/s3RATR+u+TcoIHvJFcTrtlEWBNyr3
 xc47cacAul33A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 17:03:12 +0100
Message-ID: <179821459233.2182616.16766016591659592536.br-v2-3@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOTdH2FbO4ePTgX0xkzV8jC0gQe9O9R4PO7CvFyNHhwFIzVMsIOjY32LTAmJNNmBy1LixI8o5l2PzO5FOUl9ohZZnwxuI7PqG6Ewbp0AGWpI0i1MCqh4
 Ef0Pj4GDbZaKddQAJCNIKIux4i6BGr5ubkAQiOxKg9Y4RtKt23f8Ovsnx1gFnGBb+0wu+dzplXoimDz4TPoQ+k8/Px21CwJkUaVxkox+wQrGRxk3B0Z7UzSY
 hMsNYBLr5z9fBrIJG+U6YM0lPeIiZjFPfac3ozBOq/EUMZ+5IqgWIjwjT8VVD0Ot9hVHNK3VN2ALjLxelutmnYUiZNKChcHeCaPQU6a42wQ=
Subject: [Buildroot] [PATCH v2] package/asterisk: copy the host menuselect
 tree after configure
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Thomas Perale <thomas.perale@mind.be>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a fresh build, Asterisk's configure runs menuselect/configure
with the target compiler. This overwrites the host compiler setting
in menuselect/makeopts. If autoconfig.h changes too, make rebuilds
menuselect with the target compiler.

The first use of the tool is in the rule for menuselect.makeopts,
which runs menuselect --check-deps. Copy the host build tree after
configure so make gets the host binary and its matching build files.

The same hook ordering is used on 2025.02.x and 2026.02.x.

Fixes:
https://autobuild.buildroot.org/results/21e884ff7ec90d2f8cec75915c1033df0f4299cb

Fixes: 05e306d8d333 ("package/asterisk: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes in v2:
- Explain which configure script writes the target CC and when make
  first runs menuselect.

On my build, menuselect/configure cleared HAVE_TINFO in autoconfig.h.
That made the objects out of date. With the hook moved, both
--check-deps calls pass and Asterisk builds and installs.

 package/asterisk/asterisk.mk | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/package/asterisk/asterisk.mk b/package/asterisk/asterisk.mk
index bc086bcbb5..2287db2366 100644
--- a/package/asterisk/asterisk.mk
+++ b/package/asterisk/asterisk.mk
@@ -48,14 +48,13 @@ ASTERISK_DEPENDENCIES = \
 	sqlite \
 	util-linux
 
-# Asterisk wants to run its menuselect tool (a highly tweaked derivative of
-# kconfig), but builds it using the target tools. So we build it in the host
-# variant (see below), and copy the full build tree of menuselect.
+# Asterisk's configure runs menuselect/configure with the target CC.
+# Copy the host build afterwards, before make runs menuselect --check-deps.
 define ASTERISK_COPY_MENUSELECT
 	rm -rf $(@D)/menuselect
 	cp -a $(HOST_ASTERISK_DIR)/menuselect $(@D)/menuselect
 endef
-ASTERISK_PRE_CONFIGURE_HOOKS += ASTERISK_COPY_MENUSELECT
+ASTERISK_POST_CONFIGURE_HOOKS += ASTERISK_COPY_MENUSELECT
 
 ASTERISK_CONF_OPTS = \
 	--disable-xmldoc \
@@ -333,7 +332,7 @@ HOST_ASTERISK_MAKE_ENV = $(HOST_CONFIGURE_OPTS)
 # Even though menuselect is an autotools package, it is not an automake
 # package and does not have an 'install' rule, as asterisk does expect
 # it to be in a sub-directory of its source tree. We do so by copying
-# the full menuselect build tree as a pre-configure hook in the target
+# the full menuselect build tree as a post-configure hook in the target
 # variant.
 # However, the sanity checks on host packages are not run on menuselect.
 # But we still want to catch that menuselect has the proper rpath set,
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
