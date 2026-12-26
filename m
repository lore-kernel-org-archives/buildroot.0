Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441AE606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r0adh7tt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=B/B8pXgW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 179A580892;
	Sat, 26 Dec 2026 20:06:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gm-JuPtCWhIQ; Sat, 26 Dec 2026 20:06:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3CE4180A90
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315592;
	b=KIBSQAvCsOT5pbvHAEKDkl4MGxF1/2fvPGaWzv0VhYUO/mal3PWf9zCi8mpAdTrrxjEY
	 rYYf3Vg73o2kBSWlP21U3hiXMxo1AbxFGN21qCSqpyHef8z/p+kXVOQjSq+kisZ7BcbmU
	 lb6equXowEfLCJ9/Zps9z2TmPHaFZJ0qxpwFTKxhmZZTudRKhGewLd0aMk6xZ6tDKbByg
	 i3GB7WcDp33wTXjLfsM8x9WmKQY6SG+wba7OKnRVLPRMCI7gxfiA81M+wMJLWMJfgsmMC
	 VX/zLo5XGKwLlfYyNm8CUN8jK3nf7JptAzVGMGo3QnQi6w85tNtp7G+kLzLpO9ZWYHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315592;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=mzVnaMIEAMbnwm7biswGlGN8O8gn3OiWJiakF2BKwL4=;
	b=SJT0/OoBAXdnuuNqcySa58nlWgtRp2vhL4YsAJApoxFStCkCVjXfDyGX46mqdMxlWAwe
	 EiR9KsotnaaWcO9PvqheBoirZTp3gw7+tg0f68aGh2264z9bht6AyzKP4ycYM4XXSSAUU
	 fhooVAwH6F3ZL4AHqPMUF34AR9OG9LOt4zUVWfASe5Gg57RNQBtYs+0jyLyZ2FmWsR35l
	 HJVwk0uLN4MSVrRb9WfwD3KRgm1gE5djwOfuuhfgqKN+YwwDv7kXCt3t1+3zwVXquBKmI
	 uUM7ut0Ex76UA+22RBnNMgVnzSagReWDAWD5wgbg7i3A79Abx5e7+wCaWdvesnVmdNg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="B/B8pXgW";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315592;
	bh=mzVnaMIEAMbnwm7biswGlGN8O8gn3OiWJiakF2BKwL4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r0adh7ttu9S1AIW4wCFY1mNsJSZ/lZzrtjPrOWMiSV0RG2DkZyG2BHLSMlzFg3X3/
	 ENmnCEqKOuwD5i7bHsj6HDjNb/kZXu1jO2Jbq/aKF6r7DdVI0gIqtktbZsk0DC8KQ2
	 S68Yhmrc4qpr2HwV4jUXGlU3X60mZY8OcPTYxCFT1Cv1boCcsLLzbR+lp1VeH4qDSH
	 pKUgUD+3XyPkDzzELLwClZPEdaeXtJzh3KhT6uXFpny/NxCv2TtXMhRsJKvezbobBZ
	 IzW4rbWdGXpmjtLZ86tDk87+T+KhFduHoZBuCi2s20iud24+HnunjBpU9e60Wyvh0Z
	 0AarN2RmyRhqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CE4180A90;
	Sat, 26 Dec 2026 20:06:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A3A5D1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4CEC480892
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XS3feVAueKFw for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:06:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3F7FD80A90
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=B/B8pXgW
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3F7FD80A90
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:23 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY1zx9uwJct6mhY1zxJEpF; Sat, 26 Dec 2026 21:06:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315579; bh=rP3DUnOCrri/wkabaj1nyWkkNAVFDPxNb8qNBjxzRKY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=B/B8pXgW65n+BAetQHSuScbgZNPFY7tI/sZrs5ksgGFFKrDA8ElYN3/bV3OVUJXHk
 kwHcx8/XA+gzyvZRWorflliRG0VI6aXToklFGyxEq2p5rkc/ylg5z/fnDSzU+QU02P
 OoHLjAnIcKnfEAG3wYWDnZOsXaBoCpj+IrYaD4z/bOK6zB9ckE4UaPl6LZgvGUH3xG
 8hlEYU4cgrYUzNXTAhmUNsEenUv00WdQyd/TamxI8qPDWbYeDA1QTe2D3imco6Nn4m
 A1scqAy/LJApl+0Fd5FB61LCAHjDgrcxGuQeWRD+aLb0MdUCttTIZ1SWhXudtcD7+l
 xwUTqnei3iFjA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261107163414.560896-11-angelo.compagnucci@gmail.com>
References: <20230903163509.614740-1-ricardo.martincoski@gmail.com>
 <20261107163414.560896-1-angelo.compagnucci@gmail.com>
 <20261107163414.560896-11-angelo.compagnucci@gmail.com>
Message-ID: <179831557982.1338684.6773068329866845630@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:06:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMLOb4ebzIkd1BumTViH+D+OUZ3ZuJCvxseNMqTr/MAFjgtpqAEKOStDVxdp59qdXjDGky6w5E3v0azXvWgHGbi9Ng5em2Ad2oYDVcYu0usbeQl1VcNg
 07Ic7GNt353eA2Y9IIv5672Aw2xvyxssG9MTto2016PyE7K5whJ3DhQmUXAJjGmoA19SrGd03kAIxRbSRuOWjn4U/cDJyJiUgZ2zQelCat8FXoTsxzHAdx7f
 Gwee8s0f+os9dqp73esYS+bFNliv3Zw+GfQJT6vmL+lo7afmewx4y0YyFiy+T2Mg
Subject: Re: [Buildroot] [PATCH v4 10/15] package/mesa3d: drop the unused
 host Vulkan drivers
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> -HOST_MESA3D_VULKAN_DRIVERS-$(BR2_PACKAGE_MESA3D_VULKAN_DRIVER_PANFROST) += panfrost

I checked the expanded Meson options with Panfrost enabled. The host
still gets -Dtools=panfrost and an empty Vulkan driver list. The target
still gets -Dvulkan-drivers=panfrost. Only the unused variable
disappears.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
