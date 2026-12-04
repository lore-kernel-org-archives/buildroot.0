Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A85606A32D
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BU9aaSGL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F10661BBC;
	Fri,  4 Dec 2026 13:03:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lxFEZtB6JRIc; Fri,  4 Dec 2026 13:03:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 86BFD61C2D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389426;
	b=rdWp5eVyoUMrvGGRt5eWsdmX2329Xp7JkxwBUj25gRhFwvn1Qk3zHDtq9ex5fZp5C9sS
	 /Yb7R7DkIzokO61h3BdURyddtiipWru6c11bo13TiXac79nbSrd8zIgGKUT47DpbpK92n
	 hnh89E1+0nHkX0fsLWj+Kj06/o/pkiM0f7+4vCiQf0wKNzK6c5mvX4nI+lI+r3bPmGufT
	 5QuieuZZYRd4JdrrhL7xudO4M8ovIbzo3n96WGxXBGY7KvYz2PxEkTSkRPOvbf8os1ieE
	 4nyQYh9FVaTxZTCIsUwjt65Zf6AvR2+XuIyKxvTOrD4qx508dL7k/HMoTCzsmF+kUBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389426;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=XlYIi25E3it5lV1saFWnrJuKeOKGS4LM7GUdo/AGfWo=;
	b=XHZgWXm94IkBY+ouUWAufpnLjpcJ4yA1eMZjauHmTTC37mCQO7imkon4wFOzxYe71ISt
	 HfryGEoSjm0/3G9kJOz6AgjDYH6ZaQK8XRS28e2k7xTyNxxhaIAr8WLTkKbkuTaqC7xMQ
	 8UdBhRIgAHe6DSHUWapfZrbhAxmdXnEbJNyWmh2YJ2Bfx0jv3tTciAAqeId4PU30bm8a9
	 Z5wpQwpwJM2qXcG/IcleVvVQ5daNGTzz1SntgXiNWpQArMjm0bSiFHbTyJR8+3yBMbcTt
	 o3dG0KfTdupOTd0YEqEPjMRMo5YDL84pmiosF9lEUMyHt/THLIFXBLVyGimS9FcF7iQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389426;
	bh=XlYIi25E3it5lV1saFWnrJuKeOKGS4LM7GUdo/AGfWo=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BU9aaSGLDVZFNwGkDVbLnfzIGLAAG8WsVPCppXyevgZFcolViOsmur1vSJkcnlb37
	 +k981NpWEQhiZys7LeYTG3gsZr8z8DZ3tqJ7C5TJCp6XJmvK/QdikgEurgPUVCbHv9
	 GwraGHgEPuQo5EpT4vyh+Cb1cv1zzoLReywJPf0mRsGoUJShjgT8Jk1fUuLt3LvgEn
	 AX4dG5gnbKEzPdusegsoenjeFds52ynXIY5STIl0bEu6UcFxgp5IIggOnFt54H6mKn
	 wkwZRTorAvaqY9jhx0Y2vEfCOpk0swGTYHqVhXLODP/9Edg+MjH/jh4TOUBU5WA3dO
	 JqASrsULhY9nQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 86BFD61C2D;
	Fri,  4 Dec 2026 13:03:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BB405120
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A0F6A40EB6
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QeXZDhXoKtuZ for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A6B6140E91
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A6B6140E91
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:42 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so572135f8f.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389420; x=1796994220;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2w4KyL0zutWdbu3PHxb/DT7vhCeKqeKH5VYWyS4dAx4=;
 b=ER+U8OYxIoSzJRCZX8upbRNSAzawd63hZWIeYwBhtDrI+h8Iix4MAd44m87wcLKCF1
 edbe5oXP2s49HVPn+tzhUJvrQmclkQGvOgIc+d9dQMJ++J3JANRAy3rXbRx/r7+Pgl63
 CiKtEUYxNrJCmwMnSI5MIwmriw3+V3dxmHt0exNr5OcrgMJcQ8SWFMAyf14uMiUcpx7j
 whILdhsz9wNwn3ZHDvapZPdGoJOj0/Z2xWuqRjvR5Vf5+AppbFOKdh433MHX8BIaSqrT
 UihvIYRlkkJJu1wLqG8jRG0jOlFUjtDhq+F7Vt/qpId4QbmpitGaBDvhML6jOdbOUQdd
 0Xdw==
X-Gm-Message-State: APuU4Z+eWYhy/ohvmpv553j7YqQoTRaqR6W1fax9/HAKs5CnS1eXDbyB
 FlUI6AB60FFFb/R8EFBQDJbQKEJlMawnBc0/cN8IfJg905RpwE848o2kABK3d7N3rJ+Uil4av8U
 Jd/A4KA4=
X-Gm-Gg: AZFdTZcxv0AM0I51/Sug8GqvE8cDbENXWW2Vl4h8/gKPGKuQOHve52z5xlh2uq/x7BN
 xLxWoSy9bnQtqzfXtGnCgQ4+wP+Q8A6LOa+ZDwFJqIHFxs7PvAzWll0LZooQMWFhgi3t4eVVQsx
 J3Pko6SGtgXVbqfgROjbgJahMlt9m6Z/nD+l/7SgBktwQrnCjTUXkJZ0v5iejqr4iWanvbXhIFu
 b0NnbEUsbga+AGTLnvbkfBuxVwNU0Qbz3cvJiuvDxUF+yZcvXBz1UHbe5Zpb1pnoGWpRWN2Bjyg
 WGbr2QqZ3otFxdJo3qMYwKTULogmAQC2XJ1auskCu/akU0lMTWKn6xVxGasLTC6WAnJ642jtNax
 62oMSWUbZjd5opOdjuyfu/4eh+hyFcYIjbKwaLhuibyKFj73EOp5Pe1tYcd7toc4fpJcUnbYDTV
 wTiJlVVG6wRzObu8QRC3LXgOho4veVOv6gOGpBnROyxwDssyQuPe9yo6dHVF/zWj7oNEMscTV/L
 g8Tpwxb64RMO7lOpTFmEHvkPeYJXdenpDusGlAlnAhNX58qrhSLV/r2IdBPDJQGu4gEF/oAkgvB
 HP3uDBfbVBQ+yWqLQAmHeHZ2QQg+Khg=
X-Received: by 2002:adf:f30c:0:b0:4a6:4f35:1bdb with SMTP id
 ffacd0b85a97d-4d1ebab7844mr3238040f8f.39.1796389420598; 
 Fri, 04 Dec 2026 05:03:40 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174fe6fbcsm5205097f8f.58.2026.12.04.05.03.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:40 -0800 (PST)
To: buildroot@buildroot.org,
	Yegor Yefremov <yegorslists@googlemail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:37 +0100
Message-ID: <20261204130339.1526552-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127115548.2130705-1-yegorslists@googlemail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/mtd: UBIFS utils need a toolchain
 w/ threads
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> In mtd-utils 2.3.x, the UBIFS utils (mkfs.ubifs and the new
> fsck.ubifs) share the UBIFS code imported from the kernel, which
> implements spinlocks, mutexes and rw semaphores with pthread and is
> linked with -lpthread. The build therefore fails with toolchains
> without threads support:
> 
>   ./ubifs-utils/common/spinlock.h:5:10: fatal error: pthread.h: No such file or directory
> 
> Add a dependency on BR2_TOOLCHAIN_HAS_THREADS to mkfs.ubifs,
> fsck.ubifs and the hidden option they select.
> 
> This issue has been present since commit 1124bc4b836a ("package/mtd:
> bump to version 2.3.1"), as 2.2.1 did not use pthread in the UBIFS
> utils. It therefore affects 2026.05 and later, and the 2026.05.x and
> 2026.08.x branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/f88b2b560b9a19b0f369dcd5fba034814dd79bde
> 
> Fixes: 1124bc4b836a0f16ce46088f0dd7e595a4d1b2ab ("package/mtd: bump to version 2.3.1")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to 2026.08.x. Thanks

> ---
>  package/mtd/Config.in | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/package/mtd/Config.in b/package/mtd/Config.in
> index 1054106f81..d913a18d46 100644
> --- a/package/mtd/Config.in
> +++ b/package/mtd/Config.in
> @@ -15,6 +15,7 @@ config BR2_PACKAGE_MTD_JFFS_UTILS
>  
>  config BR2_PACKAGE_MTD_UBIFS_UTILS
>  	bool
> +	depends on BR2_TOOLCHAIN_HAS_THREADS
>  	select BR2_PACKAGE_LIBOPENSSL_ENGINES if BR2_PACKAGE_LIBOPENSSL
>  	select BR2_PACKAGE_UTIL_LINUX
>  	select BR2_PACKAGE_UTIL_LINUX_LIBUUID
> @@ -60,8 +61,12 @@ config BR2_PACKAGE_MTD_FLASH_UNLOCK
>  
>  config BR2_PACKAGE_MTD_FSCKUBIFS
>  	bool "fsck.ubifs"
> +	depends on BR2_TOOLCHAIN_HAS_THREADS
>  	select BR2_PACKAGE_MTD_UBIFS_UTILS
>  
> +comment "fsck.ubifs needs a toolchain w/ threads"
> +	depends on !BR2_TOOLCHAIN_HAS_THREADS
> +
>  config BR2_PACKAGE_MTD_FTL_CHECK
>  	bool "ftl_check"
>  
> @@ -81,8 +86,12 @@ config BR2_PACKAGE_MTD_MKFSJFFS2
>  
>  config BR2_PACKAGE_MTD_MKFSUBIFS
>  	bool "mkfs.ubifs"
> +	depends on BR2_TOOLCHAIN_HAS_THREADS
>  	select BR2_PACKAGE_MTD_UBIFS_UTILS
>  
> +comment "mkfs.ubifs needs a toolchain w/ threads"
> +	depends on !BR2_TOOLCHAIN_HAS_THREADS
> +
>  config BR2_PACKAGE_MTD_MTD_DEBUG
>  	bool "mtd_debug"
>  	default y
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
