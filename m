Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C2C606A691
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 22:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SA8QLnQG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C9E26071B;
	Mon,  7 Dec 2026 22:36:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qgdM18xEoBlu; Mon,  7 Dec 2026 22:36:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DB10B60722
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796683014;
	b=sVosvnml9fa2S6LIBW7ElGEIhOvQLir131vglNaJziWuPAs5SDVAYwA18wd4aF7sCWIa
	 zmw+VikUMKX45k+snKuFKAsgmdLgYHOkUMOwG4h1XGRPNU0ccDI06toRlq2/lMrJs+2pE
	 GDmGmiAHC3gvOMZ9ryO+o11wF4EuYDk0SB1viEDkxFkxx4fRsMnpVTOO9Ja3tKcLpFuW7
	 xSvpoSaLvxyI9cAafnLTH/JOMHr1MExZdcqqcXmxRpJAn5cMMlCwlL92AL3GGUYDc9XLy
	 UgyRUpW0qD0T49QLUEIhRLW9kauiHnzQ5Jiwx2HVY7rwGpe6CxXv0DHwtN3Fy03/zAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796683014;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=KsZ0I4EDbd0gHfGmhs/eNdKniWWa0H3zb8KbxiXtyy0=;
	b=OYLg6s4taYV6hq1d7yvPN9nbYgEgl0QnyDShubJjGBlaDH8Udwogg/L1t8x05xJt7Zcq
	 OUlIFShKHLHL1XT2ByFAp5m0xWJ7cZ8dXYXuKllEwPr248dVHoo131GRculJ7d0+ucYXA
	 1JIcB1xvgCr9YZf5oBbXAffD3S0mDVfl47vRnt8Ru8USyBSjH7eVN2cCfp+hJodaMaeLV
	 VtgvvV7pEb6uQgrZO1y4EtqHDuQzsUD1ImYr3rNJKCAReq7CqAMMbQ54FpmaFReGSvJGm
	 P9E93UHh7R2hwXQbBVhISpJgBGDcLZgWcRHPotfBEve9AOanBOdFx2r1r6hUKCTSNfg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796683013;
	bh=KsZ0I4EDbd0gHfGmhs/eNdKniWWa0H3zb8KbxiXtyy0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SA8QLnQGNY41f1rDWfUjAxYzKWW9fynB+giladyg5mBJPURc5el5oIJTNj+WyBVeT
	 5G+L+IaTAYojGwItHYAvBA9dc4AaJ1CWvYNo3dk9EEKVMp2Wfcx8IvklGCBIFlj+4k
	 ya1EWNOkfWKoFnga4F8DDz0ThNY/9+ZrLnBlhtBYJmSaQOWPLPlVndDZJYhTaATrgu
	 B6hhqRhQTPje4oDwv2t9KOHEUQ+kDde4QQ24sxGMpgSeS1E5JX+s1OKZsmM0+8DdgS
	 4+KXdDLMTZha+Y26ZpVurWyFdDarc/YeIrqOdEkkJy9loAdUaMNczucmGPQ9dwcY1j
	 OrcJDx2v10SUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DB10B60722;
	Mon,  7 Dec 2026 22:36:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E3F3372
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 22:36:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3319780FAB
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 22:36:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wlpA77TzPQHx for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 22:36:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 52EB88084D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 52EB88084D
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 22:36:49 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 8F2622C85919;
 Mon, 07 Dec 2026 23:36:47 +0100 (CET)
Message-ID: <d636b809-e16f-4b92-9d47-bac384208874@bubu1.eu>
Date: Mon, 7 Dec 2026 23:36:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: Eugene Tarassov <eugene@largest.net>, Norbert Lange <nolange79@gmail.com>
References: <20261207204012.3374819-1-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261207204012.3374819-1-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH] package/tcf-agent: bump to version 1.11.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 21:40, Giulio Benetti wrote:
> Drop patch 0001, the STT_ARM_16BIT definition is now provided by
> agent/tcf/services/tcf_elf.h since upstream commit:
> https://gitlab.eclipse.org/eclipse/tcf/tcf.agent/-/commit/512896b9
> 
> Drop patch 0003 that is now upstream:
> https://gitlab.eclipse.org/eclipse/tcf/tcf.agent/-/commit/f50d121c
> 
> Rename the remaining uClibc-ng patch to 0001.
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
