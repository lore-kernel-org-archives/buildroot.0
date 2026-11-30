Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8A1606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 14:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hVxazFAa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C435D40672;
	Mon, 30 Nov 2026 14:33:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0_W-eFFqXiZi; Mon, 30 Nov 2026 14:32:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB71240686
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796049179;
	b=ph/GJMMyX8hKHnW1hcsC1v5RFFb8HzVKic4YC6ZhKcL8FErr/OwYYlkiIMjfMq8XIKbo
	 rPhywH7rnq8IeoFbtddW6oYlRda7R3rOZAPPS2gk57bxeXJ8Jt6t9ce0RYxl4DfnimL+k
	 42GGZ1uXHKZ98m43Apf8ctG4MK7ZgMsHoZfmO/1ei1tDCtPpX2rdEYbDTKRuwHnA10o4k
	 Gk+sNlWFFpf1zUtwrf0yEd6taeFjWntJUiw5ImitVzuburyg2M1EibYxMbZZ+3qSxDvXJ
	 xMshoTJfGzmVfYaA6F1rBDnP7OVO0UYzyydUNKV5B0dNRiV4+VuW/kQXJDEwM9K3dMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796049179;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=wgx3Okld3zsaRTBYuiwMvI2Nfn46o09ITlb09HTvzeA=;
	b=ERBY1FUeBzpb+/2WarQNseAiWlxFy78TRfe3lZRfjo11Sd54WzxuJbaWQvsNkCKTpd3b
	 ozuwNy2S7EKvXGiUZyO4UrgRoWqeqcE210NhViw0sK3NgYHQNFQorVejL9nMtrRBemOPy
	 /gUkIYsoBBkyGLPRGsNlfE3xWGHv8kzdjZAIb19EAXAoBs0nq0+xtvhW5os6N+JcB85kG
	 WA8MdkcWvRlNDVCFyHXa1rliN8/dsaWh5Ms/zDsjAbAEa/cknH2djOjCAhUJlNa2r5Jdc
	 sDvbwxjgLUkDST/iBemj+KIZDVELYhSVahYYDpECr3VLqS7RjW1Ifj1gH2jpLCNFcrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796049179;
	bh=wgx3Okld3zsaRTBYuiwMvI2Nfn46o09ITlb09HTvzeA=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=hVxazFAaK+BT3Llz01K4R3bVIF5cz43aB6ib+4T5P+WKfnuaj/djiKSs0ecc4Q5RI
	 8/JH3ZTYF+hRkk0E9oBuLqcPD7dPPdA7/JzI+BNirLNUC0WjlR1YkCYqo761NrK/Ie
	 VLNplp4ICJ1PpfCh4a/wiLrKn9dnOebDRcMB1nv7zplPeh2P7MgASiYc21Icg3qRF5
	 h58OGE5a9hMmu7JhMH6/FOXZlOgrNrxAh+FwbuAJMt/EyG4ro6PmCJX0ISdul7g6cO
	 DSiRJFCXBQ00NI2jxJ/9hoIRACT86flAkyn9zpaoHcSKO3nDxnCw2hgR+VbVZd4OuF
	 W/upiBy1g598g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB71240686;
	Mon, 30 Nov 2026 14:32:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D67149D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 14:32:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7F7CD80DE7
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 14:32:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DgkEkhG-M_Ic for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 14:32:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C812C80BCD
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C812C80BCD
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 14:32:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1DE951814BE; Mon, 30 Nov 2026 15:32:49 +0100 (CET)
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 15:29:23 +0100
Message-ID: <20261130142934.3728148-2-buildroot@heine.tech>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/sdbus-cpp: explicitly disable unneeded
 features
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Nosthoff via buildroot <buildroot@buildroot.org>
Reply-To: Michael Nosthoff <buildroot@heine.tech>
Cc: Sergey Bobrenok <bobrofon@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bump to 2.0.0 introduced name changes in some cmake config values. [0]
So Buildroots default BUILD_DOCS/BUILD_TESTS/BUILD_EXAMPLES=OFF don't
match anymore.
Building Docs is enabled by default, so since the bump documentation was
installed.

Fix this by setting all three Custom Variables to OFF.

Further align the set flags with the host build to have a more explicit
picture of what shall be configured.

Fixes: 0f5bb364c6 ("package/sdbus-cpp: bump to version 2.0.0")

[0] https://github.com/Kistler-Group/sdbus-cpp/commit/0074c79e7fd7983dda3c2a4e4ac7febe67751a28

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
---
 package/sdbus-cpp/sdbus-cpp.mk | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/package/sdbus-cpp/sdbus-cpp.mk b/package/sdbus-cpp/sdbus-cpp.mk
index 972af8907a..835e75ac7d 100644
--- a/package/sdbus-cpp/sdbus-cpp.mk
+++ b/package/sdbus-cpp/sdbus-cpp.mk
@@ -11,11 +11,19 @@ SDBUS_CPP_DEPENDENCIES = host-pkgconf systemd
 SDBUS_CPP_LICENSE = LGPL-2.1+ with exception (headers)
 SDBUS_CPP_LICENSE_FILES = COPYING COPYING-LGPL-Exception
 
+SDBUS_CPP_CONF_OPTS = \
+	-DSDBUSCPP_BUILD_CODEGEN=OFF \
+	-DSDBUSCPP_BUILD_DOCS=OFF \
+	-DSDBUSCPP_BUILD_EXAMPLES=OFF \
+	-DSDBUSCPP_BUILD_TESTS=OFF \
+	-DSDBUSCPP_BUILD_LIBSYSTEMD=OFF
+
 # Host build for sdbus-c++-xml2cpp
 HOST_SDBUS_CPP_DEPENDENCIES = host-pkgconf host-systemd
 HOST_SDBUS_CPP_CONF_OPTS = \
 	-DSDBUSCPP_BUILD_CODEGEN=ON \
 	-DSDBUSCPP_BUILD_DOCS=OFF \
+	-DSDBUSCPP_BUILD_EXAMPLES=OFF \
 	-DSDBUSCPP_BUILD_TESTS=OFF \
 	-DSDBUSCPP_BUILD_LIBSYSTEMD=OFF
 
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
