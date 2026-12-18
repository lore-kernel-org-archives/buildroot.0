Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15E1606A33B
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 10:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RFbsDr3V
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4453E822FB;
	Fri, 18 Dec 2026 10:39:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2iwnrLT332FB; Fri, 18 Dec 2026 10:39:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6C813822D7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797590383;
	b=ZjTmZ5jr4Ecnn6aM5zW1rJcluzpFThnGAaDMr7Iqru2uFnvNhyuLK7YV3oWNQB/XTUGu
	 Wy4O1UFBlPpLh6zENNqBAVfPt+WfpT0Taif/2hS/CTDyjYyLbe/9kSMDWflUSE3LftWyG
	 +/vTxJT3RldCehkQ8qWDYQgrUZkphcRGAmMeQVpuG0X7RcCxF5FJESoqR+uMygi9K0s61
	 3u9ulzvSH2CaPszo+rM5rL6h+PicwB0H5S+45U/0AvFJOqu6ByQiq5doojIQxM7oOFoGm
	 BHIy6dcKI8cuSS03ED5COxrbpk6oc8L6pc7fuE7OF1np1kz5eEBPJoWcyUEp9jR0t6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797590383;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=c5f/5yWcA31f2Wz8SfOg8gV+MnAGXlFLcnP81pSKcXk=;
	b=KZFgeXXWV3nkouZgH8/dAymLDqgPa7OPUDSzIixBbCASd/PXn0xYQBgpcmV3Boxmqotb
	 PNJ97gaQhLYK2WkheYSkCnk42hELKzSBkOe3e4mDqhj/RimTy3xAh825JTtxwoLibyA9h
	 RKQy3j8Go5XM/Q8T3ES4czFMWLjp1xi9+l7XD2puBZ6x6cyxksQl+SJAtaXJtqvmtyv1r
	 +xQDHIA+d3n65wMj4FLBBmYIok6VrTWjZP8kAI6oWm+6kFIScMEvBBpohL0r265c1G6dL
	 uWjqpI/zno4a2O5CNS9Py2cPpMP4xMq6wl4mquGSh0DIRsym0PJ5l7/wSFQFbFvO/Vw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797590383;
	bh=c5f/5yWcA31f2Wz8SfOg8gV+MnAGXlFLcnP81pSKcXk=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=RFbsDr3VNwAltMhCbq5WRjJEgOXk+DduHgan4lwLdauEiSeRS+IlsUWO5apndX9mh
	 V58LLL52YWhC8sXZvN7zPekQ7bRVeuex8i6NeOagFhCXvp+9rbc1BAyKJXDy53G1xc
	 svVHlW0q7Z47//ye4jBKmjxfoCI1dOXLPrqNOtYojVMB0ulPGoDPb8IoWMkATdEXvB
	 6DGLZZHOgrOpz0AEBOMkOphZeHvslC7SLFxTtRCnDFmYyIfRf9+B7yOl9OoB6q2JZq
	 ENvgrzQHtQ9x703Lp+IWMXR3DvNtjK+7sxSPh30F5BxxVPY3SyXkR0qX5ZXkg5vBQM
	 nxKYduXTQpIsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C813822D7;
	Fri, 18 Dec 2026 10:39:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27A41475
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:39:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0D093402F5
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:39:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PsXLMmqvCavi for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 10:39:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A251C40286
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A251C40286
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 10:39:38 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797590375; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:jRFb/UyGHf1gzLcSeZn3opmOCjHt
 s77/NiWme8x6xeCE+GvNi0MrwysfjQeibU0EDeccAz+H7Uq2wfxKh7CWyztjYQCTP9PPR+fXug4
 DHfFn3fQ9RrobjakX8m/VNEf4/xXOQO2WXQCcTbI5+ZSKW+QHybXOAa4Ra5WOEOFw5uIG55NJaX
 yRXQQDJy9jY5OwuEKKaaRGlluzRMQ8SiFwu7J8+sgU8az1QKnDd91TKWTyDovQnM9c+s/dVo9T3
 cIGR2MHCjCSRNHJ6gRLX+9PcvKryjRj9YEPCXVZEwoIVAkSz4Sp8x1qIUtOM9enn5SGYqyiwgXE
 XOeVoBRx5YUEDw==;
Message-Instance: m=1; h=sha256: BoH2ICaXUzD6P0mhA2TQe23bIaPeY9/6C5Cg+Gwp6fw=:
 J/MWe6ES79n2xNu+8A/TfTyj/4F5avg+3jL5MyFMQb4=, sha512:
 P2vJRkRhepCca601ErDo2/n8sJw9I3EcNOA9pgsYURPP7U8rMZmLVHDWAE8cvUQ+KBLhW/XlOXNTi+d8TetQcw==:
 5HwqNsebjTRHuWTPoiiqEKvhHG9t3JEmRdNi7bibRofzNGdn9SQxvBUiGL7V46Ikwz2QxOvJ205hfRtg8BGuow==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MVNAr-1xmZxR481f-00IjaJ; Fri, 18
 Dec 2026 11:39:35 +0100
Message-ID: <ecb19ad9-9533-4b87-9e1e-aca4e99e4d8b@gmx.de>
Date: Fri, 18 Dec 2026 12:39:33 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org
References: <20261216132823.2581281-1-angelo.compagnucci@gmail.com>
 <20261216132823.2581281-3-angelo.compagnucci@gmail.com>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261216132823.2581281-3-angelo.compagnucci@gmail.com>
X-Provags-ID: V03:K1:bDBT3bgLsFb2WsQnsk6z9LrtlBUSpU+I9dmmaRJdcDiDENcLvUP
 APls4kDLzwXuTiGelMmgW7bONrpJ3FhSNwPQG/+8io0P1v8FmkHbbkJMvdcrwMfJNBzL2XO
 cNqr2ceMNMkzWjOAU4skJh469jfERndM9GeptcI96fLcfE9PlIJa2O4vs/IOruW4g8dTgtw
 2vtZXOaIpM6/klWkdlftA==
UI-OutboundReport: notjunk:1;M01:P0:xufxQnG4kSQ=;SY5cNDzC7BB/nk3kjNk4JwmS1As
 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
 fwIU+ke+tcVNTz/ju5r+rpP5h20UrEFyFxKyA==
Subject: Re: [Buildroot] [PATCH v2 3/6] fs/ext2: add options to build verity
 tree
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Etienne Carriere <etienne.carriere@foss.st.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 16.12.26 um 15:28 schrieb Angelo Compagnucci:
> Like squashfs, build a verity hash tree for the ext2/3/4 root
> filesystem. fs/common.mk already has the hook: add the options that
> enable it.
> 
> This allows a read-only ext4 root filesystem checked by dm-verity, for
> systems that want ext4 rather than squashfs.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes v1 -> v2:
> - none
> 
>   fs/ext2/Config.in | 29 +++++++++++++++++++++++++++++
>   fs/ext2/ext2.mk   |  4 ++++
>   2 files changed, 33 insertions(+)
> 
> diff --git a/fs/ext2/Config.in b/fs/ext2/Config.in
> index c50f22626a..7c0feaab62 100644
> --- a/fs/ext2/Config.in
> +++ b/fs/ext2/Config.in
> @@ -92,6 +92,35 @@ config BR2_TARGET_ROOTFS_EXT2_MKFS_OPTIONS
>   	  option: using it may make the filesystem unreadable by
>   	  U-Boot.
>   
> +config BR2_TARGET_ROOTFS_EXT2_VERITY
> +	bool "create verity hash data for root filesystem"
> +	select BR2_PACKAGE_HOST_CRYPTSETUP
> +	help
> +	  Create verity hash tree for the root filesystem. This allows
> +	  setting up a dm-verity device for the root filesystem, to
> +	  ensure data integrity. The root hash must be provided from a
> +	  trusted source, or with a kernel-verifiable signature.
> +
> +	  The dm-verity device is read-only, so the filesystem must be
> +	  mounted read-only. Its block size is the verity data block
> +	  size, 4096 bytes by default: the filesystem block size must
> +	  not be smaller. mke2fs uses 1024 bytes on small filesystems,
> +	  so add "-b 4096" to the mke2fs options.

Or adjust the block size of the dm-verity device (--data-block-size 
option of veritysetup), that's the kind of thing 
BR2_TARGET_ROOTFS_EXT2_VERITY_EXTRA_ARGS is for. What matters is that 
the FS block size must be an integer multiple of the dm-verity block size.

Best regards,
Fiona

> +	  The verity hash image will be called rootfs.ext2.verity,
> +	  with the root hash in rootfs.ext2.verity.root-hash.
> +
> +if BR2_TARGET_ROOTFS_EXT2_VERITY
> +
> +config BR2_TARGET_ROOTFS_EXT2_VERITY_EXTRA_ARGS
> +	string "Additional arguments for veritysetup"
> +	help
> +	  Additional arguments for the "veritysetup format" call. Use
> +	  this if you want to set options, e.g. the hash algorithm,
> +	  instead of using defaults.
> +
> +endif # BR2_TARGET_ROOTFS_EXT2_VERITY
> +
>   choice
>   	prompt "Compression method"
>   	default BR2_TARGET_ROOTFS_EXT2_NONE
> diff --git a/fs/ext2/ext2.mk b/fs/ext2/ext2.mk
> index 89e0e7b9b3..da30218278 100644
> --- a/fs/ext2/ext2.mk
> +++ b/fs/ext2/ext2.mk
> @@ -26,6 +26,10 @@ ROOTFS_EXT2_OPTS = \
>   
>   ROOTFS_EXT2_DEPENDENCIES = host-e2fsprogs
>   
> +ifeq ($(BR2_TARGET_ROOTFS_EXT2_VERITY),y)
> +ROOTFS_EXT2_VERITY_EXTRA_ARGS = $(call qstrip,$(BR2_TARGET_ROOTFS_EXT2_VERITY_EXTRA_ARGS))
> +endif
> +
>   define ROOTFS_EXT2_CMD
>   	rm -f $@
>   	$(HOST_DIR)/sbin/mkfs.ext$(BR2_TARGET_ROOTFS_EXT2_GEN) $(ROOTFS_EXT2_OPTS) $@ \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
