Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4571F606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gULBfx8q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 161E34050A;
	Mon, 28 Dec 2026 10:39:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fGEdlt0V-NXf; Mon, 28 Dec 2026 10:39:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2DE4840522
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798454343;
	b=h/E9TsLrEFe3UsodZ+48CZx4ApPLKpY3w8M6c521WkeQWx8Hg5MWK9srZcQnbFrfSKSp
	 VRdzmRewmgZ5bA/jSZ+ryNxtSUtBPgw/DAoM+NtwUF4+X75t2kxSri7HzlSZ33AJLL0Sd
	 CsbVs0J49jap9HcgYBWC1OOGPC/xG9F1QqG4eQNEbYQePU28VTsb9fSwrITGB8KDvEKDL
	 KjcGwSbgAxbNFXPmHvNpl6U452f3DYcMuWjLJJiGc6zFOIQ7oKrLGQxNo4nj6HZjQfUhS
	 rlQxYMSlRW2QM2tSPdh18YLiG/sMkKDWaQYBakQEvhnuYFM//RPp7shjtuKFLk3geiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798454343;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=TUB+0x/uRIgX2Hew3K2n8iK/ejy7AlMXDY2S95b32es=;
	b=qiCdymBJcY3/V0nhXLbEB6HCTGO9CLHInRdr4sxodFZWI4Aq5PVJFYF+fYaENTjFsUN8
	 mm5Tr+sA+6W3ounym/zcCVRpYO3QQgShGoOQr9IZH0alnlNUrJ9XR309e13cZkOAReaUc
	 ikICjzYKgnsT3jIzYOP867Oluljne+1APD+nsQuXQewvINB7G7HMIwKkH5AvdC/DuYTKl
	 +dnAZqjPwwkC+fW4Izbun+BAjdXIpGWcVNFY8gPoWiSafMyRA7nBYAm8i2cwJqpbV6Pcl
	 K/ICaRfOYyYQKMf4OguekuWqaeWncjVPwm/ueT/ypM32vXLafwbF1H5CAtrxnOJgVJA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798454343;
	bh=TUB+0x/uRIgX2Hew3K2n8iK/ejy7AlMXDY2S95b32es=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gULBfx8q0L2eNuQo4HwOAaV+qsoIyR141pjn0d3gP7wT7vUnyFOpjieCNGA59e1ID
	 5TsEMGVtfPrUvKrDXE9/PX51sbcQOn08MXoh3XjtUL+3lZSLUVmKVuvtDVUccip7bS
	 KQZe85PVH0NU3s9tyYJW+MoKocf5+3uU0dkkh/kskmWdAex/eLXJB1mhV2a8hq6G2+
	 JmyWGrQ4jidQP8lMqg6dak4mg+sEeMXXUzn4iitocIYdXwu0GNrcAqFy5Ocwjs2Md8
	 ZQQlsRnS3vFbL14KkY+b5JDqzWrtMjx4obH+dnQbHKK03zjXp4GekYZYPLUV20kSlX
	 R5P/dy4ztJI3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DE4840522;
	Mon, 28 Dec 2026 10:39:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7164B43
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:39:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 57773605E5
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:39:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5qUbw9a3OKr6 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:39:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 53EBA605D1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 53EBA605D1
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:38:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 551511A1C77
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:38:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 24A1D60776;
 Mon, 28 Dec 2026 10:38:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 335EF11550051; Mon, 28 Dec 2026 11:38:57 +0100 (CET)
Date: Mon, 28 Dec 2026 11:38:55 +0100
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org
Message-ID: <azI8GY_Py-esAhsK@windsurf>
References: <20261210124318.263054-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210124318.263054-1-fiona.klute@gmx.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/uboot-tools: run U-Boot
 scripts/get_default_envs.sh in build dir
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

On Thu, Dec 10, 2026 at 01:43:18PM +0100, Fiona Klute via buildroot wrote:
> From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
> 
> get_default_envs.sh writes a temporary file copy_common.o (name set in
> ENV_OBJ_FILE_COPY within the script) within its working
> directory. That working directory was the Buildroot source directory,
> which should not need to be writable when doing an out-of-tree build
> (with O=<dir>), and would fail with a sandbox that made it read-only.
> 
> Change to the package build directory before running
> get_default_envs.sh to fix the problem.
> 
> Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>

It would probably make sense for the script itself to use mktemp to
really use a temporary file location, but oh well, no big deal, so
applied to master. Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
