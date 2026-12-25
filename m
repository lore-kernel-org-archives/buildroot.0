Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409E2606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 10:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Xp6F83Bz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Lk1Jhi3m
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BDA880E86;
	Fri, 25 Dec 2026 10:21:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vGpNb9emAT0i; Fri, 25 Dec 2026 10:21:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3022B80E25
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194085;
	b=VTlchZZ/bSTcP9N1dImbIuHNQPOPlrEeXvLO6GupvgxICr6xL/TyJgS6W3nNBtlLO3v+
	 i4wDyq6Ho/I1vSBoOG91xnzwZj3ZFixxQtUiwonrpv1a4G2Dws1t/7zjuClpK2MH5o/BK
	 ENf0RCnLhnvsbrtzfKXHdAomtIS7b8w+dePvaiVJeJJGNYYdq4Rhcv2uvTVDLipLmRDS0
	 UD59+ykFPhnG4sMymA7/6WRGkJS8TqScjO3ZG/5TppyJcVQTZFa2BHLXC5l1hBDn5Q2bZ
	 eNUuX47OB25OvuGVV83kW1Dj5IF1DwBxfX02bu+egYzdkUH1YI25jF7gToAPY9s5ceg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194085;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=W8Asr07aWiucwFt5fkmwnnOx8ofgvV0OxNWgHMgYHWE=;
	b=C3EJyJrOsiJbDW6f9AApKj7xdaRbTtMjC/IJoxFHQzX6WTYBReuKdzAYoeJMFcE5qjbO
	 D3ASfy/ctae2hn+OuxxoS6k5YDr7HJORtakKYGrCix+5uY4pgiPiP7qz6N3iTIgFzP4gg
	 GIt1DoNOgbIo0x5oahFeSBwM2Drhx86lFPfZ1bRxBDd4fv6sbhdyBjAGHLEasI2TE+zb3
	 A31jWwRFHOgcjJlK9R8xWyiLUaVCIHYqf8Y3oCqv54zjH36XsqrcORZKMLQfQ5N22zH4B
	 6LCDYLhmxbGqENAyAg/rHUsnyz2UhmrnCcfWnnS374rMg1OVvpZJ3jGREZlRPJ+zBBQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798194085;
	bh=W8Asr07aWiucwFt5fkmwnnOx8ofgvV0OxNWgHMgYHWE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xp6F83BzeT83g1kA/j3CpaJYHTxuf25QsdTGGTMlgIRVaTc5/UrsnwQXlvdt0OhuW
	 nOCulxc4ZJaYTtrtn5EUe45m0DWqvLgLW7jNqFHkOWDuxlKGkI2DXqfJ8kBFb6hSem
	 7fMy4nsfpwYm8N2syEecoeQy7EuDIZy5Mp3nSzT4e1GMeNCcN0B8j+ZFHNQ25fDhkr
	 tdZ8JJLXe81jK/ArVy+u+o0Bj2jtt/sZ7uJn3W2tBe2qBy5uGhs9qrLxSuF/T3Mj2C
	 KQplzHUw5Jfj3UPKwUE716u1EufMVaNxhvvTW7BbS1/JcPSEkwHIPuzfo5G+aBZj0d
	 Ip6+Er3P1X5HA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3022B80E25;
	Fri, 25 Dec 2026 10:21:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D88D33C4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B61804074A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PHoUgtukvxJ5 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 10:21:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 976A240AA6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Lk1Jhi3m
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 976A240AA6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:21 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h2QLxvmrdct6mh2QLxEiZx; Fri, 25 Dec 2026 11:21:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798194081; bh=jNBtrgb2JF/cBBAz3TapD/L4piFGSffAOCzL98pAHcI=;
 h=From:To:Subject:Date:MIME-Version;
 b=Lk1Jhi3m0WiZ1WQWMqsSEra3IyMZLJEPrsiKYh+otSUuo/YXA6L8ciJB/ktoRqps/
 2Q6TEGMtxF2ueNcyIqoe40P1xT1MOq7r9QwsqeMA29e4WhYcFLy+XLRUNpgG3PigKf
 /6QvFDfQsPCxxlRDFnmV3RRGqIOoZo5B7TPP5EMRuNkqW3T7bDWmdZfNlStGLeiPBv
 eo+4mzQ/Y7A2bbcs9L90pnbN1B751hCFkEdQtUKBaBHBVTlMC1GmUUsqpmyYqV7B0k
 BZOtKZiAhYtNGUrxTtYQB9DVk/oLzUgDoTw23Kr/L3Thtq6ePGX8iYXV/jVCmTRU4l
 Iu5jrlNp9bw4Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Adrian Perez de Castro <aperez@igalia.com>
Date: Fri, 25 Dec 2026 11:20:40 +0100
Message-ID: <20261225102048.829656-6-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG8mUXH404L8BEcZap35nC7IxRuSoEt5lcDZMY5SzWTBIqoSus8JulQ7HGeHa/cXqQBs6mGpvp+n5P351BIDWNeBQ82qTgq55HOnW+QYnegoXFY6tkWg
 0sDZQ2tAJbfsncvg/MhWRKn6bIGWf+6D2U5JyK9hwRXB5THq17bxsqLXJnptrXj91oqIkU29YdoTDgKvcBsCK3oCDCuxVIZe9eq3x844OsISkh9ncmZceFA1
 vO+CfAp36hLI+nS4mtO7JtsazWKpN3o1BU/r2X2KvmQ=
Subject: [Buildroot] [PATCH 06/10] package/libwpe: use the dynamic loader in
 shared and static builds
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

When default_library is set to both, libwpe uses loader-static.c even
for the shared object. This leaves _wpe_loader_interface undefined at
link time.

Build only the shared library, as before the Meson infrastructure
started requesting both variants. Buildroot uses the dynamically loaded
backend and already excludes static-only configurations.

Fixes:
https://autobuild.buildroot.org/results/a325c8437e9d16acc1c98935107719fa1d4fa669

Fixes: f40757781ffc ("package/pkg-meson: support building both libraries")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libwpe/libwpe.mk | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/package/libwpe/libwpe.mk b/package/libwpe/libwpe.mk
index 5d1ad27add..61b49084e4 100644
--- a/package/libwpe/libwpe.mk
+++ b/package/libwpe/libwpe.mk
@@ -13,6 +13,10 @@ LIBWPE_LICENSE = BSD-2-Clause
 LIBWPE_LICENSE_FILES = COPYING
 LIBWPE_DEPENDENCIES = libegl libxkbcommon
 
+# In "both" mode Meson uses the static loader for the shared library
+# too, leaving _wpe_loader_interface undefined.
+LIBWPE_CONF_OPTS = --default-library=shared
+
 LIBWPE_CFLAGS = $(TARGET_CFLAGS)
 LIBWPE_CXXFLAGS = $(TARGET_CXXFLAGS)
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
