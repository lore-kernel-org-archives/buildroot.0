Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B236606A699
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 17:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=stDkiKpr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 03E0D6068F;
	Fri, 18 Dec 2026 17:20:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xSrSPqTMVxgI; Fri, 18 Dec 2026 17:20:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2494A606E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797614452;
	b=X5JqWxs9oqnaaW2S1nILls7YRRNyZ2XY8WxFIlKX1noDO+72Qx/AH203je3XKEavEsyt
	 2nEM7uK9VnAMsgQQIV/4+S+je/Vk+h1Pb4S0qIVyrWBS7f2ClQ8b25B4EE6XYTaYTEUl4
	 u4C78JQ5xfwqG1cSsBu3+G5+YFyMNvXh88vVfwvWWpb5pVLtq4yKlggeb7ycKiBZ3z6s4
	 MkumvoFP6dL+SLEum+PYKD6hiAEj3V0jnnHezJ2Xz10zM4Q4KLpQzdBbT9OxReX+/Kque
	 XaV8QM0CF5WO2zhLgzjOI+Jp/voxFvtfZlXfwavYsGk8bc57/bgrFEUdH5iE/w2XO/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797614452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=kFu87umtzmbQ6lN64vzboHlyi7XVrQILczsT/oIz1IA=;
	b=LyLZa5BljLqKhG52UwbPquE+6V4AyOguxav45woPikhxGFzN/vNYytjxSixMAleNvY6Z
	 K/RLQrTaUiRtFjODgt7Baqw0bI0L4YKbgLZUhq85Fg0ijt6iaoAmplUZZ98ssiNnDdkEc
	 9Bz6Ytdf8ZPEzUpHZtETJIdx8EwgLwI/C5In2p4/cbkaHN0g+vz1jb4fQ4MjWkeq4y801
	 pLGmBKPPkWVIBLRFSTIwPAZp1j5meIpu26risYIojLRSPSh9nKj/LasXuF4InEmCXasxG
	 LVYm/41zIDHp2gQQbeAOdUheFmmH7HQ1esLFug779ltKqeakyJR8Jj/OWP6+mmndIFQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797614452;
	bh=kFu87umtzmbQ6lN64vzboHlyi7XVrQILczsT/oIz1IA=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=stDkiKpra5YJ5q4iK7rlwsg6+CeArKTBFnDsl+T2oIrCL22aGowL64BUjTvAlJ+i9
	 CvLbyQx9vDukIFNaIvfpuC4oxc1VemTaqxKyIQYnxhRsiwGzaTl6YQzuEjSUAvW2o5
	 Y7BRoPxrOMQRxj/mUKoP1xCEgoAaXytDguB1cqETdPxV2sgsmpA6LNwfScTqn3QsUj
	 b12tfDSbSKgnaxFMHvCZoj8ur9LgIZ01rUcyBiC36zsbXCfGyPmaKyddQGE0PKf+4t
	 c4TuijsGo2X4Umo04Kr3CEd6PmDc4PwU3FEiqgWVb0JLMBKq97f4UNvbxnMN4dMCJg
	 elPO7zhLqe2zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2494A606E9;
	Fri, 18 Dec 2026 17:20:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 10954169
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:20:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0E3E28232B
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:20:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZFps3O8g5USw for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 17:20:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6032B82234
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6032B82234
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:20:50 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 49CF02C85399;
 Fri, 18 Dec 2026 18:20:48 +0100 (CET)
Message-ID: <33a83ea2-467d-4b04-b4f6-7945b6e374ef@bubu1.eu>
Date: Fri, 18 Dec 2026 18:20:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Michael Nosthoff <buildroot@heine.tech>, buildroot@buildroot.org
References: <20261215155757.737658-1-buildroot@heine.tech>
 <20261215155757.737658-3-buildroot@heine.tech>
Content-Language: en-US
In-Reply-To: <20261215155757.737658-3-buildroot@heine.tech>
Subject: Re: [Buildroot] [PATCH 3/6] package/boost: enforce GCC requirements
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

On 12/15/26 16:57, Michael Nosthoff via buildroot wrote:
> in Config.in:
> Add missing compiler version guards for packages using C++11/14
> GCC 4.8 for JSON and URL
> GCC 4.9 for Wave (needs <regex>)
> GCC 5 for Locale and Nowide (needs libstdc++ features)

So far I understand this.

> 
> in boost.mk:
> GCC before 6 defaults to C++03, so version guards alone do not enable
> the required features. For these compilers, use GNU C++14 when Math is
> selected, or GNU C++11 when a selected library requires it. Preserve
> compiler defaults for C++03-only selections and GCC 6 or newer.

But you lost me here. Could you explain what this is fixing/working 
around? Unfortunately I can't follow what this is for right now.

 > [...]

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
