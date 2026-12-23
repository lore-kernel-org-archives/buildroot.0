Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9DB606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fe4u5Z9b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TcWWBTJI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AB6BE60B31;
	Wed, 23 Dec 2026 11:17:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OuDoAgKDHK-7; Wed, 23 Dec 2026 11:17:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7E59860B02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024645;
	b=n1IbK8o1KqWKPUFcEA5pYoyPZf3L4pAWLVmlfuDEWCMVLCIrrjpemDxWSiBWW4OIJDOc
	 AcTcZ6oXNuKZvHupTR4Ohc87DEliBp4/dYhwVRpenjlv61ec7/JRFoeantfIZuZ6g6AP/
	 0kUmR2xVr36x1QIOK+BO66B2PulsiPEiP84cC2V2PTsLTOLRUN63tMJmmemtVc2Fm9EQS
	 IppKDAfp0F2nLb8GPW5qUGHNtjQgVFsvQjC7vyL2qd3wWOgTfE45qzxvI8UXnie/G4a8V
	 OfQfXN4duDH03P0OQN4jz+BCl2JNF2WnrHhhuyejtujlyFbtxkHYvo+4rF30bQtqfuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024645;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=SB/USw/CfTUsU/1X9Hge6+HZFy85MOcLrhfWT3aECV0=;
	b=SXPOHexpF6E2tzhQvoRm1HPL2rfDWlKTgYoy9klJmVyLYIdCPRkPUiIs1t3cYb/Ju1QU
	 M47/eEy0RxJ/R1MK0m8t13w/OMTDsWVNgeiSYhIHObcifhm96XnaXJevjEPoKLUM7DJm9
	 OHnR1JqhOG249yDTbz1VVKbvSi2KX9VlAO7dG3m9bmrp7cFbNOwma45lsLnYHIDZygmrl
	 fyix2OJ8RG8sOwYchiUYSvsVu6IZlCqrpfBOTBw2DpWmUftb1QDCsaetGmjr/X12nja4z
	 Ta3o1cVuv9hkvNtbKvU0JgnCQj+EZYnhxcJ5uCpf57TQ2iOwyYeaLnRDqTw05uC2RaQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024645;
	bh=SB/USw/CfTUsU/1X9Hge6+HZFy85MOcLrhfWT3aECV0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fe4u5Z9bBm6+sw+AIUHntLNpe5XELGYf9nBAYRwyuJQfZilFvmqoDPlGq9UC3oXvd
	 bnRQsXde2mRvZWMusEgJaYIkxk8mGM2ghKdDXh9E/UALDs9kEFonVBRxbhs4Tq/RT6
	 YpMnck6Otnd+wA5nwqNBQIM/dvFwOr/C9fyk8rOUpjQgWZlUfmeTrapO9zUElymr3h
	 21DYcDFMsABf1ElfO9fM2zJHNUesvVUFGdCMZhU/DTz/fKUnfwzDKyb6U3ms0ULF1q
	 XJ1mktmoinoKCO64gzYkk13u22H6t6C4iBR0+rQXmENf48NWjEUjrJFVCRrbJgNl8l
	 D4SwJdZAUhjlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E59860B02;
	Wed, 23 Dec 2026 11:17:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C945175
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5993740A88
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yjy2v5kAzWff for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:17:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C3F954062C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=TcWWBTJI
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C3F954062C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:19 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKLJx6LLE6VShgKLNxiPqD; Wed, 23 Dec 2026 12:17:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024637; bh=n+cjjtOU9x3QRuRFVi9LJXLiKnB+Bs1U+f0isgQurkE=;
 h=From:To:Subject:Date:MIME-Version;
 b=TcWWBTJI4IJrx3rSeNr1Fn2CuqfJMYr2sryKTIGrQLYzWUroZ9I3avCbG3ACP8Z1i
 AcgyYtDaUDmntxUnMDh5m9pSRKAZkPSAwWkpfGVvh3fabYQUorOOK/LoT+d7BCsXCN
 U08BsPz40whA3CbQjYgaiJYIb/sUVjzaj+oQoSNPMydpQJRmXkXa2NJTkDxK4dHINU
 sQj9TtLmslq/FJ0TuCv6+Sl2Wfg/oL7NUzltxGppSq4AY09J4HkkK+U89rlOx3kZZe
 WWOB/HQOCpQCz1n7+Om/ramDOYagRvlHl/igQKVTSZfB1ps5ozw011HIsJm3QkDbK1
 HWkj3mnZxcarw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Wed, 23 Dec 2026 12:17:05 +0100
Message-ID: <f8f62e431658bfb4a5e6b714759316abf30d09fe.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCk3k9ajAmXTwMEpyjfyut2C7FZ75uDbSinj3Z4d9uPnmS8NdJU7BxrMhlReFBUyM8WkMkdBv970AyptcKvntnaGm/GmgbGyfY6LokBTdtbSaJCdIWK8
 PI5W5W13WPuCOGUHLLUbwValU8O+q9ZbJ0xOOTrGRnnXeMttlwWkaBymu7Q+K/q2ipfymviJ8UG964QD83xCOx5DN6KY/a5L/snwJG258cqPtaZVD7TS+EP2
 VlJF9dEv0tV/O/w2rUoGSW/wHysGFMNr3fN4HoTvZVQ=
Subject: [Buildroot] [PATCH 4/9] package/luasyslog: fix build with Lua 5.1
 on musl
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bundled Lua compatibility code infers the availability of strerror_s
from the C standard version. musl does not implement this optional
interface. Tell the compatibility layer to use strerror_r instead.

Fixes:
https://autobuild.buildroot.org/results/e91de4fc5ff4bbedaf9aaf67167446cb2377d734

Fixes: caa32ac23790 ("package/luasyslog: bump to version 2.2.0 from a fork")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/luasyslog/luasyslog.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/luasyslog/luasyslog.mk b/package/luasyslog/luasyslog.mk
index d512e45b8e..9456ea6320 100644
--- a/package/luasyslog/luasyslog.mk
+++ b/package/luasyslog/luasyslog.mk
@@ -13,4 +13,10 @@ LUASYSLOG_LICENSE_FILES = COPYING
 # 0001-remove-AX_LUA_LIBS.patch touches configure.ac
 LUASYSLOG_AUTORECONF = YES
 
+# The bundled Lua compatibility code does not detect strerror_r on musl
+# and tries to use the optional C11 strerror_s instead.
+ifeq ($(BR2_TOOLCHAIN_USES_MUSL),y)
+LUASYSLOG_CONF_ENV = CPPFLAGS="$(TARGET_CPPFLAGS) -DCOMPAT53_HAVE_STRERROR_R=1"
+endif
+
 $(eval $(autotools-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
