Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8063C606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bF2WuDh+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58E6E80AD0;
	Mon, 28 Dec 2026 16:26:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KIiS1KSHYR_w; Mon, 28 Dec 2026 16:26:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6CA4880AA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798475164;
	b=EbM5Nr8kjr6gfwnbbRAG/sFwAYPVYKFVF3DXWy7xv0lMUArUvhQU1h9+lwiDQoTHbNU0
	 4HtPWPnfKmSjfVxmsDOIYOldvJgdIPOqQInYkKrHAQscERWase4GV0dFHFYP9mdCWnNEV
	 9zbU29c/q3P8fALC7QxM8oZGsCdEI1p9M439s0ryvUWdW69iDLtMTOBuK0coOpsEllZQR
	 q9J0Lt82bcsVFOOXZgfqwRlym+M0oI3OraAXM57Jula0/sJG3KuKQpg2Uy9/R9oVSjFTA
	 txHvW0num3rSufx1KJVH1ZKz8U7P77reB0qIeFIM2VumGQbsp1iEl2uQ8+yNSdLAv1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798475164;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=A5nYQMEBx5JuBiBrGnhcmSKTf3qN4GS+1p4GmsSlbQk=;
	b=IbOD1MdxJQ6dPC/aEhUN4FF7tU3p/BUr9VRx9vnGdReJ4rStx8dqhHJWlcqYcA0PdGJw
	 M9hPD0o8CagQvh2At+gcmDAl1uEU122FFy35b8cI9tH1zSraEiUAX26AJ9YjfIKwLB6vl
	 pjparHl2+UGm+j/LUMqQ6mZaIV6bpEELDf2T0Yk9CcOsp9gZB18SYuRynXVoCaRFOPP58
	 r0sX2kj9H9LVw/HvWFv+2N2SChL5JYJUovNu7NAaIm/irywzTyD4BDc3ymmJxx+AiJ8nx
	 uhFDmiP/MizapHPPCislwq6Yccfi4bpCM8wgsFI6maMndWz6JecYhTfThmWrDSZv/jg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798475164;
	bh=A5nYQMEBx5JuBiBrGnhcmSKTf3qN4GS+1p4GmsSlbQk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bF2WuDh+OmtJWOGffQSjP9b4oI8iyeYcropgcA6x66T1oErQW+Im7oRd+Us9Gw+Bl
	 T/F4qiUcBAbjp38V3rIq/Hsn0B639N36InvtpmdnNHBJ1jVcPHyMnx6icgp/Xa12Eh
	 EDBHxswixJLra2NsNHAL94kv3eNp233Xkb3oYO0hUCvyBMFVIgtH/+9F4gwofY4uV4
	 fh3OVeOX4tXPqfyXAaZEb1lBgzPxm4XhRMaBERXZzGdaHkFojN6KbpzBTl4mYbU2vY
	 IK+J2ViX1yy4JPrfepMrKAXUyp72GzdX6KB40XZd3By+i0igSbQLljTrQdx3msbgGm
	 v3ylMik9iKHxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6CA4880AA6;
	Mon, 28 Dec 2026 16:26:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 76FE82FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:26:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 74958405F1
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:26:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HuG95VlLlK3i for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:26:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A05D8402A5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A05D8402A5
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:26:01 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3AF704E41B05;
 Mon, 28 Dec 2026 16:26:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0A07F60776;
 Mon, 28 Dec 2026 16:26:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9949C11550051; Mon, 28 Dec 2026 17:25:58 +0100 (CET)
Date: Mon, 28 Dec 2026 17:25:52 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Luca Ceresoli <luca.ceresoli@bootlin.com>
Message-ID: <azKNjYb6BTAuziYH@windsurf>
References: <20261228170951.1736492-05-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228170951.1736492-05-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/rtl8188eu: bump to version
 2026-12-28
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

On Mon, Dec 28, 2026 at 05:10:08PM +0100, Giulio Benetti wrote:
> This version fixes the build with Linux 7.4, which removed ndo_do_ioctl
> from struct net_device_ops and changed the cfg80211 key ops to take an
> enum nl80211_key_type instead of bool pairwise:
> 
> os_intfs.c:1090:30: error: 'const struct net_device_ops' has no member named 'ndo_do_ioctl'; did you mean 'ndo_eth_ioctl'?
> 
> Fixes: b13b064aaa1d ("linux: bump latest version to 7.4")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
