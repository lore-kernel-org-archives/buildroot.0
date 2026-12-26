Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3C3606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q8UfRK35
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B25A640573;
	Sat, 26 Dec 2026 21:44:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7ZH0ZnOb1rVq; Sat, 26 Dec 2026 21:44:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C3E154057A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798321471;
	b=MTDbYb6j83rfDYZU9WMn7LJGqNoLcsaSgf+mYSgNQfXrx499HT8moz595KICjrTtDZDJ
	 4J0eV1hBAWegbykyBunMKEE7xAQOZdyJ9w6dUpMoOe/skkWj2ojp5oZjzJUYI/y9if8y3
	 aYNFBGA4pTmgtw/W6729AzHou/SOkrmNstuVwIhVksUgWyWmAIzOyhJA+xsYfphGvZFcJ
	 LVoubWV0TOTMY3nc53YLOGCuH4CJ2mgsyDARiOPShHqjqaVf0ARsot0+O8v9zWNG4+Nub
	 nP/NCWQFMS8Rn1LTHmhZG/AJcetpPTlKwbYKNMUoc74kPfApgW5nl9AtnLLv4yy3+pw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798321471;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YsfuOvW7YEB3vBtyC9O+Ps3XgV5vzKpKBkze6gEg8Hw=;
	b=DhZq0HR5URofQQuVL/JG9aNK7+Ut5VkJc69FX29q7CvdGNhQXEHo6reH6uo/Pf5P0MAW
	 kaLCR7jTaNIGmQowBbNtN8uzb48OoqiAeo+/sdfLbS6LViul/oBHfUOHbNDroDqVJU2Lr
	 LFCeOrhNzKGtEKBlkgBPNrcOEKTs/lhSCB5mQWs/HS4E2oqd/b+Ch51drkPYowzUNTqFI
	 95gAtjwhhfuISQgYHCK7/j4Ml4EC2k6f5bk/52bfZrAjSVLisGG6uiKY0AfcVIn0ozLhe
	 JqTu1Y2kBPC6+BVNE8rwUE5rDGB9cD8RxNJpY+oYmMkKjNs/7CkWQIiZIOFZM00gO2g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798321471;
	bh=YsfuOvW7YEB3vBtyC9O+Ps3XgV5vzKpKBkze6gEg8Hw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=q8UfRK35VmPjv5YmjXXkJFiF+y5JcE1pmo3gldFLB/nn9UOYOLIq6IIOT/CZKTKJ1
	 Bs8L0VpQQ+aK0CiocwZNUUqVv8wB1WuNj3O0RpWocw0xHvOOVu9lrKFzkRbsB1OnPg
	 s7YQ4iGPy4IeAkbTiKg2rD9sa4lAwU8GBwdSXUEtRVUjn5xcxpAkK6+5Nupd1jEZRs
	 6I66lK98vcs9kjbRzIrkLI1fu1Obxm+JaPhQJM1R96nJ/Pot52mqT91CYucP+wiJy6
	 cikKkg1W56deHeW5MpbIkRW7RGK8r8ST98WuHnesgSsy6DMkAVHhSC3AUYFy/06yFu
	 6ht01sUKHGvKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C3E154057A;
	Sat, 26 Dec 2026 21:44:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BD5D643
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:44:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BAC02605F9
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:44:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hqRxq6637oCH for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:44:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CBD5F605F7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CBD5F605F7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:44:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 2CDFC4E41AD5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:44:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D7B27608A6;
 Sat, 26 Dec 2026 21:44:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 011B611550051; Sat, 26 Dec 2026 22:44:25 +0100 (CET)
Date: Sat, 26 Dec 2026 22:44:25 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azA1NVtKAOElxjgu@windsurf>
References: <20261029072844.511701-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261029072844.511701-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/valgrind: fix build on mips64 n32
 for non-R2 CPUs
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Oct 29, 2026 at 08:28:44AM +0100, Yegor Yefremov via buildroot wrote:
> When Valgrind's configure detects the MIPS64 n32 ABI, it
> unconditionally sets FLAG_M64 to "-march=mips64r2 -mabi=n32" and
> prepends it to the compiler flags. Buildroot appends
> -march=$(GCC_TARGET_ARCH) to CFLAGS to build Valgrind for the right
> ISA, so for any CPU other than mips64r2 (here mips64), GCC is given two
> conflicting ISAs and the build fails:
> 
>   mips64el-linux-gcc ... -march=mips64r2 -mabi=n32 ... -march=mips64 -c -o priv/libvex_mips64_linux_a-main_globals.o priv/main_globals.c
>   cc1: error: '-mips64r2' conflicts with the other architecture options, which specify a mips64 processor
> 
> The same failure was reported for n64 in
> https://bugs.kde.org/show_bug.cgi?id=400975 and fixed upstream in
> Valgrind 3.15.0 by commit e61d13087 ("mips: if revision is specified,
> use it for compilation"), which makes configure skip its own -march
> when CFLAGS already contains one. That fix only covered o32 and n64,
> though, and the n32 code paths still hardcode -march=mips64r2.
> 
> Add a patch doing the same for n32, so only -mabi=n32 is added and
> Buildroot's -march is used. As the patch touches configure.ac,
> autoreconf the package.
> 
> This issue has been present since commit 1172a68ae888 ("valgrind: bump
> version to 3.14.0"), which brought in Valgrind's n32 support with the
> hardcoded -march=mips64r2, conflicting with the -march added by commit
> 4fc3a6fd7472 ("valgrind: build for the right MIPS ISA revision level").
> It therefore affects 2018.11 and later, including all current
> maintenance branches (2025.02.x and later).
> 
> Fixes:
> https://autobuild.buildroot.org/results/c562eef960c049f1523ed1c6a30c0d5eacf905ea
> 
> Fixes: 1172a68ae88849834dcb1b6adddc06c836aa7109 ("valgrind: bump version to 3.14.0")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
