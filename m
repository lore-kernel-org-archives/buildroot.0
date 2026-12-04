Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366A4606A32F
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bHi2IW0L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 132A884716;
	Fri,  4 Dec 2026 13:03:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VaJ2oCjBmpRj; Fri,  4 Dec 2026 13:03:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2282984722
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389390;
	b=JLkOCOVaXozqI5nLpTyJ9uOcqwRIzhHhkMiGt+VCmDc2TpFqCPUq9UjQIN9zLpTRIDJ8
	 aWGyfUg+asOOhxDWdSpO8JOFctddd5eNKRYd0doN1kgkm2hhwLYTynwmnb5zDH3UZ23Ws
	 80iTn3O9zIUpigObJScvqBRGMBu9A7F9ENBNyRr5wtOYNccwly0Rb6z0M49u+oZxAv8H8
	 VQZ2PuxadxcWDCnNWh3wQ0za7pwWWsx0BCY2UdjRlqYf+vnYnG+jo7sd7+AmFuc+r/kXR
	 cR6qJz2QUdXbh+9PG0CUpPpMtc4JRm+U+1vuI5j6Xg7BSXa5HigET4xe6PgQNXWmtwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389390;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=MEgRSE5z+TK2FuLZ1No4sFx4CbxrT5gqGxf0tsOrrgY=;
	b=PzBtIjUMNPKQDEr2DASRWoelafU23DieonVTaE05YD6HKTpx+CEFQZNI8bsCqqQkKjvZ
	 bCMDlvBO5bnOrZpDU2PIIg3Nfu68/5NwTDrWFkdyFpG08kRadbyOC89N7E30QAGmev5OZ
	 OjesWyjioUxNzI3qWZCEz1pYsyzcn1GAet6UfNoDqIGBznKbZKjtbczDNjfPSxlvgxdV5
	 k+yaNVGH3Xrz+AXhDOndshGj/yOJcpI6TtHlyfz0i4/yKgCdrOFmOV4/qX4DlAA9a7OIp
	 SCDEXEhJIIn2ZTbvVf4LdtPjB0YwpOai2e5bPIVMEtEutb+B9yNeMbi336TGTX11p5Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389390;
	bh=MEgRSE5z+TK2FuLZ1No4sFx4CbxrT5gqGxf0tsOrrgY=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bHi2IW0LVoSqeU8CQBdViwoOgqK8jdOj1LiY9EYn7IfOtjc9cGLpcnnaikvJB0sjW
	 U2kmaCZHRyz33SJs+6GM62rpfEkZg1ndj1JcWbGo85OOemNLqT4RJCvtc0n/cXHHpF
	 1C6aYXJPOZK+w8RY41m8waYj1Yd5sUy0kwZVhTxioV1AAIjwZc7pPzWwZh5KnIMpGi
	 XqmIuthT125z8J5DMYwjE67sbionQcwkqY8WxSr1oOhy6RYrsGLU4p60V5iCgR2oUQ
	 IElR/zGT3xiSZLc2mwBJoHEwk+pBpwu8/w2zlBYinhchhntzXnOJkS98GcyMclP8qF
	 TvpNBIMXvTCRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2282984722;
	Fri,  4 Dec 2026 13:03:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BFCE9D5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2DE5C40E9F
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sGPZwT3EGnV9 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1F80940E92
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1F80940E92
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:06 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so8820655e9.2
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389385; x=1796994185;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gZlnZjIhj2Y2Hpo2/Aj4wAbXfJTgunVTO3gjUhbvjVk=;
 b=h3cMxGbmseYrg1t7qbVZs24/yYPAsJP5dlQ9E8xZzu5KvYOYq/tolBtQqnAwJc/9of
 dyn2sfHDZ4zLHii1NP9sqEla9ySz4Y0McgM6ZlzMlYhwirguo0EW69UcWfEh710bGsBX
 vlNKX2/OtESaDSUmD3uzVDiRTQeTcBtIuH9Hw8HazQoOlRkwzqXdL71U5bJpcYdMJCya
 vhGfKnjMcMLrixXr12ee7uShCdZoLX9memPUoU92lN+fhS1N6SfqPgDRbeCh4Hk0SqYF
 TdfyZryXJpKu0k7L+2KUjjmPAvTuA04696tXfXAqPKRVTOPosHmoAthhn9cTwVvzu7Kv
 X4wQ==
X-Gm-Message-State: APuU4Z9bcC5HjDR2YCNtkJYIhG+2juz/av7wxtSrmNHmGAjcut7s15nh
 hywvcaVFlVv65pc3bmecwKCKbS1pTR9atArBSIb/A2AAo+GIsR9H8XtOgJIDrr07gBrd/8UNdiY
 iFvMMhS4=
X-Gm-Gg: AZFdTZd8JbYoa3IlfbkVzmTAoTEkb9mCG+eBe7QBYhl0hap4Kgd5VXBHgix2gXAhJLA
 kiWdu246A1fqrRJTd0Rq09D3vgenZq8ptLlc9SIskAoahHaif+3Fzr4CUPiDxfoliup4EMt7pxW
 Zx2NjxG/khBeOGOKB9GifiiU+wxfnc7enqFIc4PEkea0gEETIGhmxAYdGgP04wgvPbs42pAS52T
 +HgCj4BJA+LBbt+OPhS4S8TFyk0w0Vm01ZyxhO5AijT4HiCbITo+rG6Spw1pew0CLmiAF5WgRRi
 +Qk5g8xC/jDU+OVykoyAXlI3n2uo3ay8cBdEjm/+E50qEwBSn/ck+l7BUxAEItXw73Wq4M04m1C
 yHRS5LjPgLfIcs5Y1VZhLQL65OxzC8DOwLvzLr3wdEVjjWGpL1/GR2kg3P9YMEFuWuu7klHjH1I
 l0VQxQ0768Byu2V42LtU5nuGswliYwKXzHlt0K7uvouKLC9yycQJMfl4KgUFT06h1q7RZqXHQ28
 psfY/WmWJEaPyAMIhrFHyQOebwY2+th1f4sDLmC13SVFVvuDtKdKYRVKDHJLEHZ2/e1K21CPZTB
 tGoRT3XJIJyjfr4hpTX+NGgacD+JIYI=
X-Received: by 2002:a05:600c:8b33:b0:49f:e8bf:8f9b with SMTP id
 5b1f17b1804b1-4bbeb6ec9c5mr36003305e9.4.1796389385187; 
 Fri, 04 Dec 2026 05:03:05 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbeb6c80a5sm33604205e9.3.2026.12.04.05.03.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:04 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:02 +0100
Message-ID: <20261204130303.1526159-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124172409.1613791-1-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/2] package/kvmtool: drop 32-bit arm support
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Upstream kvmtool dropped support for 32-bit arm with commit:
> https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/commit/?id=329fe56
> "Drop support for 32-bit arm"
> that was pulled in with the bump to 1117dbc8ceb2 (commit
> b393bff8c44be37f0b56bee61fdd1fef29f16e43), so building for arm now fails
> with:
> 
> Makefile:224: *** This architecture (arm) is not supported in kvmtool.  Stop.
> 
> So let's drop BR2_arm and BR2_armeb from the supported architectures.
> 
> Fixes:
> https://autobuild.buildroot.org/results/c6c/c6c10d55e603831c520e7e21f4c404b095158e41/
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2026.08.x. Thanks

> ---
>  package/kvmtool/Config.in | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/package/kvmtool/Config.in b/package/kvmtool/Config.in
> index 35225e0150..e978cce559 100644
> --- a/package/kvmtool/Config.in
> +++ b/package/kvmtool/Config.in
> @@ -5,13 +5,12 @@ config BR2_PACKAGE_KVMTOOL
>  	depends on (BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL)
>  	# Only mips big-endian seems to be supported (build breaks)
>  	# Should work on powerpc64 but the build breaks with missing types
> -	depends on BR2_aarch64 || BR2_arm || BR2_armeb || BR2_i386 || \
> -		BR2_mips || BR2_x86_64 || BR2_riscv
> +	depends on BR2_aarch64 || BR2_i386 || BR2_mips || BR2_x86_64 || \
> +		BR2_riscv
>  	# libfdt is only required for DT architectures...
>  	# ...but it's not able to build for static targets
> -	depends on !(BR2_STATIC_LIBS && (BR2_aarch64 || BR2_arm || \
> -		BR2_armeb || BR2_riscv))
> -	select BR2_PACKAGE_DTC if BR2_aarch64 || BR2_arm || BR2_armeb || BR2_riscv
> +	depends on !(BR2_STATIC_LIBS && (BR2_aarch64 || BR2_riscv))
> +	select BR2_PACKAGE_DTC if BR2_aarch64 || BR2_riscv
>  	help
>  	  kvmtool is a lightweight tool for hosting KVM guests.
>  	  As a pure virtualization tool it only supports guests using
> @@ -27,6 +26,6 @@ comment "kvmtool needs a glibc or musl toolchain"
>  
>  comment "kvmtool needs a glibc or musl toolchain w/ dynamic library"
>  	depends on BR2_USE_MMU
> -	depends on BR2_aarch64 || BR2_arm || BR2_armeb
> +	depends on BR2_aarch64
>  	depends on !(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL) || \
>  		BR2_STATIC_LIBS
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
