Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936E2606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 00:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YCZr2r7o
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2737360AEF;
	Wed,  9 Dec 2026 00:42:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ca3oFlh0wfC; Wed,  9 Dec 2026 00:42:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 494D960AD8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796776970;
	b=laVABe3rcN2cVjhLHkjD17P/dUq/SREKHRS/HYsbyQffK8rU38mv26FSU9JjCK0skYl2
	 SRX/E0Eg6ie/AeMOMwKMOxP/AIYMYwXYjMtv8qUkMiX3TJ3UEwoo8GLkPjL9UyjtyGBu7
	 GZEi2qDxMZOG8hFZf1LTla9yX3umqFaQ71oGuBzMgY29G/HSUzQ44mzsSdk3Citojp5hw
	 LIDMODMFZSPKZ7a5CpdAa7xmQ1C6NqvasqvwPZhqaMd5Ly9STur6jRfIpHQf/RrMdizhY
	 387bSW09cP4iO6GGFV1ldClQXFGxOn4A7A2vJi5ZJ8z1NXg3njiX9ZAJk9YmF7TT8Gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796776970;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=tUvJhNX98JxF0mKYWQ9syGq4pmxPwriaXqL0z8nM7lo=;
	b=QNRKxLa+YixQUNw2v38ddsjzH3HTGSzar2F726PkrhVBBdrgcDzxHk6h7ZXTrlKaHd/B
	 6Wzoh4VJG854MwVieopRLShsR9bNnQGybuv4TZWp5130xwvYKBMkPgol8ybQtsmJY7kQm
	 YvYXXFfOqc/9R2aSx/xkSUT0X7gWiUrcJLzVA6XIC7wrJnj1dou/KV4uvDhKxTGMlS5Cg
	 yZHz3ysdMTEu0P/E2l69fCkpuqpJjH2aCdFFh8+FEC/rZEbA/9XxOPukTJ76xctlebnEX
	 Lo58EKKpJ67jBKBkk0aHsBZ9tA0Pqebs+QqvT/GaUMV04iU7nWhP3Xj+oadrsToXkZg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796776970;
	bh=tUvJhNX98JxF0mKYWQ9syGq4pmxPwriaXqL0z8nM7lo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YCZr2r7oROvsAB6Uz/rcKhviWPakDcVeOxwbBLM9T/YpOQlGVSpXuFxCmmTHZ3oDs
	 IEcJuy5dCPrO5Ys5TxyWSMz+yYZ2u0wjXSVliNZJh0sJShGnRvzl8qGI9EZLeXCYvl
	 vLGjQ/z9b0fe88VGe3swnxxuM8qBEy18W5Vl2i69vZI0Ps6R3iLCcfC0s45i/UvLwD
	 VCKCDpCkipGnH/nHGmqFGGGoRT0BMkiAYFw4nZbu84mVepYpK2KPXGyPl86ReSzmYn
	 7cIQ+lirsoVyPET7Nqvhk/beWs199eOzRoksbMpxopEHy428MxLXRPB0Ok8UitVGv6
	 67fJ+p9FWAMpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 494D960AD8;
	Wed,  9 Dec 2026 00:42:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 394852FF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 00:42:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F578400E7
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 00:42:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z9wI-qrP8_LC for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 00:42:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4EEF9400F2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4EEF9400F2
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 00:42:46 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 8F01E2C851CB;
 Wed, 09 Dec 2026 01:42:44 +0100 (CET)
Message-ID: <e91cd841-1a02-462f-a692-ff264374eee0@bubu1.eu>
Date: Wed, 9 Dec 2026 01:42:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Eric Le Bihan <eric.le.bihan.dev@free.fr>
References: <20261208223734.517508-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261208223734.517508-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/eudev/S10udevd: always pass
 --daemon and --pidfile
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 23:37, Fiona Klute wrote:
> Both options are required for the init script to work. If someone were
> to override UDEVD_ARGS and omit them it would break, so move them out
> of UDEVD_ARGS.
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
