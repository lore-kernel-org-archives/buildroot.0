Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303D4606A697
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DvsrTQU4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EFF3D406C9;
	Fri,  1 Jan 2027 18:16:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0dZNppFjzLyW; Fri,  1 Jan 2027 18:16:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2F97C406E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827384;
	b=FoBI59av62U68KKe6gYNCknHRDVpBfytbkPZrwPYfyE0lCt24m32Vefkx0yeozyO2FE0
	 pcDrs473/jobYS7TiWZUe189KJ216tW9aICMUhcAV+gNOZX5FUdedAiUNV3w0eG5qDqjx
	 ZaZoWE7BAL4lpgqFgaIJoGbSn4IQhFQCtG0W/9AXuJOLeWLz/kZJxCdsIOde9A+9chACJ
	 rfrkl/uVjg9F92PoTP6+jFgZAgUPcPg061f6g1b8Z9cv+DC94sMV+jY+X8ZZGwMuaosx4
	 vkC/TbvjnDwkmcxdg/YpypEEWAd5YCb4ZlIfeu2ysyH1bO47LJyuHyd98Zu1nSMCLlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827384;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xOLhtZau2K+T/AUKlfuSQIFMNlJLu1jsK2CkLtjCZOY=;
	b=p41LM2l9Cx06GcIH96ik9kuwNot4A/VQi6cz6mhoXc3UAdYnn0H93CXEyt1tfRxNr6rm
	 ZNY5MWxMC4tXWZWzJDmVAOemxcOkzGEvPzzP+eqoungs+Zvb4JfiYvgCh+Rg+TDzH/tIM
	 0Mgw0ruDnMRh+rRoDr+XEIBdpNc//AwCi9KQZGvu/y82tFLD8zf+0r++Ye5OQlE4lDX09
	 jidMXTcInL/U3IMXe8VmBX1FnFFP7hrr8janernPbocUoGYSmhREg3NYmh3krNLYBkKs8
	 irOzwJyxlkADxJ23rkQSn+cXdOCUh2VtV8pZ2AJDC5EUVbq9ANt+04m4FPOOhTJ1mfQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798827384;
	bh=xOLhtZau2K+T/AUKlfuSQIFMNlJLu1jsK2CkLtjCZOY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DvsrTQU4OTxusBaLiXRPve4fIqnVeJOQ6I5+HKdc8OuYdM8RNfAeTf0J25N6hisOa
	 ITcGwlg0U1YxvKGX1kAs/Oad4CMfG+YHDRxUTqXO54e97TNE6dXHmV21aFbFrKL/kG
	 WKVGhi/oN3rP4Pn7X0h76Kmctq6zcxifbAgTM+BwRIUKMutwCB06AWi7HssovA9oDh
	 l0uJ2D1EddusjNU5pMPRNiG2rRb6WsP4/gTwrbmMTdPpen0A+cbmrsRuzN9ajEBCSv
	 bCrmTXT0lryDLMnNcQltqPUUbSKorv5j1WEJXjUq11YQpl8YzVVH+FyZg7w/s+TPSz
	 UPpfKdRpSjDZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F97C406E1;
	Fri,  1 Jan 2027 18:16:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DF854106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:16:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C539680C17
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:16:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id znwZn5ORZSyB for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:16:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D897F804EB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D897F804EB
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:16:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 99CB34E4052B;
 Fri,  1 Jan 2027 18:16:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6919D608D0;
 Fri,  1 Jan 2027 18:16:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E9DAD11550051; Fri, 01 Jan 2027 19:16:17 +0100 (CET)
Date: Fri, 1 Jan 2027 19:16:16 +0100
To: Julien Olivain <ju.o@free.fr>
Cc: buildroot@buildroot.org, Dick Olsson <hi@senzilla.io>
Message-ID: <azftZnX8FUsNH4bO@windsurf>
References: <20261231174607.2215614-1-ju.o@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231174607.2215614-1-ju.o@free.fr>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/6] boot/arm-trusted-firmware: security
 bump lts-v2.8 to v2.8.53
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

On Thu, Dec 31, 2026 at 06:45:53PM +0100, Julien Olivain via buildroot wrote:
> This commit rebases patch 0001 on this new version and removes the
> patch 0002, fixed in upstream commit
> bab6976e68678ca45e538448ee4929c31c2329e6 (included since v2.8.44).
> 
> This commit also updates the license.rst hash, after a minor
> file update (resync with upstream LLVM compiler-rt) in TF-A
> commit 3634a8956aa4d68078cf1a484e6be308d4812eae.
> 
> In TF-A upstream repository, the "contrib/dtc/" directory content
> was replaced by a git submodule in commit
> 09f8e6fc55279df7bb10812071a2bd3e7eb39ee5
> first included in version lts-v2.8.52 for the lts-2.8 branch.
> For that reason, BR2_TARGET_ARM_TRUSTED_FIRMWARE_LATEST_LTS_2_8_VERSION
> now needs to select BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES.
> 
> This update from lts-v2.8.20 to lts-v2.8.53 includes workarounds and
> mitigations for hardware CVEs:
> - CVE-2024-5660
> - CVE-2024-7881
> - CVE-2025-0647
> - CVE-2025-10263
> 
> Note 1: the mentioned security issues are present in hardware
> components, and not in this TF-A software component. This new
> TF-A version contains the software mitigations recommended in
> the security bulletin from the vendor. The complete fix would be to
> upgrade the CPU hardware to an unaffected version (when available).
> 
> Note 2: the impacted CPUs are mostly high-end products targeting
> high performance systems (e.g. Cortex X925, Neoverse V3, ...).
> Those systems are less likely to use an OS image generated with
> Buildroot. This bump is marked as "security" because it contains
> security mitigations, but it is relevant to security only if a
> target system includes one of the affected CPUs.
> 
> Signed-off-by: Julien Olivain <ju.o@free.fr>

Entire series applied to master, thanks!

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
