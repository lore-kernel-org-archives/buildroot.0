Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DAB606A680
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PETWWJo6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jTkxjypu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E9F58411CF;
	Sat, 19 Dec 2026 10:26:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4KVVZ2ZvjdXh; Sat, 19 Dec 2026 10:26:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1572340CC9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676006;
	b=PvxB3B2YyuTnXeXQJLxsGthLMXPGpxW1LHqk3ydjj+Juoei51tzJG4v3kZPcy0TVYxmn
	 UzfJyVBJgTMcPo1BuY1xceSuXnxQxLvbza805Uxqa1ciBajk/Fby1SjoZnJdfKgp1WCpI
	 fSCNuncy9lc226l7fB0lvj4Ir/0y265yzKSW+QxrBK5df/BXU9dGRohb82+hwkTJkuSIZ
	 jFMUBWoQkX15pu5OoSKlfmUi4L0Xm261CL/ZIYBhogp+zkZVdPl2xFOgpI6N9VYMXf03A
	 n65J95fDVBVDx9+yNc9eOPhlhflPRTvr/cddRcH6IcDxDHI+/S9pFSkf+0Z6F7xKO3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Sqj1Lo2wjmXpvVp+RcjNGRiPglSreob2tcmdjXjOFxk=;
	b=G1EINL/wJQc5KCtPmzkGzANI4s0CiEYk62xcGSaibpB0nOYFyVRzgZ8ddWVWiIf4lyIX
	 UvkgAvVcIUHEar4bcGie6JKnZoQiihHhHRF9v9X9s/s/XR/kKGPzC6I8ZN1JY+JSu27ML
	 6ApH9AyhTUaRLSBt7W3ZHLNP1MuiPd9tmydwvFefX0aq6jxjn+sjNCSPrJyqZeoS39epY
	 8XUu8EpwykEF/4d7XJTwjcjQdcRKiPHmC6TMdeFtxn9V9JfQ5Ff5UdZB1I2E7NGGVs0Yg
	 A7p6Jhafhg5Vqe0NTSJsL9fUgwA1SNfm22SNM9jB3ipjkbmnqZaKjngvVfkCrxYHzvQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676006;
	bh=Sqj1Lo2wjmXpvVp+RcjNGRiPglSreob2tcmdjXjOFxk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PETWWJo6+jD2R0H9CRFWpeksQDFMge3VknbJyXg2tT/EZN+y3w14jZYKwQMpQ/MJa
	 2QLt4zEmGk2XLd7VfI3yfh01jIagurWfnzlQpdrOGfrJ0Ne42vhNCtMlqXLSFhc9Xz
	 qkoitgZAS7K8AJ9B9FiieM2VK1iDnAiivrJ9IUkSD/QlR8Pbg+aeMeIz5yp0U0BzBd
	 +f1no7xLN0qqwfoF+bLpUWXVh476X4jTkURXEgEOMVl1EoMQY/IExgMHe9GIrYsxox
	 SHSzX4VwcJxZTG+Lsqf9iTRXT+BBpANlUOjFeJxbSLJ0DQd4+9b9t2jngwIHLugMiO
	 rgXmtJKYrhYxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1572340CC9;
	Sat, 19 Dec 2026 10:26:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EE7F61A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D471881E4A
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id omnolL3wU8Vg for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:26:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CFC3981E72
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jTkxjypu
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CFC3981E72
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:41 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ereBxKqjp6VShereBxLNml; Sat, 19 Dec 2026 11:26:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797675999; bh=4szUONPTRjXApVvGAuec//91JVAcPvMCoLJIVy/b7v4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jTkxjypuqAHbyMf+9QJel8VW8+HrXfAeewIWBegX1vffi9UCFY16V32g2cfFkwVZo
 YrB/CKDUoVu7J5TR96YtqYP1pcFcy3ger2CU7GBBs83mACjk5cQKSEBitU9EBbFFtT
 RA7ZpUBwQ/xen2D7/M60DO5zrDpv4qytfbqdqrK0QZBVmybKa558KiBbr5cOyUvSoh
 GVrJaFT68B/pao025QbB2LD1ykHNvKxb1UctipMvfuqDgdBZqLp7Ah2fWFA1h9wNNp
 6U0QTRJfviCO9LL337lwSimuVpJDzxcm2hrVJLx8j1pwr58gyzzAXMmtShjYz4L5i7
 D/wnbJNpn36kg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Lance Fredrickson <lancethepants@gmail.com>
Cc: buildroot@buildroot.org, Dick Olsson <hi@senzilla.io>,
 Sergey Matyukevich <geomatsi@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sat, 19 Dec 2026 11:26:39 +0100
Message-ID: <20261219102639.365913-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260128054100.3981396-1-lancethepants@gmail.com>
References: <20260128054100.3981396-1-lancethepants@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHDvAMdtUJcH+oHWPZAh3blICtkBShMIlUx3qL/mikCdkcOk0l35AWDvLBIUKaWT0/xwhQhupoRa3LfokRCY5t4OY7AilVs9SmU8q/+bELGrS9y07PTO
 64gDpNmI6vQY97c1XJT9J8mj0uvoV9UX4P3PF4VfbafowEXxHgMkaA9NwxAm8Gmaa7tCvFuR+e/HUbPAq1uKZCQ+NpyIdvhBgVWZHdpm+L0Vg9/ArppFuwTS
 8XvW0+40n1Eb40d3TjRqRDxMZnJWm/sBnK8ydit6Jtdvsh8O7xchie9yyhGydppDje4YLgFneqOw0JXsGAjskkP3c1j1hF8VmZ3kJEMtxuyBai5SugBmofJC
 ks5wVYM25RWwH+ksNfKz2y+lGKh6dw==
Subject: Re: [Buildroot] [PATCH] boot/arm-trusted-firmware: add option to
 depend on host-uboot-tools for mkimage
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lance,

On 28/01/2026, Lance Fredrickson wrote:
> Some ATF platform builds (e.g. Mediatek) require mkimage to produce
> bl2.img. Add a NEEDS_UBOOT_MKIMAGE config option similar to NEEDS_DTC.

the patch still applies on current master (7f6f6680ee), passes
check-package and follows what is done for NEEDS_DTC, so it looks good
to me. host-uboot-tools installs mkimage in $(HOST_DIR)/bin, which is
in the PATH through TARGET_MAKE_ENV in ARM_TRUSTED_FIRMWARE_MAKE_ENV,
so ATF finds it.

> +config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NEEDS_UBOOT_MKIMAGE
> +	bool "Needs mkimage"
> +	select BR2_PACKAGE_HOST_UBOOT_TOOLS

Only nits here:

 - I would name it ..._NEEDS_MKIMAGE, or keep the name but make the
   prompt "Needs mkimage (host-uboot-tools)", the option name and the
   prompt don't match now
 - the author in the From: line of the mail is "lancethepants" while
   the SoB is "Lance Fredrickson", please fix your git user.name so
   that they match
 - there is no in-tree user: it would be nice to have a defconfig (or
   at least to name the board and ATF tree/version you tested, e.g.
   the mtk-atf fork for mt7622/mt798x) in the commit log.

I have not build tested it against a Mediatek ATF tree. With the
prompt fixed:

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
