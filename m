Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA76606A32F
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IO0ekiaV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 672578600C;
	Fri,  4 Dec 2026 13:03:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4zIfIQeYNrrz; Fri,  4 Dec 2026 13:03:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D1E584722
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389406;
	b=YhAVKBMmgaTIKB3o5vMi9lMPjq26kUyjn13tgx35P9KhOkm5mEYCtf2ST8314soQIjXY
	 USMF7t02S6oOT3ntWn4x64WE0eE5+L+RsyTCtq1Jp5qaDjDKr6rIO8JMak+DWsOCAz/ba
	 fgEd3BKQAgRT40t7eN+EOLyj7Q/fQwdim8IEGklTrlvFOQRQAt6qe+WQN7OXyc48AOeRl
	 L/MIekUxQQnqOWWrbDxd2s/ZiVoJlZsQY5MyHiJeJcb4Dyadm0CvLiSX1W9ZdltuVEhgx
	 NE2U+HOukI10v1KgeKnsgfnZpo0J2fFgR8QdBdqrsIsZxWCFfIcHwAyG5th6v62ntPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=33oFSwr3Z3PirXVtdsNzVosAG323qKu2omc6u91qAww=;
	b=Qs/6vmb8JGcUoPe8ZqwMBmsmcxYFdpB7P1oAGjhMRALGJK+rYqXn1jJ1B4yRLPXIBsND
	 Zmj87Idv7GoXQB4vY1ZOCgnk2ZugOzyv5NbNqSA59UwgCZissdh8i9Y91pRiTQNoY29JT
	 gv8SGG2et92c//vGgaCq4SRfT6zlnHQHKqiyF2FVBwIFRLGecDlQPoFOdEaOcp4ktdZYg
	 xYquahBnyZeSdKJD/K2AiT7JflDbocCglXiOaRbtuWwTWxZeAtnNqqxYo8SqrzRynxz6N
	 lUf0yNLJBgyLR1x2/ozL6P1Es5wnb3LYUtecxCZrXuabXrcPl0t+XyTF0/K3tdifPbg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389406;
	bh=33oFSwr3Z3PirXVtdsNzVosAG323qKu2omc6u91qAww=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IO0ekiaV8Y1L4v7GZ5bCBIfoMYQFMOULyHoTOLd19sTVBp6O6yaa5yQ+AVRnakoWM
	 lIuKo/f+7y6rW67gROYqpII4Ka0bm0LsPfAbtkjR5YieOcvLVTs1I228/xdK/B8EEV
	 +0Dfg1Urk645hNlPczZkD4xEcwtr4jJL7YOhJD1VUBewOpc9GMG0EQQ6ce9kVAm9xo
	 ZRIzehMkg7/7vIYIke3BxSn1TJ2S3qkNhQtcNxZ+KvrBmXOJdalNvaLhq1qEYU8x0t
	 QiBKUJDCfbjT2NAPZiWSdaZUHuvdS4YJbgDwPzf5nOBLDpbJPDHAN/E2e0CblIUi03
	 w+RjTCqc/5VzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D1E584722;
	Fri,  4 Dec 2026 13:03:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 01A42120
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DC69461BB6
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AWsYuLbGV6v8 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0E57608B1
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D0E57608B1
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:24 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so9802535e9.1
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389403; x=1796994203;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gf24947FUs7MbASkeT3rG1QVliJhSMwtt/WN0hwuv+Q=;
 b=YsU0HNlF8uaDAVqLDxwk2hDJHyEN5XZ1+DHSZFgJc/9fAVHq3r444B0Q+JhuWoLtVQ
 KD/H5qJv/lStK4qA+1ATyLXOI4LXX5I1x6V3zczTRaFYBIxEqgp1eY2UCA3zLo/JXfbD
 YP+QqHlrgAnd9kMf85/0iUK8RBARbR0ulv5xigeovESYVT8ZPcfdlPhcHa1sRtBtG5If
 u70B2nZlWMwaVWgJtYFa2MYjOxSmpIQbGz/lmS2Ns8OwuHBM5xuCS1dSGbsYjzBX74b6
 I2iUgEg9jl2++SUUUQz3Qo6j+9cOFJx/PJ7B0ciXUXrYCypqKzgQj4BynFmF6ko6lpK8
 iXGg==
X-Gm-Message-State: APuU4Z95s0F0g6KQ0iPpUQyEhICRhQkUiclV2VKilH8NbK5Zngnbn7Qm
 hSdCFVH1q/9SHOfW5DC9jCp6wnqZLBPu1gHvHP9wL8UgRDwtJLT+lHUZBsR6mAioL5oepxQNtNX
 KdeLz50Q=
X-Gm-Gg: AZFdTZdTvKHgGgnoNBBGMxCcwRnwFx1zAUu/tDSMh6OTzVke3KV7CVrHEQQsWBx2hCH
 mLIYFRPEe85TFHi1OtcW5B+ajUPJDwmyQ3t4F0/jU9MKMOplMpHPSKWsphLn+uWuudbUJMgawsB
 i5IikPZmMbC97H1Eh5XLbrbWTavTj31kxhyZVvm+0AycPFMvIY0wOACmcTwBTzkSa6tc/gaN35H
 txaugL+0dukyuP+ye1VWucrhWXjFVC1FFte56KQ6s1W1hB/4srtY7avLxu+H1a2m0MKpr10q58S
 fvSdXJryENzRfzR4V0ckc2kuCRKtN/xQlPKsPN2wICmQG7I55++zDuGSG4b0uv0Gxy7d2UKa2lN
 rOhfUGAIVJ0koW9a0VobMN1T47+vl46KA5b2EyfsheVoQAgMiDunTl5A1yOC4csztYoa0IYEDI3
 4YtOA4k+vyASPC3IH3cZGpII0P49siNQbKNprM+sHkC/PEqHNmTxVrpBW220GMSB34kygogkbMb
 YeYxdm4lZgxKXdPO9Ung71XTs8YKr1RW50PwDFRuwbVenY82OX5P8lk+6/G/tD30GHW99DDSORi
 YGNtfTdzWIVj51ssZpYu1EO5gqdonkg=
X-Received: by 2002:a05:600c:34c8:b0:4ba:4928:8aec with SMTP id
 5b1f17b1804b1-4bbeb895c31mr39025675e9.9.1796389403184; 
 Fri, 04 Dec 2026 05:03:23 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbeb6c80a5sm33615855e9.3.2026.12.04.05.03.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:22 -0800 (PST)
To: buildroot@buildroot.org,
	Fiona Klute <fiona.klute@gmx.de>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:20 +0100
Message-ID: <20261204130321.1526322-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126192435.1826415-2-fiona.klute@gmx.de>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 01/10] fs/cpio: set DRACUT_ARCH to target
 architecture if using Dracut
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
> DRACUT_ARCH is documented as an environment variable to use with
> --sysroot [1], if the sysroot architecture is different from the host
> (default is the output of "uname -m", which is usually not correct
> with Buildroot). Modules mostly use it for building library paths, or
> checking compatibility.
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
> index 00ab6a8f82..9c33c62fc2 100644
> --- a/fs/cpio/cpio.mk
> +++ b/fs/cpio/cpio.mk
> @@ -83,6 +83,7 @@ define ROOTFS_CPIO_CMD
>  	$(foreach m,$(ROOTFS_CPIO_DRACUT_MODULES), \
>  		cp -a $(m)/* $(HOST_DIR)/lib/dracut/modules.d/
>  	)
> +	export DRACUT_ARCH="$(ARCH)"
>  	$(HOST_DIR)/bin/dracut \
>  		$(ROOTFS_CPIO_OPTS) \
>  		-c $(ROOTFS_CPIO_DIR)/empty-config \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
