Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A63606A32D
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ODuvx7Ty
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A242A61C14;
	Fri,  4 Dec 2026 13:03:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HuFWApZLJ6X1; Fri,  4 Dec 2026 13:03:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D2C8061C25
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389413;
	b=ZdMgg1t1XrOhRbidEUGk14kWk5IN7oLB/bwm5+EOUfKX6gzJecy3VmwppIwFSU75Eu+0
	 HZAdzqEeq+fCdK4g96mcxfY27nOL2RlzQwn6kNCIfrwcoLPYiu5+luyOtQ4MoNZcPB6nI
	 u+lBdDx7EXSHh/W1TSaDso4BZPtiFaMfaF9bDQOKuHvLmI0LWJHVIND38gLa/M7YN7e0M
	 s1QAVqsjoDib0dvYhQiC3ATLxF9Oa73T696aJA3NKYwrRFJTg/d20ipA/W1YQ0lZjUw+a
	 dN0AIFkEbJPcrGMsU5Gha05NQnCnROgz0fR/09isD/GHkKJ7pCsFFfw0Iyg/a1HKFzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=RJu6ht30+ejrTmeYs/hUxXKNYg6vF9v8d2cV8JEevj4=;
	b=MnwB8mSGKJMDli5FFJjIfc+btBj7mESAkIMmk/fLSTG+8AfoFWVgLlEFFF+rdpfvt+t2
	 NjWxLWeS5RUpIXrLsjjd7qyBzcbJT4buFIMnuD/IKZzwoPgg2xo6oZchF/RhpkbSw/77l
	 BghXB21rto+wHHHuScGIReF8IYZQ9/njwed+esCVvojHWd4EchUv3NRKgQ/bpKt7jOCXO
	 w54jaKxbQm0uRn4wN08Su9oIRP4IwrBLazeWafGHAKOBgvkNvCfQBqUpp4wgMG+p20yqT
	 inKMfjWGcG0v0ejEF5KCt2SCNUgkO5fnKu8jDce1Q7DlV/ZDXO9jbm3JSR5TjXtf2vQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389412;
	bh=RJu6ht30+ejrTmeYs/hUxXKNYg6vF9v8d2cV8JEevj4=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ODuvx7TyU3S7pjHPpobaqQ13o9fKCoIKm9AWM2ZNmTJTX2kI+OhErQRPgytFsmbpG
	 /ga5UUmb1U8c7rUVtOP1WTjoJ2/EUJJyb7lEf953cF/Kuf9d5qsryxDOiQxa6o2S9X
	 BHD0z2pZbFypj/6QTPOMtF2BOgBMHdbKLfjOtg2/Ar5YdmEltwfnmYFyj9mnD51+b2
	 uktkX6jW6u4IYJ6f1MIr5VtfWE8SDRxGO0MnLDbCDx77gxjSg64R8yPeAzaFx0y5nK
	 8S8CO/aKX2VoChnqWunNWG3jINricwhNf1Ms3xar1q01A680pTOjEGrNGdwvUhvE78
	 EuR6fjXSxzAaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2C8061C25;
	Fri,  4 Dec 2026 13:03:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E3EC5E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D61AE40E8F
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KD2jw3IRQrE6 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C968040E9E
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C968040E9E
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:28 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so768599f8f.3
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389406; x=1796994206;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6ELf2TYy7ace1gz0oqRVpFn6oTtS1TuFAKJXKbttiG4=;
 b=nB+jszgqolXUOGmUcy5Dyhcf31t5M77WYtcFrVtF6hR9r2JZCo4UHfV2H3orSB1gBM
 sMfMWQPCkZBOYCcwj2iVnKdMMdadbcT8wZrsyuxqLM9R35HP/eTNL2LG5MjXGP0BOOms
 qov+sR+Qj6ZygdkQ9BNWO6cifGpNfi5pA15lDfHCuTvXAoIoHAFuzMKjRCyLWFnPK6ua
 idfLuFt38sXEXEdCoHRkdVUoQDIR7wUqGZ6O/XGut4+WCvrzHD1W0VlX0KKgCIpetIVj
 jw07zjjJx9BLfJ1o1uVH69OyEj3CQ3sDCi8jac7JStDhTZKZcMQIO37hcw1kwanE/cjZ
 MYyQ==
X-Gm-Message-State: APuU4Z/Dyw0lV6ls++v18InrT6dVBZgX+LUiBkB3yjmb7/rDTuRBZm6K
 WWCEbwaBxrcz7/DSbe818O+VVsCjp0uEIq6y3ehekSz9yCmYh/EV3mxpT0/1zuQkNfn0si8kHtO
 dyGoPz3w=
X-Gm-Gg: AZFdTZcRO29peSyJ7rMmzDw8AIKzddJkNRkIhGUohbpzsrdR+k0g6tzJWg40aMRYzaq
 n3yf8YYgWNW5/MQoA7XPk3fny7AoTPzQVEwMwZPZmJKgF4CWa48YnHCxhaspzmgWLlJeBstW6yr
 /EOTjR25F3t81noQpd+Xj08kmuT00r3SbSIlGPTqP7DIpfrSbVc6np/vblW4DoAL/SGKrBr/6Ok
 eUXmVkyixKq2v1xONVmld8I9ER/JNirL9XkIKk4lbjNh8XC9lIxd4hc+PgPNPiBGpX5b5FPmuGy
 u6NV5t14hltb1e8IUanHg8ylvSVkNGGHCTlphh+FcyfoSPqfTetS9InvZy+Drc910zRN9OCtBmn
 qmW7RELMVMl0wPEp7+DYqkWmU3Q7Mce7HyWY2JUHMZhUl5kT/OD+wc38VWP6BmHilhopt+fI+rB
 TAczHJsoaBUuo6hB5phWIIedCsj0HEsehT+7itG7rZ+JgMd/goZ5qum7ssK0dCxBGFI2wXzxzh4
 1xKQoKFx7WrPNrtHbBIPqH7O4vHqCiqgEe8otlltsCL6XTbwv7d3SOHhRhHgE8Rl/pOy92EAuxk
 I0ilfYtWmjh4mQstBLGS3eV2ZCYnLOE=
X-Received: by 2002:a05:600c:630a:b0:4a2:133:45e1 with SMTP id
 5b1f17b1804b1-4bbeb8b91d1mr35872665e9.24.1796389406545; 
 Fri, 04 Dec 2026 05:03:26 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm99206275e9.1.2026.12.04.05.03.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:26 -0800 (PST)
To: buildroot@buildroot.org,
	Fiona Klute <fiona.klute@gmx.de>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:23 +0100
Message-ID: <20261204130325.1526351-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126192435.1826415-3-fiona.klute@gmx.de>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 02/10] fs/cpio: set DRACUT_INSTALL_PATH to
 target PATH if using Dracut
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> DRACUT_INSTALL_PATH is documented as an environment variable to use
> with --sysroot [1], to override PATH when searching executables within
> the sysroot.
> 
> [1] https://dracut-ng.github.io/dracut/man/dracut.8.html#_environment
> 
> Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  fs/cpio/cpio.mk | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/cpio/cpio.mk b/fs/cpio/cpio.mk
> index 9c33c62fc2..7647dda676 100644
> --- a/fs/cpio/cpio.mk
> +++ b/fs/cpio/cpio.mk
> @@ -84,6 +84,7 @@ define ROOTFS_CPIO_CMD
>  		cp -a $(m)/* $(HOST_DIR)/lib/dracut/modules.d/
>  	)
>  	export DRACUT_ARCH="$(ARCH)"
> +	export DRACUT_INSTALL_PATH=$(BR2_SYSTEM_DEFAULT_PATH)
>  	$(HOST_DIR)/bin/dracut \
>  		$(ROOTFS_CPIO_OPTS) \
>  		-c $(ROOTFS_CPIO_DIR)/empty-config \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
