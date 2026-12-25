Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1DB606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YDqPfT32
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5145A60651;
	Fri, 25 Dec 2026 22:58:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gsnS-X4vZMvk; Fri, 25 Dec 2026 22:58:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6068B6063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798239480;
	b=bh05vvlltCD9rVTPObApCV7BOWwjBcY8y8raxknTzQAVo5gRdaA36W4AjE53QjygGVWw
	 KYnMcwb5W0T5UbXHDhQAlkD6Qtm2t027uPxg14mnZQ0x2O0oacFP7hPxAKFhgWhIHSHXz
	 gFJJgAfaSHO9vLC2mrKZmkcImGNwxoabpo+r2eGh//3bd0Q8kC8FNlFhiivFmBcbKv27b
	 NMpjMh7gOKurQ+ElnBb3ZLzWGRzefXj6a27guFVPqouUCAuw2Y26CGs4sFjOdnNSAw8Fu
	 gjjdgaX6kGXMJprI6Qfawo/f7XE5MGZa14CgzZMuAb/22DSlQHr07v86MGP7U6pa5HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798239480;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VUPQoImitIk06uLuRfGzodqBBBLfhTOvOJeLrihEaF4=;
	b=mmXuSRISrbdiZTr98bP4h6mZPwudtTfOutHS6vBrDWHmc+kQ8/Z0xu74oNTeYTCFnAdi
	 4ZpYKHVCk0MSXEBakpuwbjUOCOedEPnfsFrBjYlBkaukJ3GIS9u18P/fNlABYov4EObJp
	 SeXXmznmp5HSGPGOOKO48lmeHP4odREYgGNYYZpSj/1LYqWtHtR7DzF7LeQPv54S9k50q
	 VTvTb6kBEEbcBrPduM4w40FNNzQnxj5qiANREb2N6J+BigYt/wuOi6dqrlfRM/HukqfhG
	 X7kG0kHouv2UWNkUln1LqzsNtRaH7NDBuja85RcNj/Q40Qa0gTSoVfdPyFCMwE1gaHQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798239480;
	bh=VUPQoImitIk06uLuRfGzodqBBBLfhTOvOJeLrihEaF4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YDqPfT32I3jRpAaUzy22txYC7zu5wboAlVtEKdfTKxpIyXmnwFZs4vQRrOLYqvRXG
	 reDYJM4vLm0LAblIVZGnAxEzrN64fBBWRR22pvhZmU0TreRdLokY1kbndSgCagNjQ0
	 eATgMSW8vHUNKbFl2jO0Q76PfN7If+jqQ0WM3CxY0suD60Id24eGujJi2VGo1FjAbG
	 idQ0fbtxqJ3a77X2uGnarywdPj1ivDXxNDD5BvWZmPTKBwPGtEVaBS+kFddhWrWTQR
	 /keGdOeR+jPIpALvdKRbxSM1WCJHPXj7dy4PEbGnU64zhXdt18T9dO6EQ7RtF4He0y
	 Ev/a9HOgk35MA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6068B6063F;
	Fri, 25 Dec 2026 22:58:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F9BE266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:57:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8578A400E5
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:57:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MZvKMbPSqNRz for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:57:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 81118400A9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 81118400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:57:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 84CB9C0D63A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:57:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 77BA5602EC;
 Fri, 25 Dec 2026 22:57:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 68C1911550051; Fri, 25 Dec 2026 23:57:54 +0100 (CET)
Date: Fri, 25 Dec 2026 23:57:53 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, Joseph Kogut <joseph.kogut@gmail.com>
Message-ID: <ay707Z6rE10yHkuc@windsurf>
References: <20261225214219.699837-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225214219.699837-1-buildroot@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/llama-cpp: disable web UI
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 10:36:15PM +0100, Marcus Hoffmann via buildroot wrote:
> Since version b10702 llama-cpp enables the embedded llama-server UI by
> default. This tries to download a UI asset bundle from huggingface and
> additionally misdetects the version information outside of a git repo,
> so the build system falls back to downloading the "latest" asset bundle
> which has a different layout than the one this older version expects.
> 
> This results in the build failing with:
> 
>    -- UI: downloading from latest: https://huggingface.co/buckets/ggml-org/llama-ui/resolve/latest/dist.tar.gz
>    missing required asset(s):
>        bundle[hash].js
>        bundle[hash].css
>        workbox[hash].js
>    CMake Error at .../scripts/ui-assets.cmake:291 (message):
>      UI: llama-ui-embed failed (1)
> 
> Disable the broken prebuilt UI download.
> 
> Fixes: 98258e3064a589812eee634dcdd44015f86b295d ("package/llama-cpp: bump version to b10702")
> 
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
