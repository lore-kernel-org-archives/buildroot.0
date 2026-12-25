Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B971606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E7a6yy2h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQFVu3y7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7868840412;
	Fri, 25 Dec 2026 14:35:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bl0QYoqa7iqo; Fri, 25 Dec 2026 14:35:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8BD92404A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209319;
	b=Jt7iTTvemQtmpkHzMCJZqnH16SbOJfc1zczzWxF9/N5lVVOXXfs3a73HB8Hxm/6ajsMv
	 R15OcKdOjT3/tUSoPG17a/i0/DFq9klVU+JLZw3LkdHOU79xt+4Zr5+npFnpUPNZGqA31
	 4kXBkCpbOyHAcIRURW6cuHgNfA896fnJcStR7dfVOs5OFaH/zNmW5049DP1H+3m5Frh/D
	 aOX/cfgtUGKyT1iIh9Xb/6Yv5PnbFeWkKowuKxRvlNdJISiSfDAyc1FkFUumzdIcmTyUN
	 nQJdNKThP5fxIhR4UuwTSydCjZv4UXxHNwId/zJJs/Xm5he7J860k4YRYpolJuUiNBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:MIME-Version:
	 Content-Disposition:In-Reply-To:References:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=clT+kXShUTyAmKu1EVpZsMxoB86SYBSCG/XkdCUhNd4=;
	b=OvBY8HxP5elL8ZARkfzD4vIUyxUqXhnv346+rms4hLxvs974q1v0W0dRbvkDWcBJohe/
	 Djr7KIZKIZx3AKa3Z6WjA65+2Fst0VM1exjNvjvABL4HzfyMPXrvJJBAUpB7bF59s0JBB
	 V2CfTy2EnjDxjzSNszhECRTSxCyLfPRKrN3RtqIVaj/u8zZIcW2gbhjTaoTGMmfvNxT42
	 ZXxxlJzrlNUTSbkHjK9yajTnLD5xzEuPyQnqbjFVy1qBwyDJfjAlzWMBVN7I9hgp78os3
	 /X0kakidYtXoXaahz5uBiGGwL+wBW5994nsRcJDFm1KXpsQ0p+Fqsdct9loPZcg9+5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209319;
	bh=clT+kXShUTyAmKu1EVpZsMxoB86SYBSCG/XkdCUhNd4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E7a6yy2hIbZMDyoNShmapEEbART0YpGdSTV4GrP6o24mHbT6Cz+++cI9CJs0INWbb
	 RsKZixKdWVBbb644UFwjGLHT/+DDeqmBt/aj6gE8GJq5PSLCFuSYEr6lJgyb9wgF7d
	 Ff4q4iEdxLwhbA6Gbf7Mmm1yKYu4YPyYlf3plS7i45LrU6SZLQJAXT17eeGYniQ4CD
	 nRAInEEME4KKej4UKgo5j/OOLu4pCnzICUKehWQL+eigbRSxPkBZ8jtwNooOnHlqcV
	 4DR5sXvClKPI8BCFj8X3KsbATMOzAQJcY+DUwY1NHxPL+QF7+8nXmAKapCjOIx42r0
	 19EEl2xCOd1SQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8BD92404A1;
	Fri, 25 Dec 2026 14:35:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 783B1266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:35:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6970B400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:35:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4MHrsYP_o9Wk for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:35:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B8CC640079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1033"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=tQFVu3y7
Received: from mail-pj1-x1033.google.com (mail-pj1-x1033.google.com
 [IPv6:2607:f8b0:4864:20::1033])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B8CC640079
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:35:16 +0000 (UTC)
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3bb73409ab1so2338775a91.3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 06:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798209316; x=1798814116; darn=buildroot.org;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DEvIdLr/1m5o428z+4k2S2+ww+WbxBMiLT6A6xmxUVw=;
 b=tQFVu3y7zSVWzFtUiFEIXyZpiz9MIqnoJrjW9kIQyct0mFC6jDI38LT5PgFrRJXa8b
 FJKsIBqZ9AqxPLRVaK953el956XioQ+/G5PALxxuj7bChnrkv1OQcrqFQ7fGS1DehDJp
 A2zzWRoPAKesWbJsgnCk/pZdSpCKKNeFCnX1d3MOhcK+YawxayMn1oxKw+s3dBHNu6oD
 RRANX0wYIbEDJ/QD18Vfmr4GhktdjLxcAAB0UX7TUUaD412V8/jA3ivAapUaPlmb1O7e
 bTEk05f/XLUpIDng+7KlcrZKt0bLrOq0atDI8un+WF/Aw6P12b2G2BaM64D71cTPRmV3
 jxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798209316; x=1798814116;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DEvIdLr/1m5o428z+4k2S2+ww+WbxBMiLT6A6xmxUVw=;
 b=K1P81GdYkV/gigjRggFMjCzDxnyflKUVGVEaOFgh4rpNkyL75WVrye0XwxM2+dFoa1
 fZ1RDyMkRxIypfl2th/sKosExzpSSoM4K2oElCtUyy7b9VzAMS4igXTW+budkHU0BN9t
 n6aWdw++xgVYgXap9j2opWKclJdA/hva4cAARDLqbKd2RXuzznzkNG7dJW4LDb189i8t
 ZmZqTTdmJRQb0OdGp3e6SHj+dsJY5C50SvMibKb10++MoxF1HJqqA+MdA8B8tS6qw8nW
 uVLGfOAePveC5ihZVlWtcyU1WpDtaGIXuUoSVUpmDJgSoK77JDtU0KACcB7FEJ4HRk+x
 W2WQ==
X-Gm-Message-State: AB4q+uEi80pIxnaEde6d/AJ18FMOALHqmmXsiksGqNeJpq6L84gHHcdE
 FY2xFsuTM76CnGDBPS67T3s8Hl8eIVE8Df+da7yRPkZNCKksb0QplH30rajgLg==
X-Gm-Gg: AZFdTZeBHz8kDEiB+GfF7J267d9V/FySyv3Tf4AuWNaZsGVyuMVa049pN0yAukVtQHb
 rj6gc2hlbHHdkc9wnh6jT/P/yCBcUSP8HQlq5EYeF+YO0g/u4KoEpDiiKV/ZbYEbpT1t6PRsHHE
 09aGsf6nP/q+Xm/ygQ1NUUAanUWQALVEwBcgH+Zlq6Dn+6qe/yh6sXlZbz3c5WVOOHKZR/VOrL/
 YLorvr5gHa/4hSGBlV1FguCs1uWidN6tHa287byaUlwQz4KGIXUkFv2ZUSW3JbVBbd4oZ0FDRR8
 03OByLpQwgjqMim5GoQ+7lsYw6mkE9EcaPN5KWt8RnRAOcOKLlylOrjuxh9uFE4+ab1DEUcvuLr
 cB6RC0k66nIurWC51jKqEG5Zfnamq9F+P2YpA3svfBdRI9/Z4eunldOh9iXJW9HPf/Osttq39pJ
 6afSe+PdKyU+z//JSMaSHUgET6w7upFvBcply0QVCHZUz8Q1Kd40oawvgyoXfRry5Mx8QNrYl92
 IZGskdpL4e9Y5GpB0edTJgUoyBfivRaguIbA+3WQlHAVud7szr4DhRke2gb/pxT3R8zqGifbHC1
 q2gsSiwHTOlX4kDbzqd4m6B1LKS35vqrtIGDE1nzxnAv5EVmdLg=
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id
 98e67ed59e1d1-3bbbb6b57ccmr11429455a91.31.1798209315585; 
 Fri, 25 Dec 2026 06:35:15 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6afbecfesm29247566a91.17.2026.12.25.06.35.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 06:35:14 -0800 (PST)
Date: Fri, 25 Dec 2026 22:35:12 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Cc: thomas.petazzoni@bootlin.com
Message-ID: <ay5_IITq1vDuLv5a@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay5jbRv2cZc4CZ01@example.org>
References: <ay5jbRv2cZc4CZ01@example.org>
Subject: [Buildroot] [PATCH v2] package/xterm: fix tgetent cross-compile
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


xterm's configure probes for the tgetent() library (cf_cv_lib_tgetent)
by compiling and running test programs, which cannot work when
cross-compiling; xterm ends up linked without the required
termcap/terminfo library.

Preset the cache variable from ncurses' pkg-config metadata so it picks
up ncurses/ncursesw and any separate terminfo library (e.g. -ltinfo /
-ltinfow).

Change-Id: I967a5350155c2cbc106fa8fcb2a288501aee8204
Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>
---
 package/xterm/xterm.mk | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/package/xterm/xterm.mk b/package/xterm/xterm.mk
index fb6de107e9..f29c50f472 100644
--- a/package/xterm/xterm.mk
+++ b/package/xterm/xterm.mk
@@ -18,6 +18,14 @@ XTERM_CONF_OPTS = --enable-256-color \
 # Avoid freetype2 path poisoning by imake
 XTERM_CONF_ENV = ac_cv_path_IMAKE=""
 
+# xterm's configure detects the tgetent() library by running test programs,
+# which cannot work when cross-compiling, leaving xterm linked without the
+# proper termcap/terminfo library. Preset the configure cache variable with
+# the libraries ncurses reports; ncurses' .pc file already carries the
+# separate terminfo library when built with --with-termlib (the Buildroot
+# default), e.g. "-lncurses -ltinfo" or "-lncursesw -ltinfow".
+XTERM_CONF_ENV += cf_cv_lib_tgetent="$$($(PKG_CONFIG_HOST_BINARY) --libs ncurses)"
+
 ifeq ($(BR2_PACKAGE_XLIB_LIBXFT),y)
 XTERM_DEPENDENCIES += xlib_libXft
 XTERM_CONF_OPTS += --enable-freetype \
-- 
2.39.5

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
