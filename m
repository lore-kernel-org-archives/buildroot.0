Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC595606A329
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 16:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jiaYzHlJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C16F160639;
	Sun, 13 Dec 2026 16:57:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tLOsw1gm0Jzw; Sun, 13 Dec 2026 16:57:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BDDB96063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797181075;
	b=HST9LAU4nANb18O7RhXrGMYhM8V84148k3Dxkdb7oeNNkFwYrSm1SDcbA2C3yvAs9B8w
	 /4If6+upFY0N461DvXJUbAIHAJWnIxjVaXSZ9CObMAwWICvKxiXZys4uOKvCizXyJIN4Z
	 goErJupqoEHAacwZNUdBt11GvDifiCV26giGCHDDo1TLXIOvqkNJ9ZvHbMzqIdfXjA0DN
	 dMQr13rtViCuhui5tt4eFvGaWSSjJb8TQVzR4TcG4XPYq0jNAPwiPyN9s+mDNO9uFuHdg
	 p8k7Rsdfo7HVdHv/m44bW9HY9MFUm6oFWkVBODXGcDjGrOsF7dH7mgLOC+IN7P9cymA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797181075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=tXPhbokMWd3aHfY/WV1j0keqOufFBLtBeFxx9ZAVf2M=;
	b=Fj5+T7tOSImsD5DXl0ygJXzvRjEv4F6yKJ/AKn545qVvtlxW5jOcGDlo89B2gLUGCURT
	 tMz3y2lGdYUv3B4ggXB39ohZV3Y4V1/tcH0aqt+Kp6ZWNQELimytvcFJu8FNFN2jBdGGs
	 2GdUGWz5PBnIjSDmTTrsj2llErsWL4Jr2u9Og/eEM8F6sfRMfJAqJLfOahSp34SEJM0CL
	 PesO8zjkN5jdawxPSY6MHTpI++01VCk4PZofeLPh8nwzjNP2gWBEiPEzwqX9HI67Nldjx
	 XOmTprn9Tk+2lCPMHCfKTk0M5vo0KHzcR/v3K3MI6dV4XzYEIOj9QrtgRchVQtJdY5w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797181075;
	bh=tXPhbokMWd3aHfY/WV1j0keqOufFBLtBeFxx9ZAVf2M=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jiaYzHlJJnkLknkGLfyLtAPbomwl+9jxjpR6AyPqKcivxclzYoyCSouO7qD3Bn1pp
	 CRUTGMRfHt7dBRPkJJN+SurmWYDutxSGPT1PZ0P1NNk9kGtCOAeJH2TmQL0kub06SV
	 Pz/QNNUpvufC8nMZvQZpOptvexzz6BIi+CcBEb9uGJjdmCTv6TPCFVDcm1MB3ewAST
	 XyogDI6FHpy6IDk5zXSyHSzh1gjg2X9bCrbn+Uw7QXhQxtlYa45vEDs1XgUE9qEiVr
	 WDxRSaN9ZqWDrRQYaD5R8sqnNueA2XKa0a0Tja9uQK+jVngr2WjIA3r4KA0mYB8rin
	 rre5L0MWBhyTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDDB96063F;
	Sun, 13 Dec 2026 16:57:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A2474364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 16:57:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9421240087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 16:57:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bqpXYr-s1E8u for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 16:57:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0301740070
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0301740070
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 16:57:52 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id E352B19F576;
 Sun, 13 Dec 2026 17:57:48 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 17:57:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 17:57:48 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261211095845.1368242-1-giulio.benetti@benettiengineering.com>
References: <20261211095845.1368242-1-giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <b389553061178263fc9d87a845a7695a@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/esp-hosted: bump to version
 2026-12-09
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 10:58, Giulio Benetti wrote:
> This version adds a unified "hosted" transport driver, ESP32 boot and
> OTA support, and reworks the SPI, SPI-HD, SDIO and USB transports.
> The spi and sdio targets used by Buildroot are still available and
> build the same esp32_spi and esp32_sdio modules.
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
