Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31982606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 10:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bUR/I2Yb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E7AC2606D0;
	Wed, 30 Dec 2026 10:23:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jrrl36UYgk9S; Wed, 30 Dec 2026 10:23:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 544A960687
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798626223;
	b=Me/esAKs1dC36phCaza0XNuhInNxQ+OmczGCD00soewJv5G3uxBBFEC8EWSZZ70wXe/h
	 olLxl8g1IoG8fGnuWdLRB9PyaML+bDZCRsW2Ww9QJN5uwHdodH8YUGqIxhDP759D03wcb
	 QeP+cvP64xdfHlVcO3ZeMXZUgkLomwkANDFED9WER0gLfyYziydk/7dV7q67xrXasHaJT
	 xiOdxKNDXIA/1xsT1SIBDnKvX2dCzfO69Xc8xjR8jHNXmTiEZTgAr4bfnAjngbUVY1xnN
	 ENagEhmxDvOLHs1S+DcXkiRYoy1QApVS2d75FUWBmMOmuKNBNBlM/BSn1avi+bdOKTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798626223;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=IxZX+onfX9xPPttg2xnDH1rezdhDIBMwp2Ld/zJhqqE=;
	b=AEn1SLIEqwMaBhbCAKn7X8hQfaDNku1rBMdfugK02qX96FOlExgbRFrqeLBInrzszAyc
	 vRt71s8gEjk4zQhv+21SIh1HALLUiZFD3r5+7gUFfC06YkCA3cNXBlghy0TFr34v7SwL0
	 bxtk1MRbnLpPf0oF6JkuKU0j3CddD/hGupjG6QcCDxVDrC8olmEuDrAsMJ6D0BvOY8Bnp
	 9Uqeuiow+WDug8VuQ3bwwWI12Xqo0ffzbfuIiAVHGwLPFJIyztsBOwGTBKovSbC5TUz+M
	 o5EsN3qcnxASmPQmE/y4kUNm5CQkdb0i+IwJHCL9WtjESOQ5RG0uHdiEmq1fwKNPK+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798626223;
	bh=IxZX+onfX9xPPttg2xnDH1rezdhDIBMwp2Ld/zJhqqE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bUR/I2YbKlmV5ZWe9T6ggpw7LjLDFOKYd5zwvWHoq4A+v1GGCbr1Y02BJPP9tvlM9
	 I3njMygsHmMhC77s9DyaB5e74TYZUZ2cZIDUGNxyFwAwIqXz647DUrZB16o+3t59RC
	 bTUNdEfjxK8epWi5R8tVn75ALYo84HkS61569W3Joor4apepJOQv3vni5ye+wOu3KN
	 9HTaA8C3RDLxqa/m4ThSbGPQZ1FlJZxQtAVCCyVwhj2HQg6gh39gkcsFWVQuhLfwXc
	 yIiEbsf8lQBiMf/RSTkyQp5vYbhBYkiiPZtRx9lh3nQhYIejk3auBwF14h+oofyg18
	 jjKYK/6Rl5Oxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 544A960687;
	Wed, 30 Dec 2026 10:23:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 793C83F3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5F60A40500
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ba0-KKD-4cG5 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 10:23:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4215C404C8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4215C404C8
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A48944E41B45
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 71810604C9;
 Wed, 30 Dec 2026 10:23:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C664011550051; Wed, 30 Dec 2026 11:23:36 +0100 (CET)
Date: Wed, 30 Dec 2026 11:23:36 +0100
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azTbpY0RneefxJ3c@windsurf>
References: <20261230065836.1651198-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230065836.1651198-1-jerrysteve1101@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fastfetch: fix build with kernel
 headers older than 6.3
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

On Wed, Dec 30, 2026 at 02:58:32PM +0800, Jun Yan wrote:
> fastfetch uses the pcie_gen and pcie_num_lanes members of struct
> drm_amdgpu_info_device whenever AMDGPU_FAMILY_GC_11_0_0 is defined,
> but those members only exist since Linux 6.3 while the family macro
> exists since Linux 5.19. This causes a build failure with e.g. the 6.1
> kernel headers:
> 
>   src/detection/gpu/gpu_drm.c:119:44: error: 'struct drm_amdgpu_info_device' has no member named 'pcie_gen'
>   src/detection/gpu/gpu_drm.c:120:46: error: 'struct drm_amdgpu_info_device' has no member named 'pcie_num_lanes'
> 
> Add a patch detecting the fields at configure time.
> 
> Fixes: https://autobuild.buildroot.org/results/c31cc81e44ef7ef4b90d07e763f9646a46665125/
> 
> Fixes: 2c25aaddc4 ("package/fastfetch: new package")
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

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
