Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B9D606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eM0Lw3yG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynpIpmQT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E39B780E44;
	Fri, 25 Dec 2026 14:34:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lD1mk2-Y_pb2; Fri, 25 Dec 2026 14:34:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1BB2380D01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209292;
	b=Hko/h2v5PhMj7ZgseJGoSyhPQYvdnpCz83tHfMiiIK77R0ch6bIea/YVb2v4Gr0BrG/D
	 cQVxCJzK3VrwaCUAOXDB4V0p0ConW7IKspABLzyGMUOKBo35W/hbgwvFzqQskiJgu25kI
	 DtGjeHyqVgpqFHeXP4NiOgvy1mkxTxf0mabyqzjFF3N5I99SIAOWBecyeqU9nUfoSHfub
	 Nqrmm5+kK11xd2YhKE8ccpmG9R4eq0r/+wZr5XWzGdfmOx8f/V1b7A+ZL6qnK/BbvJyuR
	 pg8445CSCjR1/fvpXpopeeAWc3gY6/jtyNmfp9cgQfvKz/1yp4Xj8knDgOsHKg5KHFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209292;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:MIME-Version:
	 Content-Disposition:In-Reply-To:References:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ag4U/SsvjrW+GbLGsgbcCcTtrJLtFYxy55PLQd9HNmM=;
	b=Tr/7z3zMz3qer15LmbY9wtdvPYQoAqFA6n8h5L/EuKUr7jjN8sC5eDMMY4Q0y1pXkfbv
	 zusKQeh2568jaa1e15xcJKnlw9r6VGWj/6DHnvpgSpQqB5iDlFfC779JCQS3dmr1d7EH1
	 MRanREHgelBwNxyIsUK0w9+WYPgsjxi0x9eCuq2ru3/cYNYgjGzrPekG753l1Y5Y8/xI/
	 RnhA+9dX31TjRxOxbv2wZHG5JsRbjl2p+N/pgfNbUl1M1eF3VbVIvOj4r8xJrt2kBAbN5
	 r2tZo8kqs+UOEWSp0qRPBlt6699Xfd0M3K1HxS1DBLQhfR+P1ULj1tkejrEIMpZ/Aig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynpIpmQT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209292;
	bh=ag4U/SsvjrW+GbLGsgbcCcTtrJLtFYxy55PLQd9HNmM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eM0Lw3yGq24Rndw73uetRPgFUHiOAARPrHuUCaImlpUI4mv++5PFgYkaSIkSvD+st
	 TbSqfWLfCSGxSE2+uf7swhFqPCCr0bs4EjuyOZ+lHu1Iu2cjBx7ELFj06m9ruKCN/X
	 MfqP7ctC2FA5Tg9E4cvfDeDuG02XiFinRqxoFRjutE117vNjj7kWDAZ43BMtG+Mt52
	 kK8dFdONNeIkKAgAmRyERgmTr8HJTe5QNi047e9aSSCyEOSFPddk9TX6SOysp+HkYU
	 qrcYY5AmS+ncsg4gTxOvyklNnJQ28zD1/elYDi4nfBFARk1IVH6hAnRBy2YMETQB82
	 q48jz/sC9c2zQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BB2380D01;
	Fri, 25 Dec 2026 14:34:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 37467266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:34:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2892F80D01
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:34:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a_hJqG8z25J7 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:34:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7579880CED
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ynpIpmQT
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com
 [IPv6:2607:f8b0:4864:20::631])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7579880CED
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:34:50 +0000 (UTC)
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f7a7d28898so15454295ad.0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 06:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798209289; x=1798814089; darn=buildroot.org;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dw8Vg7dgo23qOdZxUPvQCiJfH/b2uZFR2wQ4yyZrlx8=;
 b=ynpIpmQTPr9Rco6d9amodmj3Cov3fW9nrrMnvbuJJ/EUsUmFN2rW5doIwBsv6zi1Z5
 XhbO0LpctmZ6RgOo7bUYB+jjZpgKEp8dBpz9bAzDROnzpCBnfPJX7pYKbytHl0GXXicW
 Ij5aF5AjdyGD8UZ8l3C1AsISe7i3r4mF16fXMTO7+oWhF03Brwrv5d2ljnxVX+UKex0n
 oNgluyahdo/56tZdImEP7EY8/468udRiU1Lu2KnDMeHnKeT/Acd9kIBqj1rZE596pTcw
 pJYz5ppurikMkrLPQALw3djDAd8Z30vTzZtiXC1xXp5HIkdqtDubBnji209t+fretzM8
 3r8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798209289; x=1798814089;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dw8Vg7dgo23qOdZxUPvQCiJfH/b2uZFR2wQ4yyZrlx8=;
 b=xRZ4B2WEqZlS4MC2m6WpxBOjt4mCNs213AwI5PBDkpzm5GRsfFsdNaJmQZ/MvxeeCv
 Ojah7Qk67ySV3ycHAFwpr1/UBpq2ZKFV1k+5zOWl8/bWh2gw1UILrl2JXPssxiUlyL4U
 w7qgOTUa8fe29FL5y/0mU4z9FN1YVdn4BuggeXPW/x1P9r09DMOWD1486f96BC2rWRNW
 hDu94O/8C2LczWIRIxOdkTAMEagWE8WEco8c2Npo5428PRaJPVdtiCTbPFKkXMh4wfKN
 9IsLsIInFjmCGplyarueJD9gaT6RnRHZPT/NzZP2ZKTULrAFcW9jLNi39fNIdSW9OmS7
 3TGw==
X-Gm-Message-State: AB4q+uFvpHH85Er/C6adV0nUnjiKRPB2spLolo422mpFGxQT8AgXzAgB
 mZI2s9z8hjC3+BRc4Ef7ZHqNa3BWjsYNdym8HX+At5MKmuAOYpCdqaNUOLhD5L8IeOY=
X-Gm-Gg: AZFdTZcdYg831PjUoAhdRUcJXk4RlueW1ZyBUh/Q1RzUnLbrl8ooXYXGlfTo4ZFrc5o
 RS5TsoH+GnU8Gu7Bhq2C6EN5CKOYxzslqmn/Q7Z4ucnRTIK2vsMFcvmdGTtiiWhS+o0QJ8MzInj
 BiW7TLYL34LPsZHiw6ReNR5FnppPTWUFAxLXSMSn44el5xeOlsS9BgbsEfSopIPsffatgwFdwm4
 nco8i9hlNqO93wKsQRMVCaD8uZ/U4PPQEqqcgH7PDPkA9wg4fgPrctJm6IGViOyLvP/ssIkP3xV
 ZlhdqxCL/7FTeJ9/Eg/5t5Ku1yIgkIKtNGjZhmHJuft2R/J3TgK9Skw7KWIlY4cYWmsF1UzEWiS
 NJ4TbRZH2hJzqhyAveS2azLsj+mDbGskSss5d2ubkRa1eHjrcmIRaM5yO6dpOItsLcFvKzRvUXl
 TZonAA3nb9yurqQPylBCBYxzgnPrdB6dNG8mfNAHPJVAewZ4+F8rulZR62o0gScqoO1ByYeiKW2
 h742zKXq0WsfRPIW8ED2gDJx2rm1xHKScM3xa/5OOo/RAq351jBxUsQmq+nrlNDmIHNVs+xUUe3
 FbFmCNSn0sZkFB+xfZ/DUZyqZOmTpge6VDY9PZb0zdmBtzZQXy8=
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id
 d9443c01a7336-2f772149c1emr108930135ad.43.1798209289326; 
 Fri, 25 Dec 2026 06:34:49 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a0f80c0asm126908565ad.49.2026.12.25.06.34.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 06:34:49 -0800 (PST)
Date: Fri, 25 Dec 2026 22:34:45 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Cc: thomas.petazzoni@bootlin.com
Message-ID: <ay5_BTkevbnAUNPh@example.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Date: Mon, 21 Dec 2026 15:53:16 +0800
Subject: [PATCH v2] package/xterm: fix tgetent cross-compile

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
