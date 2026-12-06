Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3398606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 15:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KjzynvNK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B435605F8;
	Sun,  6 Dec 2026 15:59:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U-hWdgj7S9UQ; Sun,  6 Dec 2026 15:59:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A82AB605FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796572759;
	b=Ri/vlPfIld7jdo4RaaQSGu54msm2O8H26KQFC/vS+vpjHoNSMjEM34fDyij3y9WktFsZ
	 TlMCSJpEaDL48L05RWcHDcHhFKkZBllITv/HbSFiTzlzW8Y6v/aDzkK05sWjtqGmLUawB
	 8oofBS3gUH1Jh5lwVgh77Lp/sXlP5wtGTubTsMSgg6HOsF9967oZ/GJqtFgJmvl/JDgLv
	 jmzMTbT5dBufby561q2qKaPj7WzlX92iHDEusgFpqPbbFM57mTMI7tNjO9A5IBaW93tNy
	 U9FYuCNYyecid720qTAu5HyOVcaVBj+3Gi7i7L2EvmCMhTWVEjZkhabDX121i8B+tKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796572759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=6P4OgmeYXHv10SImko2ELDkuJVc4HabCxVfwhnq22SU=;
	b=Yc+j/q6MsMK2il3QbU+TJvdhYpHdjzXKZCKKkQbU47kXCbXRoijAcQlELYDmEEJK9kYP
	 zaAEkJ7Njxjo+YHFPKgpdgP91R8b3bmNKTdkzjISW596v3Sn/ISbx3RJLeoo7GkkjM6uZ
	 ZktkPFzbjBLSZdEMS0DqmiRV1HJCrgoR6o/jGk/dBJ3d5k+SnuBiZ3OmZ+Cy9mTJI6PoU
	 Rs4wjdvKe4r5gE0+EZDK+kbeJ3n7P/OXoLNsBI97VnPTBwfGRD111n7vQnqm4vYWp3pQK
	 t5nTcdKRp1TzXF5hTu3u8FVy1r/wXEqiOXp2ylgxjXaM3/kzmDWrIwMm7vGGp3vm3bg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796572759;
	bh=6P4OgmeYXHv10SImko2ELDkuJVc4HabCxVfwhnq22SU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KjzynvNKB2eVLmShcMIFKDGenrAHfT74Fusbksp5Jp61qHpnD3tBH46tiUA5xjFyJ
	 ThnjuL3WdeI0nSxvcIv5zb33s6GbIY0J3WF8Wa5bY7pLMotydkTz+IRiP08jmAbqJz
	 dsFSNoPajs1laXevx8fLvqlU71iQC2PJ7o+EGu2L4lm0ZjCzziKq7hQVK4GY8n9G6r
	 xIbLQdS4EDaqcXoK6G6Lf0eJ+D3Q3mMSqJCW/DiyzasRplYVqdv1pufAGs6I3e04ex
	 dBgNf9bCNwcRfgmQTJQyUpydM3/JKjFhZLZPATAfLr+aOSetevHNk3rFW7VTKEMK1s
	 fcvVKamgJKakQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A82AB605FD;
	Sun,  6 Dec 2026 15:59:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 250502C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:59:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 226E280F49
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:59:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y5Gn6IMSiVai for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 15:59:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2EFB880F42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2EFB880F42
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 15:59:16 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 9E5902C85339;
 Sun, 06 Dec 2026 16:59:14 +0100 (CET)
Message-ID: <845513c8-b8a3-4943-b890-403986dfd141@bubu1.eu>
Date: Sun, 6 Dec 2026 16:59:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
 <20261205180247.13158-4-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261205180247.13158-4-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 4/9] package/firmware-utils: fix build with
 uClibc-ng on aarch64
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On 12/5/26 19:02, Giulio Benetti wrote:
> mkzyxelzldfw passes the address of st_mtime to localtime(), but with
> uClibc-ng on aarch64 st_mtime is an int and not a time_t, so the build
> fails with GCC >= 14:
> 
> src/mkzyxelzldfw.c:649:44: error: passing argument 1 of 'localtime' from incompatible pointer type [-Wincompatible-pointer-types]
> 
> Add a local patch copying the value to a time_t variable to fix the
> build failure.
> 
> Fixes:
> https://autobuild.buildroot.org/results/3e0/3e05a0b9acac193479bf3428c27498e8effa613d/
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
>   ...w-do-not-assume-st_mtime-is-a-time_t.patch | 37 +++++++++++++++++++
>   1 file changed, 37 insertions(+)
>   create mode 100644 package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch
> 
> diff --git a/package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch b/package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch
> new file mode 100644
> index 0000000000..28c7ab9070
> --- /dev/null
> +++ b/package/firmware-utils/0001-mkzyxelzldfw-do-not-assume-st_mtime-is-a-time_t.patch
> @@ -0,0 +1,37 @@
> +From: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +Date: Fri, 4 Dec 2026 16:00:00 +0100
> +Subject: [PATCH] mkzyxelzldfw: do not assume st_mtime is a time_t
> +
> +On some C libraries the type of the st_mtime member of struct stat is
> +not time_t, e.g. it is an int with uClibc-ng on aarch64, so passing its
> +address to localtime() fails to build with GCC >= 14:
> +
> +src/mkzyxelzldfw.c:649:44: error: passing argument 1 of 'localtime' from incompatible pointer type [-Wincompatible-pointer-types]
> +
> +Copy the value to a time_t variable first.
> +
> +Upstream: https://lore.kernel.org/openwrt-devel/20261204192905.840753-1-giulio.benetti@benettiengineering.com/

Your commit message says "add a local patch", but here's an upstream 
link. But the link is 404.
What happened? (We'd of course stronly prefer a patch that's been 
upstream submitted).

> +Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
