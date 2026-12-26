Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886AD606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UXcV8cze
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68340810C2;
	Sat, 26 Dec 2026 14:08:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nfoVVYi3eW1L; Sat, 26 Dec 2026 14:08:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 794068101C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294093;
	b=AU5RH98pKvgGCX1aht3s0j0FoWdzHLbc3+7aYaqhRHhIg+u2qnxxC0FNNLX6R5/K/Hwg
	 fS94NlceR+jvt7l/6KDrf5EOV/6ylsMrhgnzfs8yCU5FS2VOmv/vbNMHZNhC+FZuTf99W
	 iKow8HVL8yp276dD1vPdS4PB4sitRKgtkLWt7Tleg2cFECChvUwatBogc+hF9l/4miLxs
	 ir99xng49q675qhNZmzH+/V95nwbragiNhb5zDY9ROHPF8N6AtW6TExai297i15fC6MXJ
	 lCGTzRFciyb7yJ5g4exYMhc7CkJ7TpvhldCafWH3MUaiHSU+XhXF7v16zC3apX1ryzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294093;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0jDtIjZblsFBtK19Qy/fAACGFpyyjXxBj+0jiN92tvE=;
	b=Z7mB87BRwj8KpHxGjgHa2UvtyVW8cSd/+HXzATayBEBkqRl3/SkdtCgA0Z7/FhCISF51
	 iEDN12PXtydML4LtKVqS4Oa+rWfhXnlM+Wbxgo97Gu64G18EoEsUVSZ0TleBhjLGw0ZGl
	 xteQYAIYzF//vddT1R5gy9In0I1GUKu0hurf/NaSiX0Mlq+HW5dxqNAMcNuGJTjgw4AGj
	 30a+oRK92RPNQo11BHIo9JKuXrCQicSCFoZpSFC5ZM97ARcigmIX2QQOFpQteA3tGoLvr
	 ou9/Ddj6BTERSQ/thirAa2vS5qHSJuQlPXBWgzrJI9Wss7atRs8erOp41EdpnV57/qQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294093;
	bh=0jDtIjZblsFBtK19Qy/fAACGFpyyjXxBj+0jiN92tvE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UXcV8czewpi/q1dsJ1yH4zr3NhXBDWxh5eZ4evznFBEgEPXKmbMQUCHxKwmmmkbJ3
	 WCA72P68SGiVPJpsJHllV0LdBvUzAVLOWfcpBTB6ocUTLlr7FuJ9E79shTwgTVxQbm
	 gYgcLsj002HkxPphNB1a56iGI72SR+3JYmNxLFmUTXLYPCRi1PzZZjeLbtH3/T0Imu
	 IXnZETXwPm+DlyNttPTsL6lVT5+CKgBgNOz/boL1yhz4OOnb0Fkd797rbbYxV1DyAu
	 8uQO1L3QCKb52Bkz4sLo5Xr8xgtWPOzYK9pfeyTgVEOchQKxaM3u7rBjSeg6ACfkde
	 SDHo3xIDseSMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 794068101C;
	Sat, 26 Dec 2026 14:08:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A9951A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:08:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F085A810C0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:08:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9hiBpSUGmEVH for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:08:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6B9C380E1C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6B9C380E1C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:08:10 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 62FEBC0D63E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:08:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 64F3F608A6;
 Sat, 26 Dec 2026 14:08:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 649E511550051; Sat, 26 Dec 2026 15:08:07 +0100 (CET)
Date: Sat, 26 Dec 2026 15:08:07 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay_KB6BUGzOTRz4i@windsurf>
References: <20261211111902.856790-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211111902.856790-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/ndisc6: fix download URL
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

On Fri, Dec 11, 2026 at 12:19:01PM +0100, Yegor Yefremov via buildroot wrote:
> When releasing 1.0.9 on 2026-10-04, upstream moved older releases to
> an archive/ subdirectory, so downloading 1.0.7 now fails:
> 
> HTTP ERROR response 410 Gone [https://www.remlab.net/files/ndisc6/ndisc6-1.0.7.tar.bz2]
> 
> Point NDISC6_SITE to the archive directory. The tarball is unchanged
> (same sha256), so no hash update is needed. While at it, switch to
> https, as http redirects there anyway.
> 
> This is not caused by a Buildroot commit, but all maintained branches
> (2025.02.x up to 2026.11.x) use the same URL and are affected.
> 
> Fixes:
> https://autobuild.buildroot.org/results/3a206b9132ad14fbab290a1c8d96772cbaba748a
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

I've applied both, but could you contact upstream to tell them to not
move files around? Or at least, populate the /archive/ folder directly
with their latest tarball?

Indeed, the issue you fixed in PATCH 1/2 will re-appear again once
1.0.9 is no longer their latest release.

Thanks a lot!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
