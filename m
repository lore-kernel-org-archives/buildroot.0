Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0657606A683
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 17:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hnOyl8Nf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cmvrfdY6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 779E780DA5;
	Mon, 21 Dec 2026 17:06:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vi2qZOGe9LJr; Mon, 21 Dec 2026 17:06:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F88780D84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797872786;
	b=NOj9sdvKY6ZEO4ht1ES928Vw6JrFoBgdDWR0MUxfJLqZJmls7gcR6zUeMSQJ1vwVkv3w
	 UC54FrEnXl22muAqCKjersxOoZ7b3wjOWI24OP7mx9cWnZlWWVgU0xP25apd8+kIstEcN
	 9OykSoST4OAYyL7N8VDv24TrimXmX8Yxxt+4IDlnY2/fIjvCI/xOmbfWKL3kWPtVPBfVH
	 3REWp/oRiNmKw0Hlw8kN6gQmV6BhWCXumD5rXksLtycNWms6ghVJqIhmWwF1hYLlN5jPe
	 Kk5Oa/XGRtsPm2Rb6KGJEqC5veL4swuHfUZBLSHQhklt5BAKqjzBmKWgp7qK+P88ymQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797872786;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8u/52UltzKjj8618IV3c/TrfJ3a/WpZG3gwJ289UI4g=;
	b=Ixx/CFMUkAn2K9xKC6jipsgczSIhgSTTl3+fDWy8im0+uObaKgj8KjVgR3N7dqqXW6Rx
	 VNWUp7KQ8O+73u1BWXaLS9h3Mw9eysnk9jKMsD78ziO2pqVUDb6Gcm2LkO6rSXlpG1vQV
	 1AHGj5U30hZ788qKXFHA1g0Dnek3k4wslrI7ojFJloMv0DXnudahMfvIEb68V4hoL6YCT
	 dV5uMPbXjLN+EnxT7Czokkr/6xXHw6lKB/Nl1epJ0T/kFl4UdeBtBqW3XjpDhzmZJuoyb
	 38b25PqDEUGU7/ihDqdwgoDnEex0sjKracAZxBIQhYrcAK/S2P31n9OnOIfLlOyjU6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cmvrfdY6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797872786;
	bh=8u/52UltzKjj8618IV3c/TrfJ3a/WpZG3gwJ289UI4g=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hnOyl8NfnhfAzE1rR52MgM0VbfOMLY5tsFAerd3Vh5oF1cCJFdO00J6QZpKavaoUH
	 gRbEDN0FNAU50RfqNZLj8JZwRVfKRg4ZoESDK9mk32UfLX2GxPSugulSxEyeFbkbct
	 jM1yC2vC9sX/gWacmnjkPaz5+WMH7aJm+v3Ir2lzuPlEFmLQ3IGrEavBxd512Zo8TW
	 b4aXz571KUhfFl0lzDEx9wfcRzjPpWS1wkCcAhgK53zu/0l/2nzN4mx5rm1BrzMQu1
	 Zx1Aovd8tZWoYnj78BUjsPmG6ICSl0oWXWs+9QAVeFh+DRkmigkUt4944Gd+Or+Rvp
	 zIrUyYO83UIYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F88780D84;
	Mon, 21 Dec 2026 17:06:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 08973330
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:06:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE6B780D82
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:06:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id czyhQHS2BR4Q for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 17:06:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DC2EA80D81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=cmvrfdY6
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DC2EA80D81
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:06:23 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fgq5xLGHW2DgZfgq5xNZlL; Mon, 21 Dec 2026 18:06:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797872781; bh=TcORoeRAoTyIoJX9I4svpAikdqgF2T9XCAbsho0Ddb0=;
 h=From:To:Subject:Date:MIME-Version;
 b=cmvrfdY6Fn4lc2zNLyrwOazE2KhD3jlscO0miFPEO8HXUgVGYt/oMERtpQcoq4oTO
 XZe9zqwID/8B8v+WcTVhhgTHgsswMLOoGg3drl5l8ukNdah0ilm6LP84ZOft9sveZi
 hayAmi0SW9rjlbc/M9oX74YW1fUeEwX/p2A4Cb+lI1YVeDj+mUY6cM0nHWOmhrTS8r
 +Abh8GKRClaE6FUhU42TDVT276A11JiI608DyjLzo1pBX+jcD03aubMkE1N12o0nGM
 INMq6vbRLVoh2llqini03PG7u0Q+4WgkfztLOOAXAp0HE8MPJiD7uKMxdrBgMfr88E
 W2/SC+zUtdOSA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 21 Dec 2026 18:06:21 +0100
Message-ID: <20261221170621.2174930-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOQj4o3waGzvTmg9CpooZwgrxpf2EvEJt9KU9CkPiPdcMd0RLnyomfSPmtoirWcDZ+JEAYL5IzTFAA1NIw67sg7P786pa2elnCQ0hkHmtN4lPl8WSoq0
 NhPitBuQmAWsZLPUeD/RbxrgWwzv5n9LBakwlE6xFHZ0CFdKbJ8Zlt6ZhAnfh6xO5fbvWpasxgf/sTcRCbROAoK5TnW1gX9D8FkWehJbSTYOgNaREFkhBpBI
 B5YuJyQ11gQp7tDIxwuxEecMgc128Z3kXMKLfP1vbt8=
Subject: [Buildroot] [PATCH] package/rtl8723bu: bump to 2026-12-21 version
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This commit fixes the build with Linux 6.6.157+ and 6.1.188+, where
the removal of drvwrap from struct usb_driver has been backported.

Fixes:
https://autobuild.buildroot.org/results/b45a02312444b9f140950047c09ac83d2c35ed6b

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/rtl8723bu/rtl8723bu.hash | 2 +-
 package/rtl8723bu/rtl8723bu.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/rtl8723bu/rtl8723bu.hash b/package/rtl8723bu/rtl8723bu.hash
index b116fe133b..45f4a89d46 100644
--- a/package/rtl8723bu/rtl8723bu.hash
+++ b/package/rtl8723bu/rtl8723bu.hash
@@ -1,2 +1,2 @@
 # Locally computed
-sha256  b57169715cc75e5807ec780c45df741f329d8513f1163e190740113e8b429b6e  rtl8723bu-82af2b05a11e3214898828db39e53cce1e85fcd9.tar.gz
+sha256  2228166a750636dbe4a5b02f3649cefb5062b72de75eea56b5c8e0b5fdf5b955  rtl8723bu-05a415476b4d07cd917040df061ed71c1d346d1f.tar.gz
diff --git a/package/rtl8723bu/rtl8723bu.mk b/package/rtl8723bu/rtl8723bu.mk
index b0ce518c48..7a7c350a62 100644
--- a/package/rtl8723bu/rtl8723bu.mk
+++ b/package/rtl8723bu/rtl8723bu.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-RTL8723BU_VERSION = 82af2b05a11e3214898828db39e53cce1e85fcd9
+RTL8723BU_VERSION = 05a415476b4d07cd917040df061ed71c1d346d1f
 RTL8723BU_SITE = $(call github,benetti-engineering,rtl8723bu,$(RTL8723BU_VERSION))
 RTL8723BU_LICENSE = GPL-2.0, proprietary (*.bin firmware blobs)
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
