Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98054606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RlTXwCBV;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=l68+cXUr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6DA1680CB1;
	Sat, 26 Dec 2026 14:04:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2g8r7FiKo1Un; Sat, 26 Dec 2026 14:04:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A2A9480C4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293853;
	b=PfMvFMB/fEt/b36mEM6xGjSb9y+rhnHwAuduqtUAH6+7MhuKFcbKuTuuUxflPfPYm+Sk
	 2zsMFARzWAM7moJspV2wztoniRlynrItf714VpT+rvcy1LNaTSxEZvEHKVPtFG2wbSzGx
	 AO6bTleDHpWA+HKLYUygSyVLEn4k9vW7nMiswSHxHDQgT5n/q2kzlTFnPJAGoskjnbTrf
	 YQvoCAL8D6uMdzEBXg7pTduC9656yOc+GwivBQsqUWX3017N1ghTIdvwHP91TjA06Nxbx
	 kun/7pKXHBudVakggZ2l+ldFTbcfETN+xEwwzwcCgyx6VJxuuBfwdLzYJx9ln6vb+4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=70mXLR4oM1mxcfYyKYH5ppB/g456yt32eYRv5YHvOwI=;
	b=s0WM5pTzRWSPpkPNwMgOkaCPgAvHccfD2wbRWsVJlyWYomymquRm69u8T/CaR5Hig3kd
	 nwdrtYWG78GhTqc75aJV8pNyWiPEKydkWeC2hwjo0gWJ4sTo7xwzUJe4RZMeQ3Z1/jsn/
	 B0zF5JhW37eSdXJcNWGK1rALorD4ZIabTx5PQsjxUctyAG3tGFN8sp165tScsTyr6A5Bu
	 MWqTfLnf5MfYHslU2CRtBE4n/SlP1AwvpzgfSzmp2WdwlwoF+ZODQZyIMSIug9lw1HtDl
	 t7CNYwrvUjKF4OvzdZI8wAVu2NHPsjIAOM9ErkZtaSk6wRBmqOaolS70VLznqfR5cAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293853;
	bh=70mXLR4oM1mxcfYyKYH5ppB/g456yt32eYRv5YHvOwI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RlTXwCBVCpOoty0Fxjti5RTh6KRMTv5p1oQzptz0DcZ1dVZNBaNfo4phsx9bxlSJZ
	 j8tMLzTt2C3aNOmAMXDSWfn8Syohxk3yjXp8gf4YZAM5x+z9WHjD7tHwk5yShARYxw
	 g4CPJJbTgDXmNzDhTRBFU+gVoOuj38zEjjKWsopf7CByBFr/O0ZDx7EzxyZtFLnirw
	 izb+3rB9BWQ4gvpRuY6xBtZN/5ZPNx0w//wqL2SgpvZaXwuk6ve+l8Iuq/QJFegn+z
	 XWxF3eErhsDq3HCVfmakspQJSeKtJdA/lvtz7m+7zKtXvnMo6AMNmkQCegX8fL6FJZ
	 6BZmjN+noFqow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2A9480C4D;
	Sat, 26 Dec 2026 14:04:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C8A4D1A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AF09740549
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JXZBFxeqrNQA for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E13AE40583
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=l68+cXUr
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E13AE40583
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:09 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSNSxFUJXbYILhSNUxh29Q; Sat, 26 Dec 2026 15:04:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293848; bh=oGiEq/XA1j+sELMz709U0MndEEYA69SLHBiUq/PxO9w=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=l68+cXUr+3OZisjlRFsbf3Q/ZU4U8iTUjKV+G+GNfkJocrHJsB15xXSA0vhT5JGLW
 uoC9w91LcPo4GZGT/02DPGDMgyLM6uyxkmBVdzoAqYEjmtvLGALDS/slE+TmeB4B1y
 JA6BOCDsn0hAayV/XpqdoWtMtEPa3bBwtgXI6a8M9Gb05XTor1Q0P1+83Zgcn9O3UY
 gc33HpLfKKsyTTr1PjFBnPGxcVKRdioIyVMoCWw48/9jrh57x/fsjgsz34VWZfkzRp
 x6dytR9Tp9NcTVxbF2B8/TpEN9xC6NexUHLpRF04uiq/uzsjR2TLMcZxrmECxDndYU
 2+0O1WrDb9/UQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261106143409.2581133-1-angelo.compagnucci@gmail.com>
References: <20260605111256.107837-1-paul.louvel@bootlin.com>
 <20261106143409.2581133-1-angelo.compagnucci@gmail.com>
Message-ID: <179829384801.2885404.3749188875304362724@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKQO8vBqykCwb75QACAZ0DKvpu0QkDsJUIli20NgfUsiSySaE6vD4VQjviCUHORKhj9FZ0yZZGPj80nYa0P9MXXrXVDFa//enNt4pSjCud9TLnlKPB6Z
 51Vuxi1J+auZYTOTN7dwM8kf+mxWOzKWlAo1hUw/eglhNbF/ZsnD82AFLghtxo7t6+u8wlkxGjYjXzaRG6UtgkdsbYlMGpBW+kWcuCq9jBR9OLvy7kKMjqiX
 47FGZBSyNSinP6Or316Mcmx0rnxq+hdOeKxD4djv4zXfGgp6aB454RMuXvJ9TEiJ
Subject: Re: [Buildroot] [PATCH v2 1/2] package/qt5/qt5base: export the
 OpenGL and EGL library dirs to CMake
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,T_PDS_PRO_TLD autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> ++            CMAKE_EGL_LIBDIR += $$cmakeTargetPath($$dir)

With -L/first -L/second, qmake writes "/first /second" into the
generated file. CMake looks in one directory containing a space.
I reproduced this with a dummy libEGL.so only in the second directory.

I tried the following after the EGL loop in gui.pro

    CMAKE_EGL_LIBDIR = $$join(CMAKE_EGL_LIBDIR, ";")

There's a second step. In _qt5gui_find_extra_libs in
Qt5GuiConfigExtras.cmake.in, store the list once inside the macro

    set(_qt5gui_libdirs \"${LibDir}\")

and use this in both find_library calls

    PATHS ${_qt5gui_libdirs}

The quoted PATHS argument otherwise treats even the semicolon list
as a single path. With both changes the Qt macro finds EGL and GLESv2 in the
second directory. I checked single and explicit paths as well.
I haven't linked QtWebKit.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
